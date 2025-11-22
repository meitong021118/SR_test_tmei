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

from typing import List, NamedTuple, Tuple, Union

import numpy as np
import torch
from torch import Tensor
from torch.utils.data.dataset import Dataset
from torchvision.transforms.functional import pad

from common.util import Position
from common.util.file_system import (
    check_directory,
    check_file,
    list_dirs,
    list_selected_dirs,
    read_json_file,
)
from common.util.image_ops import pad_image, read_yuv_frame


class PatchInfo(NamedTuple):
    poc: int
    seq_width: int
    seq_height: int
    reco_yuv_path: str
    boun_yuv_path: str
    pred_yuv_path: str
    ipb_yuv_path: str
    orig_yuv_path: str
    slice_qp: int
    base_qp: int
    temporal_layer: int
    slice_type: str
    bit_depth: int
    pos: Position


class NnFilterYuvDataset(Dataset):
    def __init__(
        self,
        deco_dir: str,
        orig_dir: str,
        prop_file: str,
        seq_name: str,
        seq_qps: Union[Tuple[str], List[str]],
        bit_depth: int,
        block_size: int,
        pad_size: int,
        slice_type: str,
        min_slice_qp: int,
        max_slice_qp: int,
        random_patches: bool,
        num_patches: int,
        min_poc: int,
        max_poc: int,
    ):
        """
        Constructor
        :param deco_dir: Directory that contains the decoded video data
        :param orig_dir: Directory that contains the original video data
        :param prop_file: Properties file for the training data
        :param seq_name: Sequence name
        :param seq_qps: list of sequence QPs
        :param bit_depth: Bit-depth for the data
        :param block_size: Block size, without padding
        :param pad_size: Padding size (# of samples taken for a luma block at each side)
        :param slice_type: Slice type (i.e. I, B, *)
        :param min_slice_qp: Minimum frame QP (inclusive)
        :param max_slice_qp: Maximum frame QP (inclusive)
        :param random_patches: Extract patches at random position
        :param num_patches: Number of patches to extract from each frame
        :param min_poc: Minimum index of picture
        :param max_poc: maximum index of picture
        """
        self._bit_depth = bit_depth
        self._block_size = block_size
        self._pad_size = pad_size
        self._random_patches = random_patches
        self._num_patches = num_patches
        prop_file = check_file(prop_file)
        self._seq_name = seq_name
        self._base_qp = None
        self._seq_info = read_json_file(prop_file)
        self._create_patch_lists(
            deco_dir,
            orig_dir,
            seq_name,
            seq_qps,
            slice_type,
            min_slice_qp,
            max_slice_qp,
            min_poc,
            max_poc,
        )

    def _create_patch_lists(
        self,
        root_deco_dir: str,
        root_orig_dir: str,
        global_seq_name: str,
        seq_qps: Union[Tuple[str], List[str]],
        slice_type: str,
        min_slice_qp: int,
        max_slice_qp: int,
        min_poc: int,
        max_poc: int,
    ) -> None:
        """
        Gets the filenames of the images to be processed (original, reconstruction) and the frame QP
        :param root_deco_dir: Directory that contains the decoded video data
        :param root_orig_dir: Directory that contains the original video data
        :param global_seq_name: Sequence name
        :param seq_qps: list of sequence QPs
        :param slice_type: Slice type (i.e. I, P, B, *)
        :param min_slice_qp: Minimum frame QP (inclusive)
        :param max_slice_qp: Maximum frame QP (inclusive)
        """
        root_deco_dir = check_directory(root_deco_dir)
        root_orig_dir = check_directory(root_orig_dir)

        if global_seq_name is None:
            deco_seq_dirs = list_dirs(root_deco_dir)
        else:
            deco_seq_dirs = [root_deco_dir / global_seq_name]

        self._patches = []

        for deco_seq_dir in deco_seq_dirs:
            seq_name = deco_seq_dir.name
            seq_width = self._seq_info[seq_name]["width"]
            seq_height = self._seq_info[seq_name]["height"]
            num_frames = self._seq_info[seq_name]["frames"]
            bit_depth = self._seq_info[seq_name]["bit-depth"]

            if len(seq_qps) > 0:
                qp_dirs = list_selected_dirs(deco_seq_dir, seq_qps)
            else:
                qp_dirs = list_dirs(deco_seq_dir)

            for qp_dir in qp_dirs:
                frames_info = read_json_file(qp_dir / "coding_info.json")
                base_qp = frames_info["base_qp"]
                reco_yuv_path = qp_dir / f"{seq_name}_rec_before_dbf.yuv"
                boun_yuv_path = qp_dir / f"{seq_name}_bs.yuv"
                pred_yuv_path = qp_dir / f"{seq_name}_pred.yuv"
                ipb_yuv_path = qp_dir / f"{seq_name}_bpm.yuv"
                orig_yuv_path = list((root_orig_dir / seq_name).glob("*.yuv"))[0]

                for curr_poc in range(min_poc, min(num_frames, max_poc)):
                    curr_slice_type = frames_info["POC"][str(curr_poc)]["slice_type"]
                    curr_slice_qp = frames_info["POC"][str(curr_poc)]["slice_qp"]
                    curr_tid = frames_info["POC"][str(curr_poc)]["temporal_layer"]

                    if (
                        (slice_type != "*" and slice_type != curr_slice_type)
                        or (curr_slice_qp < min_slice_qp)
                        or (curr_slice_qp > max_slice_qp)
                    ):
                        continue

                    # compute position
                    if self._random_patches:
                        positions = self._compute_random_positions(
                            seq_width, seq_height, self._num_patches
                        )
                    else:
                        positions = self._compute_predetermined_positions(
                            seq_width, seq_height
                        )

                    for pos in positions:
                        patch = PatchInfo(
                            curr_poc,
                            seq_width,
                            seq_height,
                            reco_yuv_path,
                            boun_yuv_path,
                            pred_yuv_path,
                            ipb_yuv_path,
                            orig_yuv_path,
                            curr_slice_qp,
                            base_qp,
                            curr_tid,
                            curr_slice_type,
                            bit_depth,
                            pos,
                        )
                        self._patches.append(patch)

    def _compute_random_positions(
        self, width: int, height: int, num_patches: int
    ) -> List[Position]:
        luma_bs = self._block_size
        max_x = (
            luma_bs * (width // luma_bs)
            if width % luma_bs > 0
            else luma_bs * (width // luma_bs - 1)
        )
        max_y = (
            luma_bs * (height // luma_bs)
            if height % luma_bs > 0
            else luma_bs * (height // luma_bs - 1)
        )

        x = np.random.randint(self._pad_size, max_x + self._pad_size + 1, num_patches)
        y = np.random.randint(self._pad_size, max_y + self._pad_size + 1, num_patches)

        x = (x // 2) * 2
        y = (y // 2) * 2
        positions = []
        for idx in range(num_patches):
            positions.append(Position(x[idx], y[idx]))
        return positions

    def _compute_predetermined_positions(
        self, width: int, height: int
    ) -> List[Position]:
        luma_bs = self._block_size
        max_x = (
            luma_bs * (width // luma_bs)
            if width % luma_bs > 0
            else luma_bs * (width // luma_bs - 1)
        )
        max_y = (
            luma_bs * (height // luma_bs)
            if height % luma_bs > 0
            else luma_bs * (height // luma_bs - 1)
        )
        positions = []
        for x in range(self._pad_size, max_x + self._pad_size + 1, luma_bs):
            for y in range(self._pad_size, max_y + self._pad_size + 1, luma_bs):
                positions.append(Position(x, y))
        return positions

    def _create_input_data(
        self,
        reco_y: Tensor,
        reco_u: Tensor,
        reco_v: Tensor,
        boun_y: Tensor,
        boun_u: Tensor,
        boun_v: Tensor,
        pred_y: Tensor,
        pred_u: Tensor,
        pred_v: Tensor,
        ipb_y: Tensor,
        ipb_u: Tensor,
        ipb_v: Tensor,
        slice_qp: Tensor,
        base_qp: Tensor,
        pos_x: int,
        pos_y: int,
    ) -> Tensor:
        """
        Creates input data
        :param reco_y: luma reconstruction image
        :param reco_u: cb reconstruction image
        :param reco_v: cr reconstruction image
        :param boun_y: luma boundary stength image
        :param boun_u: cb boundary stength image
        :param boun_v: cr boundary stength image
        :param qp: QP
        :param pos_x: left corner position
        :param pos_y: top corner position
        :return: Patch
        """
        if self._pad_size > 0:
            reco_y = pad_image(reco_y, self._block_size, self._pad_size)
            reco_u = pad_image(reco_u, self._block_size // 2, self._pad_size // 2)
            reco_v = pad_image(reco_v, self._block_size // 2, self._pad_size // 2)

            boun_y = pad_image(boun_y, self._block_size, self._pad_size)
            boun_u = pad_image(boun_u, self._block_size // 2, self._pad_size // 2)
            boun_v = pad_image(boun_v, self._block_size // 2, self._pad_size // 2)

            pred_y = pad_image(pred_y, self._block_size, self._pad_size)
            pred_u = pad_image(pred_u, self._block_size // 2, self._pad_size // 2)
            pred_v = pad_image(pred_v, self._block_size // 2, self._pad_size // 2)

            ipb_y = pad_image(ipb_y, self._block_size, self._pad_size)

        patch_size = self._block_size + self._pad_size * 2

        actual_y_pos_x = pos_x - self._pad_size
        actual_y_pos_y = pos_y - self._pad_size

        actual_uv_pos_x = (pos_x - self._pad_size) // 2
        actual_uv_pos_y = (pos_y - self._pad_size) // 2

        input_data = {}
        input_data["rec_before_dbf_Y"] = reco_y[
            :,
            actual_y_pos_y : actual_y_pos_y + patch_size,
            actual_y_pos_x : actual_y_pos_x + patch_size,
        ]
        input_data["rec_before_dbf_U"] = reco_u[
            :,
            actual_uv_pos_y : actual_uv_pos_y + patch_size // 2,
            actual_uv_pos_x : actual_uv_pos_x + patch_size // 2,
        ]
        input_data["rec_before_dbf_V"] = reco_v[
            :,
            actual_uv_pos_y : actual_uv_pos_y + patch_size // 2,
            actual_uv_pos_x : actual_uv_pos_x + patch_size // 2,
        ]
        input_data["pred_Y"] = pred_y[
            :,
            actual_y_pos_y : actual_y_pos_y + patch_size,
            actual_y_pos_x : actual_y_pos_x + patch_size,
        ]
        input_data["pred_U"] = pred_u[
            :,
            actual_uv_pos_y : actual_uv_pos_y + patch_size // 2,
            actual_uv_pos_x : actual_uv_pos_x + patch_size // 2,
        ]
        input_data["pred_V"] = pred_v[
            :,
            actual_uv_pos_y : actual_uv_pos_y + patch_size // 2,
            actual_uv_pos_x : actual_uv_pos_x + patch_size // 2,
        ]
        input_data["bs_Y"] = boun_y[
            :,
            actual_y_pos_y : actual_y_pos_y + patch_size,
            actual_y_pos_x : actual_y_pos_x + patch_size,
        ]
        input_data["bs_U"] = boun_u[
            :,
            actual_uv_pos_y : actual_uv_pos_y + patch_size // 2,
            actual_uv_pos_x : actual_uv_pos_x + patch_size // 2,
        ]
        input_data["bs_V"] = boun_v[
            :,
            actual_uv_pos_y : actual_uv_pos_y + patch_size // 2,
            actual_uv_pos_x : actual_uv_pos_x + patch_size // 2,
        ]
        input_data["qp_base"] = base_qp * torch.ones(
            input_data["rec_before_dbf_Y"].shape
        )
        input_data["qp_slice"] = slice_qp * torch.ones(
            input_data["rec_before_dbf_Y"].shape
        )

        input_data["ipb_Y"] = ipb_y[
            :,
            actual_y_pos_y : actual_y_pos_y + patch_size,
            actual_y_pos_x : actual_y_pos_x + patch_size,
        ]

        return input_data

    def _create_label_data(
        self, y: Tensor, u: Tensor, v: Tensor, pos_x: int, pos_y: int
    ) -> Tensor:
        """
        Creates label data
        :param y: luma image
        :param u: cb image
        :param v: cr image
        :param pos_x: left corner position
        :param pos_y: top corner position
        :return: Patch
        """

        if self._pad_size > 0:
            _, height, width = y.shape
            mod = width % self._block_size
            right_padding = self._block_size - mod if mod > 0 else 0
            mod = height % self._block_size
            bottom_padding = self._block_size - mod if mod > 0 else 0

            mask = torch.ones(y.shape)
            mask = pad(mask, [0, 0, right_padding, bottom_padding])

            y = pad(y, [0, 0, right_padding, bottom_padding])
            u = pad(u, [0, 0, right_padding // 2, bottom_padding // 2])
            v = pad(v, [0, 0, right_padding // 2, bottom_padding // 2])

        actual_pos_x = pos_x - self._pad_size
        actual_pos_y = pos_y - self._pad_size

        label_data = {}
        label_data["orig_Y"] = y[
            :,
            actual_pos_y : actual_pos_y + self._block_size,
            actual_pos_x : actual_pos_x + self._block_size,
        ]
        label_data["mask_Y"] = mask[
            :,
            actual_pos_y : actual_pos_y + self._block_size,
            actual_pos_x : actual_pos_x + self._block_size,
        ]
        actual_pos_x //= 2
        actual_pos_y //= 2
        label_data["orig_U"] = u[
            :,
            actual_pos_y : actual_pos_y + self._block_size // 2,
            actual_pos_x : actual_pos_x + self._block_size // 2,
        ]
        label_data["orig_V"] = v[
            :,
            actual_pos_y : actual_pos_y + self._block_size // 2,
            actual_pos_x : actual_pos_x + self._block_size // 2,
        ]
        mask_UV = torch.nn.functional.pixel_unshuffle(label_data["mask_Y"], 2)

        label_data["mask_U"] = mask_UV[0:1, :, :]
        label_data["mask_V"] = mask_UV[0:1, :, :]

        return label_data

    def __len__(self) -> int:
        """
        Dataset length
        """
        return len(self._patches)

    def __getitem__(self, idx: int) -> Tuple[Tensor, Tensor]:
        """
        Returns a single item (input and label)
        :param idx: Index
        :return: input and label data
        """
        patch = self._patches[idx]

        orig_y, orig_u, orig_v = read_yuv_frame(
            patch.orig_yuv_path,
            patch.seq_width,
            patch.seq_height,
            patch.bit_depth,
            1024.0,
            False,
            patch.poc,
        )

        pos_x, pos_y = patch.pos

        reco_y, reco_u, reco_v = read_yuv_frame(
            patch.reco_yuv_path,
            patch.seq_width,
            patch.seq_height,
            self._bit_depth,
            1024.0,
            False,
            patch.poc,
        )

        boun_y, boun_u, boun_v = read_yuv_frame(
            patch.boun_yuv_path,
            patch.seq_width,
            patch.seq_height,
            self._bit_depth,
            1024.0,
            False,
            patch.poc,
        )

        pred_y, pred_u, pred_v = read_yuv_frame(
            patch.pred_yuv_path,
            patch.seq_width,
            patch.seq_height,
            self._bit_depth,
            1024.0,
            False,
            patch.poc,
        )

        ipb_y, ipb_u, ipb_v = read_yuv_frame(
            patch.ipb_yuv_path,
            patch.seq_width,
            patch.seq_height,
            self._bit_depth,
            2.0,
            True,
            patch.poc,
        )

        slice_qp = float(patch.slice_qp) / 64.0
        base_qp = float(patch.base_qp) / 64.0

        input_data = self._create_input_data(
            reco_y,
            reco_u,
            reco_v,
            boun_y,
            boun_u,
            boun_v,
            pred_y,
            pred_u,
            pred_v,
            ipb_y,
            ipb_u,
            ipb_v,
            slice_qp,
            base_qp,
            pos_x,
            pos_y,
        )
        label_data = self._create_label_data(orig_y, orig_u, orig_v, pos_x, pos_y)

        return input_data, label_data, base_qp, slice_qp
