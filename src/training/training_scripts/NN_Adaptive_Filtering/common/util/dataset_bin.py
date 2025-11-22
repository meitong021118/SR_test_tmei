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

from typing import List, Tuple

import numpy as np
import torch
from torch import Tensor
from torch.utils.data.dataset import Dataset


class NnFilterBinDataset(Dataset):
    def __init__(
        self,
        data_path: str,
        block_size: int,
        pad_size: int,
        input_keys: List[str],
        label_keys: List[str],
        num_patches: int,
        data_type: np.dtype,
    ):
        """
        Constructor
        :param data_path: Directory that contains the decoded video data
        :param block_size: Block size, without padding
        :param pad_size: Padding size (# of samples taken for a luma block at each side)
        :param input_keys: Keys of input data dictionary
        :param label_kyes: Keys of label data dictionary
        :param num_patches: Number of patches in the dataset
        :param data_type: Type of data in binary data file
        """

        self._data_path = data_path
        self._block_size_y = block_size
        self._block_size_uv = block_size // 2
        self._pad_size = pad_size
        self._num_patches = num_patches
        self._data_type = data_type
        self._input_keys = input_keys
        self._label_keys = label_keys
        self._patch_size_y = self._block_size_y + self._pad_size * 2
        self._patch_size_uv = self._patch_size_y // 2
        num_channels_input_Y = 4
        num_channels_input_uv = 6
        num_channels_label_Y = 2
        num_channels_label_uv = 4
        self._num_scalar = 2
        self._input_block_volume = (
            num_channels_input_Y * self._patch_size_y**2
            + num_channels_input_uv * self._patch_size_uv**2
        )
        self._label_block_volume = (
            num_channels_label_Y * self._block_size_y**2
            + num_channels_label_uv * self._block_size_uv**2
        )
        self._shape_input_y = (1, self._patch_size_y, self._patch_size_y)
        self._shape_input_uv = (1, self._patch_size_uv, self._patch_size_uv)
        self._shape_label_y = (1, self._block_size_y, self._block_size_y)
        self._shape_label_uv = (1, self._block_size_uv, self._block_size_uv)

    def __len__(self) -> int:
        """
        Dataset length
        """
        return self._num_patches

    def __getitem__(self, idx: int) -> Tuple[Tensor, Tensor]:
        """
        Returns a single item (input and label)
        :param idx: Index
        :return: input and label data
        """

        input_offset = (
            self._input_block_volume * idx * np.dtype(self._data_type).itemsize
        )
        label_offset = (
            self._label_block_volume * idx * np.dtype(self._data_type).itemsize
        )
        qp_offset = self._num_scalar * idx * np.dtype(self._data_type).itemsize

        with open(self._data_path) as f:
            data = np.fromfile(
                f,
                dtype=self._data_type,
                count=self._input_block_volume
                + self._label_block_volume
                + self._num_scalar,
                offset=input_offset + label_offset + qp_offset,
            )

        input_data = {}
        label_data = {}
        for k in self._input_keys:
            if "Y" in k:
                input_data[k] = data[: self._patch_size_y**2]
                input_data[k] = input_data[k].reshape(self._shape_input_y)
                data = np.delete(data, range(self._patch_size_y**2))
            else:
                input_data[k] = data[: self._patch_size_uv**2]
                input_data[k] = input_data[k].reshape(self._shape_input_uv)
                data = np.delete(data, range(self._patch_size_uv**2))

            input_data[k] = torch.from_numpy(input_data[k])

        for k in self._label_keys:
            if "Y" in k:
                label_data[k] = data[: self._block_size_y**2]
                label_data[k] = label_data[k].reshape(self._shape_label_y)
                data = np.delete(data, range(self._block_size_y**2))
            else:
                label_data[k] = data[: self._block_size_uv**2]
                label_data[k] = label_data[k].reshape(self._shape_label_uv)
                data = np.delete(data, range(self._block_size_uv**2))

            label_data[k] = torch.from_numpy(label_data[k])

        input_data["qp_base"] = data[-2] * torch.ones(self._shape_input_y)
        input_data["qp_slice"] = data[-1] * torch.ones(self._shape_input_y)

        return input_data, label_data
