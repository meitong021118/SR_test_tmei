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
from tempfile import NamedTemporaryFile
from typing import Any, Dict, Tuple, Union
import torch

import nnc_core
import numpy as np
from framework.mpeg_applications.utils import icnn_tools

import config
from common.conversion.torch2sadl import onnx_to_sadl, torch_to_onnx
from common.util.regex import get_regex_groups_from_org_zip_file
from common.util.file_system import read_json_file
from v2_decomposed_parameters.models.model_nnr import PytorchModel


def get_dim(dim_shape, decp_id):
    decp_config = read_json_file("models/mul_decp.json")
    decp_dims = decp_config[decp_id]

    for tmp_decp_dim in decp_dims:
        if dim_shape == decp_config[decp_id][tmp_decp_dim][0] + decp_config[decp_id][tmp_decp_dim][1]:
            return decp_dims[tmp_decp_dim]
    return [0, dim_shape, 1]


def create_enc_info() -> Dict:
    param_opt = True
    temporal_context = False

    info = {
        "cabac_unary_length_minus1": 10,
        "param_opt_flag": param_opt,
        "partial_data_counter": 0,
    }

    if config.PUT_SYNTAX():
        info["node_id_present_flag"] = 1
        info["device_id"] = 0
        info["parent_node_id_present_flag"] = 1
        info["parent_node_id_type"] = nnc_core.hls.ParentNodeIdType.ICNN_NDU_ID
        info["parent_device_id"] = 0

    if config.TEMPORAL_CONTEXT():
        info["temporal_context_modeling_flag"] = 1 if temporal_context else 0

    return info


def get_model_data_info(
    model_path: Union[Path, str],
    model_config: Dict,
    is_overf_model: bool,
    decp_id: str,
    block_size: int = 0,
    pad_size: int = 0,
) -> Tuple[PytorchModel, Dict]:
    model = PytorchModel(
        model_config,
        block_size,
        pad_size,
        decp_id,
    )
    path = model_path if isinstance(model_path, str) else str(model_path)
    model_params = model.load_model(path, is_overf_model)
    return model, model_params


