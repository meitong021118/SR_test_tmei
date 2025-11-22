"""
/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2023, ITU/ISO/IEC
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

from typing import Dict, Iterable, Any, Union
import json
from functools import partial

import numpy as np

import torch
from torch.utils.data import Dataset
from torchvision.transforms import Compose


class ToTensor:
    """Converts all values in a dictionary from numpy to a Torch Tensor"""

    def __call__(self, sample: Dict[Any, np.ndarray]) -> Dict[Any, torch.Tensor]:
        return {comp: torch.from_numpy(block) for comp, block in sample.items()}


class Augment:
    """
    Applies a sequence of augmentations randomly to all values in sample. All augmentations in the sequence are independantly
    applied but with the same probability. All values in sample are augmented or not for each augmentation.
    """

    AUGMENTATIONS = {
        "vflip": partial(torch.flip, dims=[-1]),
        "hflip": partial(torch.flip, dims=[-2]),
        "transpose": partial(torch.transpose, dim0=-1, dim1=-2),
    }

    def __init__(self, augs: Iterable[str] = [], aug_prob: float = 0.2):
        self.augs = augs
        self.aug_prob = aug_prob

    def __call__(self, sample: Dict[Any, torch.Tensor]) -> Dict[Any, torch.Tensor]:
        for aug in self.augs:
            if torch.randn(1) < self.aug_prob:
                for comp, block in sample.items():
                    sample[comp] = self.AUGMENTATIONS[aug](block)
        return sample


class FilterDataset(Dataset):
    """Binary dataset created using the common data dumping framework"""

    def __init__(
        self,
        desc_file: str,
        norm_value: Dict[str, Union[int, float]],
        augs: Iterable[str] = [],
        aug_prob: float = 0.2,
        nb_worker: int = 1,
        out_type: str = "float32",
    ):
        """
        Args:
            desc_file: dataset description json file
            norm_value: normalisation values for specific components to override default
            augs: augmentations to apply
            aug_prob: probability of applying each augmentation
        """
        self.norm_value = norm_value
        self.transform = Compose([ToTensor(), Augment(augs, aug_prob)])
        self.out_type = out_type

        with open(desc_file) as f:
            self.description = json.load(f)

        self.luma_patch_size = (
            self.description["patch_size"] + 2 * self.description["border_size"]
        )
        self.block_volume = (
            len(self.description["components"]) * self.luma_patch_size ** 2
        )
        self.shape_input = (
            1,
            self.luma_patch_size,
            self.luma_patch_size,
            len(self.description["components"]),
        )
        self.files = []
        for i in range(nb_worker):
            self.files.append(open(self.description["data"], "rb"))

    def __len__(self) -> int:
        return self.description["nb_patches"]

    def __getitem__(self, idx: int) -> Dict[Any, np.ndarray]:
        if torch.is_tensor(idx):
            idx = idx.tolist()

        id_file = torch.utils.data.get_worker_info().id
        offset = self.block_volume * idx * np.dtype(self.description["type"]).itemsize
        self.files[id_file].seek(offset, 0)
        v = self.files[id_file].read(
            self.block_volume * np.dtype(self.description["type"]).itemsize
        )
        block = np.frombuffer(
            v,
            dtype=self.description["type"],
            count=self.block_volume,
        ).reshape(self.shape_input)

        components = dict(
            zip(
                self.description["components"],
                np.moveaxis(block, -1, 0).astype(self.out_type),
            )
        )
        if self.description["type"].startswith("int"):
            components = {
                comp: block / self.norm_value.get(comp)
                for comp, block in components.items()
            }
        return self.transform(components) if self.transform else components


# to todo later
class FilterDatasetOnTheFly(Dataset):
    """Binary dataset created on the fly"""

    @staticmethod
    def is_comp_chroma(component):
        return component.endswith("_U") or component.endswith("_V")

    def __getitem__(self, idx: int) -> Dict[Any, np.ndarray]:
        if torch.is_tensor(idx):
            idx = idx.tolist()

        with open(self.description["data"]) as f:
            block = np.fromfile(
                f,
                dtype=self.description["type"],
                count=self.block_volume,
                offset=self.block_volume
                * idx
                * np.dtype(self.description["type"]).itemsize,
            )
        comp_blocks = np.array_split(block, np.cumsum(self.component_volumes))

        components = {}
        for comp, block, is_chroma in zip(
            self.description["components"], comp_blocks, self.are_components_chroma
        ):
            if is_chroma:
                components[comp] = block.reshape(
                    1, self.chroma_patch_size, self.chroma_patch_size
                ).astype(self.out_type)
            else:
                components[comp] = block.reshape(
                    1, self.luma_patch_size, self.luma_patch_size
                ).astype(self.out_type)

        if self.description["type"].startswith("int"):
            components = {
                comp: block
                / self.specific_norm_value.get(comp, self.default_norm_value)
                for comp, block in components.items()
            }
        return self.transform(components) if self.transform else components


class MockDataset(Dataset):
    """A dataset mocking LumaChromaDataset, for debugging purposes. Additional *args and **kwargs are ignored to reduce config changes required for use."""

    def __init__(
        self, *args: Any, length: int, patch_size: int = 144, **kwargs: Dict[Any, Any]
    ):
        """
        Args:
            args: additional args, that are ignored
            length: the length of the mock dataset
            luma_patch_size: the size of generated luma patches
            kwargs: additional kwargs, that are ignored
        """
        print(f"MockDataset is ignoring *args: '{list(args)}'")
        print(f"MockDataset is ignoring **kwargs: '{dict(kwargs)}'")
        self.length = length
        self.patch_size = (1, patch_size, patch_size)
        self.components = [
            "org_Y",
            "org_U",
            "org_V",
            "pred_Y",
            "pred_U",
            "pred_V",
            "rec_before_dbf_Y",
            "rec_before_dbf_U",
            "rec_before_dbf_V",
            "bs_Y",
            "bs_U",
            "bs_V",
            "qp_base",
            "qp_slice",
            "ipb_Y",
        ]

    def __len__(self) -> int:
        return self.length

    def __getitem__(self, idx: int) -> Dict[str, torch.Tensor]:
        return {comp: torch.rand(*(self.patch_size)) for comp in self.components}
