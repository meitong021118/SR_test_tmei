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

import importlib.util
from copy import deepcopy
from pathlib import Path
from typing import Any, Dict, Union

import torch
from torch import nn

from common.util.file_system import read_json_file


def instantiate_from_dict(
    namespace, config: Dict[str, Any], *args: Any, **kwargs: Dict[str, Any]
) -> Any:
    """Instantiate instance from config dict. Value of 'class' in dict should be a class available in namespace.
    Args:
        namespace: load class definition from this namespace
        config: dict containing kwargs for instantiation
        *args: args for instantiation
        **kwargs: additional kwargs for instantiation
    """
    return getattr(namespace, config.pop("class"))(*args, **config, **kwargs)


def load_torch_model(file_path: str, model_config: Union[Dict, Path, str]):
    config = (
        model_config if isinstance(model_config, Dict) else read_json_file(model_config)
    )
    spec_model = importlib.util.spec_from_file_location("model", file_path)
    model = importlib.util.module_from_spec(spec_model)
    spec_model.loader.exec_module(model)
    copy_config = deepcopy(config)
    model = instantiate_from_dict(model, copy_config["model"])
    return model


class FastDCT:
    def __init__(self, dct_size: int, device: str):
        super().__init__()
        self.dct_size = dct_size
        self.device = device

    def blockSubsampleLumaEE141_ps(self, xx):
        if self.dct_size == 2:
            yy = self.blockSubsampleLumaEE141_2x2_ps2(xx)
        else:
            raise ValueError("DCT size unknown", self.dct_size)
        return yy

    def blockDCT_ps(self, xx):
        if self.dct_size == 2:
            yy = self.blockDCT2x2_ps2(xx)
        else:
            raise ValueError("DCT size unknown", self.dct_size)
        return yy

    def iblockDCT_ps(self, xx):
        if self.dct_size == 2:
            yy = self.iblockDCT2x2_ps2(xx)
        else:
            raise ValueError("DCT size unknown", self.dct_size)
        return yy

    def blockDCT_ps_halfsize(self, xx):
        if self.dct_size == 2:
            yy = xx
        else:
            raise ValueError("DCT size unknown", self.dct_size)
        return yy

    def iblockDCT_per_chUV(self, xx):
        dct_ch = self.dct_size * self.dct_size
        ch_n = xx.shape[1] // dct_ch
        yy = torch.Tensor(0).to(self.device)
        for i in range(ch_n):
            yi = self.iblockDCT_ps(xx[:, i * dct_ch:(i + 1) * dct_ch, :, :])
            yy = torch.cat((yy, yi), dim=1)
        return yy

    def blockSubsampleLumaEE141_2x2_ps2(self, xx):
        pix_unshuff = nn.PixelUnshuffle(self.dct_size)
        yy = pix_unshuff(xx)
        new_shape = [yy.shape[0], 1, yy.shape[2], yy.shape[3]]

        rec_dct_reshape = torch.zeros((1, 1, 1, 1), dtype=torch.float32).to(self.device).expand(new_shape).clone()
        a = yy[:, 0, :, :]
        rec_dct_reshape[:, 0, :, :] = a
        return rec_dct_reshape

    def blockDCT2x2_ps2(self, xx):
        pix_unshuff = nn.PixelUnshuffle(self.dct_size)
        yy = pix_unshuff(xx)
        rec_dct_reshape = torch.zeros((1, 1, 1, 1), dtype=torch.float32).to(self.device).expand(yy.shape).clone()

        a = yy[:, 0, :, :]
        b = yy[:, 1, :, :]
        c = yy[:, 2, :, :]
        d = yy[:, 3, :, :]
        t1 = a + b
        t2 = c + d
        t3 = a - b
        t4 = c - d
        c1 = t1 + t2
        c2 = t3 + t4
        c3 = t1 - t2
        c4 = t3 - t4
        rec_dct_reshape[:, 0, :, :] = c1
        rec_dct_reshape[:, 1, :, :] = c2
        rec_dct_reshape[:, 2, :, :] = c3
        rec_dct_reshape[:, 3, :, :] = c4

        return rec_dct_reshape / 4

    def iblockDCT2x2_ps2(self, yy):
        xx = torch.zeros((1, 1, 1, 1), dtype=torch.float32).to(self.device).expand(yy.shape).clone()

        c1 = yy[:, 0, :, :]
        c2 = yy[:, 1, :, :]
        c3 = yy[:, 2, :, :]
        c4 = yy[:, 3, :, :]
        t1 = c1 + c2
        t2 = c3 + c4
        t3 = c1 - c2
        t4 = c3 - c4
        a = t1 + t2
        b = t3 + t4
        c = t1 - t2
        d = t3 - t4
        xx[:, 0, :, :] = a
        xx[:, 1, :, :] = b
        xx[:, 2, :, :] = c
        xx[:, 3, :, :] = d

        pix_shuff = nn.PixelShuffle(self.dct_size)
        xx = pix_shuff(xx)
        return xx