def compress_one_model_and_2sadl(
    overfitted_model_dir: Path,
    base_model_file: Path,
    model_config: Dict,
    base_quantizers: Path,
    map_orig_params_to_new,
    nnr_models_dir: Path,
    onnx_models_dir: Path,
    sadl_float_dir: Path,
    sadl_int_dir: Path,
    quantizers_dir: Path,
    train_loader: Any,
    block_size: int,
    pad_size: int,
    decp_id: str,
    to_sadl: bool,
):
    enc_info = create_enc_info()

    qp_density = 2

    approx_method = "uniform"
    nnr_qp = -40
    opt_qp = True
    disable_dq = True
    lambda_scale = 0.0
    cb_size_ratio = 5000
    q_mse = 0.00001
    inc_bn_folding = False

    qp_step = 1
    bias = 0.005

    overfitted_model_dir = Path(overfitted_model_dir)
    nnr_models_dir = Path(nnr_models_dir)
    onnx_models_dir = Path(onnx_models_dir)
    sadl_float_dir = Path(sadl_float_dir)
    sadl_int_dir = Path(sadl_int_dir)
    quantizers_dir = Path(quantizers_dir)

    overfitted_model_file = overfitted_model_dir / "models" / "best_model.pt"

    matched_groups = get_regex_groups_from_org_zip_file(overfitted_model_dir.name)
    output_stem = matched_groups.group(1)

    print("-----------------------------")
    print(output_stem)
    print("-----------------------------")

    _, overfitted_model_params = get_model_data_info(
        overfitted_model_file, model_config, True, decp_id, block_size, pad_size,
    )
    base_model, base_model_params = get_model_data_info(
        base_model_file, model_config, False, decp_id, block_size, pad_size,
    )

    approx_data = base_model.init_approx_data(
        base_model_params, qp_density, scan_order=0
    )

    approx_info = nnc_core.nnr_model.ApproxInfo(
        approx_data,
        base_model.model_info,
        approx_method,
        nnr_qp,
        opt_qp,
        disable_dq,
        lambda_scale,
        cb_size_ratio,
        q_mse,
    )

    nnr_qp = np.int32(nnr_qp)
    diff_qp = nnr_qp

    model_param_diff = icnn_tools.model_diff(overfitted_model_params, base_model_params)

    diff_dec_approx_params = {"parameters": {}, "put_node_depth": {}}

    # Iterative QP
    if config.OPT_QP() and opt_qp:
        base_model.set_dataset(train_loader)
        ref_perf, _, _ = base_model.eval_model(base_model_params)
        with NamedTemporaryFile(
            dir="/tmp", suffix=".nnr", prefix="bitstream_", delete=False
        ) as tmp_nnr_bs:
            diff_qp = icnn_tools.opt_qp(
                diff_qp,
                model_param_diff,
                base_model_params,
                diff_dec_approx_params,
                base_model,
                base_model.model_info,
                ref_perf,
                approx_data,
                approx_info,
                enc_info,
                inc_bn_folding,
                tmp_nnr_bs.name,
                1,
                save_bitstreams=False,
                tml=None,
                sbt_args=None,
                bias=bias,
                qp_step=qp_step,
                crit="acc",
            )

    approx_data["parameters"] = model_param_diff

    approx_info.apply_qp(approx_data, base_model.model_info, diff_qp)

    bitstream_path = nnr_models_dir / "nnr" / f"{output_stem}.nnr"

    # Approximate and encode
    len_of_bs, enc_diff_rec_approx_data = nnc_core.approx_and_enc(
        base_model.model_info,
        approx_data,
        diff_dec_approx_params,
        approx_info,
        enc_info,
        num_workers=4,
        bs_filename=bitstream_path,
        tml=None,
        n_epochs=1,
        epoch=1,
        client=0,
        sbt_args=None,
    )
    assert (
        len(enc_diff_rec_approx_data["parameters"]) > 0
    ), "The weight update was fully sparsified"

    # Decode
    diff_rec_approx_data, bs_size, dec_modtel_info, res = nnc_core.dec_and_rec(
        bitstream_path,
        True,
        tml=None,
        epoch=1,
        client=0,
        parameter_index=base_model.model_info["parameter_index"],
        parameter_dimensions=base_model.model_info["parameter_dimensions"],
        dec_approx_param_base=diff_dec_approx_params,
        update_base_param=True,
    )

    # Write decp_id with nnr
    decp_id_element = int(decp_id).to_bytes(1, byteorder="big")

    with open(bitstream_path, "rb") as file:
        nnr_bitstream = file.read()

    combined_bitstream = decp_id_element + nnr_bitstream

    with open(bitstream_path, "wb") as file:
        file.write(combined_bitstream)

    # Restoration
    restored_params = icnn_tools.add(
        base_model_params, diff_rec_approx_data["parameters"]
    )

    # Save of decomposed multiplier
    saved_model_path = nnr_models_dir / f"nnr_raw_{output_stem}.pt"
    base_model.restore_and_save(restored_params, str(saved_model_path))

    # Reconstruction to complete representation of multiplier
    restored_params = torch.load(str(saved_model_path))
    base_model.model.load_state_dict(restored_params)

    for module_name in restored_params.keys():
        if "multiplier" in module_name:
            module_weight = restored_params[module_name]
            [dim1, dim2, _] = get_dim(module_weight.shape[0], decp_id)
            decp_weight1 = module_weight[0:dim1, ...]
            if dim1 != 0:
                decp_weight2 = module_weight[dim1:, ...].transpose(1, 0)
                complete_weight = (decp_weight1 @ decp_weight2).reshape(int(dim1 * dim2), 1, 1)
                restored_params[module_name] = complete_weight
            else:
                restored_params[module_name] = module_weight.reshape(int(dim2), 1, 1)

    saved_model_path = nnr_models_dir / f"nnr_{output_stem}.pt"
    torch.save(restored_params, saved_model_path)

    if to_sadl:
        # Torch to Onnx
        out_onnx_path = onnx_models_dir / saved_model_path.stem
        torch_to_onnx(saved_model_path, out_onnx_path, model_config)

        # Onnx to SADL and quantized by using base model's quantizers
        onnx_to_sadl(
            sadl_float_dir,
            out_onnx_path,
            quantizers_dir,
            sadl_int_dir,
            base_quantizers,
            map_orig_params_to_new,
        )
