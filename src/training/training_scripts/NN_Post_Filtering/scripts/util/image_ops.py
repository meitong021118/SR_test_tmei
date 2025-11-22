# The copyright in this software is being made available under the BSD
# License, included below. This software may be subject to other third party
# and contributor rights, including patent rights, and no such rights are
# granted under this license.
#
# Copyright (c) 2010-2022, ITU/ISO/IEC
# All rights reserved.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#  * Redistributions of source code must retain the above copyright notice,
#    this list of conditions and the following disclaimer.
#  * Redistributions in binary form must reproduce the above copyright notice,
#    this list of conditions and the following disclaimer in the documentation
#    and/or other materials provided with the distribution.
#  * Neither the name of the ITU/ISO/IEC nor the names of its contributors may
#    be used to endorse or promote products derived from this software without
#    specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
# BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
# CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
# SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
# INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
# CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
# ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
# THE POSSIBILITY OF SUCH DAMAGE.
#

from typing import Tuple

import tensorflow as tf


@tf.function
def read_image(filename: str, bit_depth: int, width: int, height: int) -> tf.Tensor:
    """
    Reads an image
    :param filename: Absolute path to the image
    :param bit_depth: Target bit-depth
    :param width: Width of the image
    :param height: Height of the image
    :return: 4D tensor BHWC
    """
    image = tf.io.read_file(filename)
    image = tf.image.decode_png(image, 1, tf.uint16)
    image = tf.cast(tf.image.resize(image, [height, width]), tf.uint16)
    image = tf.bitwise.right_shift(image, 16 - bit_depth)
    image = tf.expand_dims(image, axis=0)
    image = normalise_image(image, bit_depth)
    return image


@tf.function
def normalise_image(image: tf.Tensor, bit_depth: int) -> tf.Tensor:
    """
    Normalises an image to the range [0, 1]
    :param image: Input image
    :param bit_depth: Bit-depth of the image
    :return: Normalised image, 4D tensor BHWC
    """
    image = tf.cast(image, tf.float32) / (2 ** bit_depth - 1)
    return image


@tf.function
def pad_image(
    in_image: tf.Tensor, width: int, height: int, block_size: int, pad_size: int
) -> tf.Tensor:
    """
    Applies padding to the input image
    :param in_image: Input image
    :param width: Width of the image
    :param height: Height of the image
    :param block_size: Size of the actual block (final output size)
    :param pad_size: Number of samples added to each side of the block size
    :return: Padded image
    """
    left = tf.expand_dims(in_image[:, :, 0, :], axis=2)
    left = tf.tile(left, [1, 1, pad_size, 1])

    right = tf.expand_dims(in_image[:, :, -1, :], axis=2)

    mod = tf.math.floormod(width, block_size)
    right = tf.cond(
        tf.greater(mod, 0),
        lambda: tf.tile(right, [1, 1, pad_size + block_size - mod, 1]),
        lambda: tf.tile(right, [1, 1, pad_size, 1]),
    )

    out_image = tf.concat([left, in_image, right], axis=2)

    top = tf.expand_dims(out_image[:, 0, :, :], axis=1)
    top = tf.tile(top, [1, pad_size, 1, 1])

    bottom = tf.expand_dims(out_image[:, -1, :, :], axis=1)

    mod = tf.math.floormod(height, block_size)
    bottom = tf.cond(
        tf.greater(mod, 0),
        lambda: tf.tile(bottom, [1, pad_size + block_size - mod, 1, 1]),
        lambda: tf.tile(bottom, [1, pad_size, 1, 1]),
    )

    out_image = tf.concat([top, out_image, bottom], axis=1)
    return out_image


@tf.function
def interleave_image(
    image: tf.Tensor,
) -> Tuple[tf.Tensor, tf.Tensor, tf.Tensor, tf.Tensor]:
    """
    Interleaves an image into four partitions.
    Example: http://casu.ast.cam.ac.uk/surveys-projects/wfcam/technical/interleaving
    :param image: Input image
    :return: Four image partitions
    """
    tl = image[:, 0::2, 0::2, :]
    tr = image[:, 0::2, 1::2, :]
    bl = image[:, 1::2, 0::2, :]
    br = image[:, 1::2, 1::2, :]
    return tl, tr, bl, br


@tf.function
def de_interleave_luma(block: tf.Tensor, block_sie: int = 2) -> tf.Tensor:
    """
    De-interleaves four image partitions into a single image
    :param block: Image partitions in the form BHWC, where B = 4
    :param block_sie:
    :return: Full image
    """
    return tf.nn.depth_to_space(block, block_sie)


@tf.function
def extract_patches(image: tf.Tensor, block_size: int, step: int) -> tf.Tensor:
    """
    Extracts patches of an image in Z-scan order
    :param image: Input image
    :param block_size: Block/patch size
    :param step: Step size
    :return: Patches concatenated in the batch dimension
    """
    patches = tf.image.extract_patches(
        image, [1, block_size, block_size, 1], [1, step, step, 1], [1, 1, 1, 1], "VALID"
    )
    patches = tf.reshape(patches, [-1, block_size, block_size, image.shape[-1]])

    return patches


@tf.function
def extract_random_patches(
    image: tf.Tensor, block_size: int, pos_x, pos_y, num_patches: int
) -> tf.Tensor:
    """
    Extracts random patches out of the input image
    :param image: Input image 4D tensor
    :param block_size: Patch size
    :param pos_x: Left corner position
    :param pos_y: Top corner position
    :param num_patches: Number of patches to be extracted
    :return: Patches concatenated in the batch dimension
    """
    patches = []

    for i in range(num_patches):
        patch = tf.image.crop_to_bounding_box(
            image, pos_y[i], pos_x[i], block_size, block_size
        )
        patch = tf.squeeze(patch, axis=0)
        patches.append(patch)

    patches = tf.stack(patches, axis=0)
    return patches


@tf.function
def merge_images(first: tf.Tensor, second: tf.Tensor) -> tf.Tensor:
    """
    Merges two images in the channel dimension
    :param first: First image
    :param second: Second image
    :return: Merged images
    """
    return tf.concat([first, second], axis=3)


@tf.function
def add_zeros_to_image(image: tf.Tensor, channels: int = 3) -> tf.Tensor:
    """
    Add zero-filled channels to the input image
    :param image: Input image
    :param channels: Number of zero-filled channels to add
    :return: Image with zero padded channels
    """
    zero_bs = tf.zeros_like(image)[:, :, :, :channels]
    image = merge_images(image, zero_bs)
    return image
