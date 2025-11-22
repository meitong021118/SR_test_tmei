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

import os
import sys
from pathlib import Path
from typing import Dict, Union

import torch

from common.models import load_torch_model


def torch_to_onnx(
    torch_model_file: Union[Path, str],
    out_onnx_path: Union[Path, str],
    model_config: Union[Dict, Path, str],
):
    # Load model
    model = load_torch_model(model_config["model"]["adaptive_path"], model_config)
    model.load_state_dict(torch.load(torch_model_file))

    # Torch to Onnx
    model.SADL_model.to_onnx(out_onnx_path)

    # remove identity layer (cause errors in SADL conversion)
    exit_code = os.system(
        f"python -m onnxoptimizer {out_onnx_path} {out_onnx_path} -p eliminate_identity"
    )
    if exit_code:
        sys.exit(-1)


def onnx_to_sadl(
    sadl_models_dir,
    onnx_model_path,
    quantizers_dir,
    sadl_int_models_dir,
    base_quantizers,
    orig_params_to_new=None,
):
    sadl_model_file = sadl_models_dir / f"{onnx_model_path.stem}.sadl"
    q_out = quantizers_dir / f"Q_{onnx_model_path.stem}.log"
    command = (
        f"python ../common/conversion/onnx2sadl_modified.py --input_onnx {onnx_model_path} --output {sadl_model_file} "
        f"--out_quant {q_out} --base_quantizers {base_quantizers}"
    )
    if orig_params_to_new is not None:
        command += f" --orig_params_to_new {orig_params_to_new}"
    if os.system(command):
        sys.exit(-1)

    # convert float SADL to int16
    output_file = sadl_int_models_dir / f"{onnx_model_path.stem}.sadl"
    command_int = (
        f"tail -n 1 {q_out} | ./naive_quantization {sadl_model_file} {output_file}"
    )
    if os.system(command_int):
        sys.exit(-1)
