"""
/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2024, ITU/ISO/IEC
* All rights reserved.
*
* Redistribution and use in source and binary forms, with or without
* modification, are permitted provided that the following conditions are met:
*
*  * Redistributions of source code must retain the above copyright notice,
*    this list of conditions and the following disclaimer.
*  * Redistributions in binary form must reproduce the above copyright notice,
*    this list of conditions and the following disclaimer in the documentation
*    and/or other materials provided with the distribution.
*  * Neither the name of the ITU/ISO/IEC nor the names of its contributors may
*    be used to endorse or promote products derived from this software without
*    specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
* IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
* ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
* BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
* CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
* SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
* INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
* CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
* ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
* THE POSSIBILITY OF SUCH DAMAGE.
"""

from pathlib import Path
from typing import Tuple

import numpy as np
import torch
from torch import Tensor

from common.util import DEVICE


def normalise_image(in_img: np.ndarray, normalize_factor: int) -> Tensor:
    """
    Normalises an image
    :param in_img: Input image
    :param normalize_factor: Factor for normalization
    :return: Normalised image
    """
    out_img = torch.from_numpy(in_img.astype(np.float32)).to(DEVICE)
    out_img = out_img.div(normalize_factor)
    out_img = out_img.unsqueeze(0)
    return out_img


def read_yuv_frame(
    file_path: Path,
    width: int,
    height: int,
    bit_depth: int,
    normalize_factor: int,
    ipb: bool,
    frame_idx: int,
    frame_skip: int = 0,
    temporal_subsample_ratio: int = 1,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """
    Reads YUV frame
    :param file_path: Absolute file path
    :param width: Luma width
    :param height: Luma height
    :param bit_depth: Bit-depth
    :param frame_idx: Frame index
    :param frame_skip: Number of frames to skip
    :param temporal_subsample_ratio: Temporal subsample ratio (see VTM config)
    :return: Y, U, V frames
    """
    word = 1 if bit_depth == 8 else 2
    pix_type = np.uint8 if bit_depth == 8 else np.uint16

    frame_pos = (frame_idx + frame_skip) * temporal_subsample_ratio
    frame_size = width * height * word * 3 // 2

    uv_width = width // 2
    uv_height = height // 2

    with open(file_path, "rb") as stream:
        stream.seek(frame_pos * frame_size)

        y = np.frombuffer(stream.read(width * height * word), pix_type)
        u = np.frombuffer(stream.read(uv_width * uv_height * word), pix_type)
        v = np.frombuffer(stream.read(uv_width * uv_height * word), pix_type)

    y = np.reshape(y, (height, width))
    u = np.reshape(u, (height // 2, width // 2))
    v = np.reshape(v, (height // 2, width // 2))

    if bit_depth == 8:
        pix_type = np.uint16
        y = y.astype(pix_type) * 4
        u = u.astype(pix_type) * 4
        v = v.astype(pix_type) * 4

    if ipb:
        # first right shift: Ipred=0, IBC=1, Uni-pred=2, bi-pred=3
        y = np.right_shift(y, 1)
        u = np.right_shift(u, 1)
        v = np.right_shift(v, 1)
        # Ipred/IBV=0, Unipred=1, Bi-pred=2
        y = (y == 0) + y - 1
        u = (u == 0) + u - 1
        v = (v == 0) + v - 1

    y = normalise_image(y, normalize_factor)
    u = normalise_image(u, normalize_factor)
    v = normalise_image(v, normalize_factor)

    return y, u, v


def pad_image(in_image: Tensor, block_size: int, border_size: int) -> Tensor:
    """
    Applies padding to the input image
    :param in_image: Input image
    :param block_size: Size of the actual block (final output size)
    :param border_size: Number of samples added to each side of the block size
    :return: Padded image
    """
    _, height, width = in_image.shape

    mod = width % block_size
    if mod > 0:
        right_border = border_size + block_size - mod
    else:
        right_border = border_size

    mod = height % block_size
    if mod > 0:
        bottom_border = border_size + block_size - mod
    else:
        bottom_border = border_size

    transform = torch.nn.ConstantPad2d(
        (border_size, right_border, border_size, bottom_border), 0.0
    )
    out_image = transform(in_image)
    return out_image
