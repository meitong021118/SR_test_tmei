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

import random
from pathlib import Path
from typing import List, Optional, Tuple, Union

import numpy as np
import tensorflow as tf

from util.file_system import (
    check_directory,
    list_dirs,
    list_selected_dirs,
    read_json_file,
)
from util.image_ops import (
    extract_patches,
    extract_random_patches,
    interleave_image,
    pad_image,
    read_image,
)


class Dataset:
    def __init__(
        self,
        root_dir: str,
        properties_file: str,
        sequence_qps: Union[Tuple[str], List[str]],
        bit_depth: int,
        block_size: int,
        pad_size: int,
        use_frame_type: bool,
        frame_type: str,
        use_frame_qps: bool,
        min_frame_qp: int,
        max_frame_qp: int,
        use_random_patches: bool,
        num_patches: int,
        is_validation: bool,
        cache_dataset: bool,
    ):
        """
        Constructor
        :param root_dir: Root directory for the dataset
        :param properties_file: JSON file with sequence properties for the dataset
        :param sequence_qps: List of sequence QPs
        :param bit_depth: Bit-depth for the data
        :param block_size: Block size, without padding
        :param pad_size: Padding size
        :param use_frame_type: Enable/disable the frame selection based on its type
        :param frame_type: Frame type (i.e. I or B)
        :param use_frame_qps: Enable/disable the frame selection based on the frame QP
        :param min_frame_qp: Minimum frame QP (inclusive)
        :param max_frame_qp: Maximum frame QP (inclusive)
        :param use_random_patches: Enable/disable the extraction of ramdom patches
        :param num_patches: Number of random patches to be extracted
        :param is_validation: Is this the validation dataset?, that means JVET
        :param cache_dataset: Enable/disable dataset caching in memory
        """
        check_directory(root_dir)
        self._deco_dir = Path(root_dir) / "deco"
        self._orig_dir = Path(root_dir) / "orig"

        self._sequence_qps = sequence_qps
        self._bit_depth = bit_depth
        self._block_size = block_size
        self._pad_size = pad_size

        self._seq_config = None
        self._seq_width = None
        self._seq_height = None
        self._seq_num_blocks = None
        self._load_seq_properties(properties_file)

        self._use_frame_type = use_frame_type
        self._frame_type = frame_type

        self._use_frame_qps = use_frame_qps
        self._min_frame_qp = min_frame_qp
        self._max_frame_qp = max_frame_qp

        self._use_random_patches = use_random_patches
        if self._use_random_patches:
            assert num_patches > 0, "At least one patch must be extracted per frame"
        self._num_patches = num_patches

        self._is_validation = is_validation
        self._cache_dataset = cache_dataset

    def _load_seq_properties(self, properties_file: str) -> None:
        """
        Loads the properties file that contains the sequence info, such as tags and dimensions. In addition, three
        tables are created to map the sequence name to: (1) width, (2) height and (3) number of non-overlapping
        blocks available
        :param properties_file: Absolute path to the dataset properties file
        """
        self._seq_config = read_json_file(Path(properties_file))

        tags = []
        widths = []
        heights = []
        num_blocks = []

        for seq_tag in self._seq_config.keys():
            tags.append(seq_tag)
            w = self._seq_config[seq_tag]["width"]
            h = self._seq_config[seq_tag]["height"]

            num_h_blocks = w // (self._block_size * 2)
            if w % (self._block_size * 2) > 0:
                num_h_blocks += 1

            num_v_blocks = h // (self._block_size * 2)
            if h % (self._block_size * 2) > 0:
                num_v_blocks += 1

            widths.append(w)
            heights.append(h)
            num_blocks.append(num_h_blocks * num_v_blocks)

        tags = tf.constant(tags)
        widths = tf.constant(widths)
        heights = tf.constant(heights)
        num_blocks = tf.constant(num_blocks)

        self._seq_width = tf.lookup.StaticHashTable(
            tf.lookup.KeyValueTensorInitializer(tags, widths, tf.string, tf.int32),
            default_value=tf.constant(-1),
        )
        self._seq_height = tf.lookup.StaticHashTable(
            tf.lookup.KeyValueTensorInitializer(tags, heights, tf.string, tf.int32),
            default_value=tf.constant(-1),
        )
        self._seq_num_blocks = tf.lookup.StaticHashTable(
            tf.lookup.KeyValueTensorInitializer(tags, num_blocks, tf.string, tf.int32),
            default_value=tf.constant(-1),
        )

    def _get_file_list(
        self, deco_seq_dirs: List[Path]
    ) -> Tuple[
        List[str],
        List[str],
        List[str],
        List[str],
        List[str],
        List[str],
        List[float],
        List[np.array],
        List[np.array],
    ]:
        """
        Gets the filenames of the images to be processed (reconstruction and original), the frame QP and the random
        top-left corner positions to extract the patches
        :param deco_seq_dirs: List of decoded sequence directories
        :return Lists of reconstruction and original images (one luma and two chroma each), list of frame QPs and list
        of top-left corner positions
        """
        orig_y = []
        orig_u = []
        orig_v = []

        reco_y = []
        reco_u = []
        reco_v = []

        qp = []

        pos_x = []
        pos_y = []

        luma_bs = self._block_size * 2

        # here just simply hard-coded how many frames we extract for seqs in each class
        # based on total frames in each class (500 frames for each class)
        # e.g. A class: 1494 frames, 6 seqs, extract 84 frames in each seq
        # B class: 2800 frames, 5 seqs, extract 100 frames in each seq
        # C class: 1900 frames, 4 seqs, extract 125 frames in each seq
        # D class: 1900 frames, 4 seqs, extract 125 frames in each seq
        # F class: 1900 frames, 4 seqs, extract 125 frames in each seq
        if self._is_validation:
            frame_dict = {"A": 84, "B": 100, "C": 125, "D": 125, "F": 125}

        for deco_seq_dir in deco_seq_dirs:
            seq_name = deco_seq_dir.name

            if self._is_validation:
                num_frames = frame_dict[seq_name[0]]

            w = self._seq_config[seq_name]["width"]
            h = self._seq_config[seq_name]["height"]

            if self._use_random_patches:
                max_x = (
                    luma_bs * (w // luma_bs)
                    if w % luma_bs > 0
                    else luma_bs * (w // luma_bs) - luma_bs
                )
                x_range = range(self._pad_size, max_x + 1, 2)

                max_y = (
                    luma_bs * (h // luma_bs)
                    if h % luma_bs > 0
                    else luma_bs * (h // luma_bs) - luma_bs
                )
                y_range = range(self._pad_size, max_y + 1, 2)

            if len(self._sequence_qps) > 0:
                qp_dirs = list_selected_dirs(deco_seq_dir, self._sequence_qps)
            else:
                qp_dirs = list_dirs(deco_seq_dir)

            for qp_dir in qp_dirs:
                frames_info = read_json_file(qp_dir / "frames_info.json")

                reco_img_dir = qp_dir / "images"
                orig_img_dir = self._orig_dir / seq_name / "images"

                reco_files = reco_img_dir.glob("*_y.png")

                if self._is_validation:
                    reco_files_cp = reco_img_dir.glob("*_y.png")
                    total_frames = len(list(reco_files_cp))
                    random_pocs = np.random.choice(
                        total_frames - 1, num_frames, replace=False
                    )

                for reco_file in reco_files:
                    curr_poc = str(int(reco_file.stem.split("_")[0]))

                    if self._is_validation and int(curr_poc) not in random_pocs:
                        continue

                    curr_frame_type = frames_info[curr_poc]["frame_type"]
                    curr_frame_qp = frames_info[curr_poc]["QP"]

                    if self._use_frame_type and self._frame_type != curr_frame_type:
                        continue

                    if self._use_frame_qps and (
                        curr_frame_qp < self._min_frame_qp
                        or curr_frame_qp > self._max_frame_qp
                    ):
                        continue

                    orig_y.append(str(orig_img_dir / reco_file.name))
                    orig_u.append(
                        str(orig_img_dir / f'{reco_file.name.replace("y", "u")}')
                    )
                    orig_v.append(
                        str(orig_img_dir / f'{reco_file.name.replace("y", "v")}')
                    )

                    reco_y.append(str(reco_file))
                    reco_u.append(
                        str(reco_img_dir / f'{reco_file.name.replace("y", "u")}')
                    )
                    reco_v.append(
                        str(reco_img_dir / f'{reco_file.name.replace("y", "v")}')
                    )

                    qp.append(float(curr_frame_qp))

                    if self._use_random_patches:
                        pos_x.append(
                            np.array(random.sample(x_range, self._num_patches))
                        )
                        pos_y.append(
                            np.array(random.sample(y_range, self._num_patches))
                        )
                    else:
                        pos_x.append(0)
                        pos_y.append(0)

        return orig_y, orig_u, orig_v, reco_y, reco_u, reco_v, qp, pos_x, pos_y

    @tf.function
    def read_images(
        self, orig_y, orig_u, orig_v, reco_y, reco_u, reco_v, qp, pos_x, pos_y
    ):
        seq_tag = tf.strings.split(orig_y, "/")[-3]
        width = self._seq_width.lookup(seq_tag)
        height = self._seq_height.lookup(seq_tag)

        orig_y = read_image(orig_y, self._bit_depth, width, height)
        orig_u = read_image(orig_u, self._bit_depth, width // 2, height // 2)
        orig_v = read_image(orig_v, self._bit_depth, width // 2, height // 2)

        reco_y = read_image(reco_y, self._bit_depth, width, height)
        reco_u = read_image(reco_u, self._bit_depth, width // 2, height // 2)
        reco_v = read_image(reco_v, self._bit_depth, width // 2, height // 2)

        qp_step = tf.math.pow(2.0, (qp - 42) / 6.0)
        pos_x = tf.cast(pos_x, tf.int32)
        pos_y = tf.cast(pos_y, tf.int32)

        return (
            seq_tag,
            orig_y,
            orig_u,
            orig_v,
            reco_y,
            reco_u,
            reco_v,
            qp_step,
            pos_x,
            pos_y,
        )

    @tf.function
    def pre_process_input(self, seq_tag, y, u, v, qp_step, pos_x, pos_y):
        """
        Creates input patches
        :param seq_tag: Sequence tag/name
        :param y: luma image
        :param u: cb image
        :param v: cr image
        :param qp_step: QP step
        :param pos_x: left corner positions
        :param pos_y: top corner positions
        :return: Input patches
        """
        with tf.device("/gpu:0"):
            width = self._seq_width.lookup(seq_tag)
            height = self._seq_height.lookup(seq_tag)

            pos_xx = (pos_x - self._pad_size) // 2
            pos_yy = (pos_y - self._pad_size) // 2

            y = pad_image(y, width, height, self._block_size * 2, self._pad_size)
            u = pad_image(
                u, width // 2, height // 2, self._block_size, self._pad_size // 2
            )
            v = pad_image(
                v, width // 2, height // 2, self._block_size, self._pad_size // 2
            )

            y_tl, y_tr, y_bl, y_br = interleave_image(y)

            if self._use_random_patches:
                y_tl = extract_random_patches(
                    y_tl,
                    self._block_size + self._pad_size,
                    pos_xx,
                    pos_yy,
                    self._num_patches,
                )
                y_tr = extract_random_patches(
                    y_tr,
                    self._block_size + self._pad_size,
                    pos_xx,
                    pos_yy,
                    self._num_patches,
                )
                y_bl = extract_random_patches(
                    y_bl,
                    self._block_size + self._pad_size,
                    pos_xx,
                    pos_yy,
                    self._num_patches,
                )
                y_br = extract_random_patches(
                    y_br,
                    self._block_size + self._pad_size,
                    pos_xx,
                    pos_yy,
                    self._num_patches,
                )
                u = extract_random_patches(
                    u,
                    self._block_size + self._pad_size,
                    pos_xx,
                    pos_yy,
                    self._num_patches,
                )
                v = extract_random_patches(
                    v,
                    self._block_size + self._pad_size,
                    pos_xx,
                    pos_yy,
                    self._num_patches,
                )

                qp_step = tf.fill(
                    [
                        self._num_patches,
                        self._block_size + self._pad_size,
                        self._block_size + self._pad_size,
                        1,
                    ],
                    qp_step,
                )
            else:
                y_tl = extract_patches(
                    y_tl, self._block_size + self._pad_size, self._block_size
                )
                y_tr = extract_patches(
                    y_tr, self._block_size + self._pad_size, self._block_size
                )
                y_bl = extract_patches(
                    y_bl, self._block_size + self._pad_size, self._block_size
                )
                y_br = extract_patches(
                    y_br, self._block_size + self._pad_size, self._block_size
                )
                u = extract_patches(
                    u, self._block_size + self._pad_size, self._block_size
                )
                v = extract_patches(
                    v, self._block_size + self._pad_size, self._block_size
                )

                qp_step = tf.fill(
                    [
                        self._seq_num_blocks[seq_tag],
                        self._block_size + self._pad_size,
                        self._block_size + self._pad_size,
                        1,
                    ],
                    qp_step,
                )

            return tf.concat([y_tl, y_tr, y_bl, y_br, u, v, qp_step], axis=3)

    @tf.function
    def pre_process_label(self, seq_tag, y, u, v, pos_x, pos_y):
        """
        Creates label patches
        :param seq_tag: Sequence tag/name
        :param y: luma image
        :param u: cb image
        :param v: cr image
        :param pos_x: left corner positions
        :param pos_y: top corner positions
        :return: Label patches
        """
        with tf.device("/gpu:0"):
            pos_x = pos_x - self._pad_size
            pos_y = pos_y - self._pad_size

            width = self._seq_width.lookup(seq_tag)
            height = self._seq_height.lookup(seq_tag)

            mask = tf.ones_like(y)

            block_size = self._block_size * 2

            mod = tf.math.floormod(height, block_size)
            out_height = tf.cond(
                tf.greater(mod, 0), lambda: height + block_size - mod, lambda: height
            )

            mod = tf.math.floormod(width, block_size)
            out_width = tf.cond(
                tf.greater(mod, 0), lambda: width + block_size - mod, lambda: width
            )

            y = tf.image.pad_to_bounding_box(y, 0, 0, out_height, out_width)
            mask = tf.image.pad_to_bounding_box(mask, 0, 0, out_height, out_width)
            u = tf.image.pad_to_bounding_box(u, 0, 0, out_height // 2, out_width // 2)
            v = tf.image.pad_to_bounding_box(v, 0, 0, out_height // 2, out_width // 2)

            if self._use_random_patches:
                y = extract_random_patches(
                    y, block_size, pos_x, pos_y, self._num_patches
                )
                mask = extract_random_patches(
                    mask, block_size, pos_x, pos_y, self._num_patches
                )
                u = extract_random_patches(
                    u, self._block_size, pos_x // 2, pos_y // 2, self._num_patches
                )
                v = extract_random_patches(
                    v, self._block_size, pos_x // 2, pos_y // 2, self._num_patches
                )
            else:
                y = extract_patches(y, block_size, block_size)
                mask = extract_patches(mask, block_size, block_size)
                u = extract_patches(u, self._block_size, self._block_size)
                v = extract_patches(v, self._block_size, self._block_size)

            y_tl, y_tr, y_bl, y_br = interleave_image(y)
            mask_tl, mask_tr, mask_bl, mask_br = interleave_image(mask)

            return tf.concat(
                [
                    y_tl,
                    y_tr,
                    y_bl,
                    y_br,
                    u,
                    v,
                    mask_tl,
                    mask_tr,
                    mask_bl,
                    mask_br,
                    mask_tl,
                    mask_tl,
                ],
                axis=3,
            )

    def _apply_pipeline(
        self, deco_seq_dirs: List[Path], batch_size: int, seed: int
    ) -> tf.data.Dataset:
        """
        Applies the data pipeline
        :param deco_seq_dirs: List of decoded sequence directories
        :param batch_size: Batch size
        :param seed: Seed for "random" operations
        :return: dataset
        """
        file_list = self._get_file_list(deco_seq_dirs)

        dataset = tf.data.Dataset.from_tensor_slices(file_list)
        dataset = dataset.shuffle(
            buffer_size=len(dataset), seed=seed, reshuffle_each_iteration=False
        )

        dataset = dataset.interleave(
            lambda *args: tf.data.Dataset.from_tensors(self.read_images(*args)),
            num_parallel_calls=tf.data.experimental.AUTOTUNE,
        )

        dataset = dataset.interleave(
            lambda seq_tag, orig_y, orig_u, orig_v, reco_y, reco_u, reco_v, qp, pos_x, pos_y: tf.data.Dataset.zip(
                (
                    tf.data.Dataset.from_tensor_slices(
                        self.pre_process_input(
                            seq_tag, reco_y, reco_u, reco_v, qp, pos_x, pos_y
                        )
                    ),
                    tf.data.Dataset.from_tensor_slices(
                        self.pre_process_label(
                            seq_tag, orig_y, orig_u, orig_v, pos_x, pos_y
                        )
                    ),
                )
            ),
            num_parallel_calls=tf.data.experimental.AUTOTUNE,
        )

        dataset = dataset.batch(batch_size, drop_remainder=True)
        if self._cache_dataset:
            dataset = dataset.cache()

        dataset = dataset.prefetch(tf.data.experimental.AUTOTUNE)

        return dataset

    def create(
        self, seq_name: Optional[str], batch_size: int, seed: int = 1234
    ) -> tf.data.Dataset:
        """
        Creates the dataset
        :param seq_name: Sequence name
        :param batch_size: Batch size
        :param seed: Seed for "random" operations
        :return: Dataset
        """
        if seq_name is None:
            deco_seq_dirs = list_dirs(self._deco_dir)
            random.shuffle(deco_seq_dirs)
        else:
            deco_seq_dirs = [self._deco_dir / seq_name]

        dataset = self._apply_pipeline(deco_seq_dirs, batch_size, seed)
        return dataset
