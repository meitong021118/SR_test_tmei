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

import argparse
import os
import sys
from pathlib import Path
from tempfile import NamedTemporaryFile

import nnc_core
import torch
from framework.mpeg_applications.utils import icnn_tools

from common.conversion.sadl2torch import create_model, map_params
from common.conversion.torch2sadl import torch_to_onnx
from common.util.file_system import read_json_file, write_json_file
from wu_encoding import get_model_data_info


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser("Decoding weight-update")
    parser.add_argument("--arch", type=str, required=True, help="Model architecture")
    parser.add_argument(
        "--base_model", type=str, required=True, help="Path to base model"
    )
    parser.add_argument(
        "--nnr_bitstream", type=str, required=True, help="Path to NNR bitstream"
    )
    parser.add_argument(
        "--reco_model", type=str, required=True, help="Path to reconstructed model"
    )
    return parser.parse_args()


def get_dim(dim_shape, decp_id):
    decp_config = read_json_file("models/mul_decp.json")
    decp_dims = decp_config[decp_id]

    for tmp_decp_dim in decp_dims:
        if dim_shape == decp_config[decp_id][tmp_decp_dim][0] + decp_config[decp_id][tmp_decp_dim][1]:
            return decp_dims[tmp_decp_dim]
    return [0, dim_shape, 1]


def decode_weight_udpate_and_2sadl():
    if args.arch not in ["lop4"]:
        print(f"{args.arch} not supported")

    base_model_config = read_json_file("models/models.json")[args.arch]
    nnr_bitstream_file = Path(args.nnr_bitstream)

    with NamedTemporaryFile() as dq_torch_file, NamedTemporaryFile() as reco_torch_file, NamedTemporaryFile() as onnx_file, NamedTemporaryFile() as sadl_f_file, NamedTemporaryFile() as quantiser_file, NamedTemporaryFile() as base_quantizers_file, NamedTemporaryFile() as map_orig_params_to_new_file, NamedTemporaryFile() as nnr_element_file:
        dq_model, base_model_quantizers = create_model(
            args.base_model, base_model_config, args.arch
        )
        torch.save(dq_model.state_dict(), dq_torch_file.name)
        write_json_file(base_model_quantizers, base_quantizers_file.name)

        # Read decp_id
        with open(nnr_bitstream_file, "rb") as file:
            decp_id_element = file.read(1)
            nnr_element = file.read()

        with open(nnr_element_file.name, "wb") as file:
            file.write(nnr_element)

        decp_id = str(int.from_bytes(decp_id_element, byteorder="big")).zfill(2)

        base_model, base_model_params = get_model_data_info(
            dq_torch_file.name, base_model_config, False, decp_id
        )

        map_orig_params_to_new = map_params(
            base_model_config, dq_torch_file.name
        )
        write_json_file(map_orig_params_to_new, map_orig_params_to_new_file.name)

        # Decode
        diff_dec_approx_params = {"parameters": {}, "put_node_depth": {}}

        diff_rec_approx_data, bs_size, dec_model_info, res = nnc_core.dec_and_rec(
            nnr_element_file.name,
            True,
            tml=None,
            epoch=1,
            client=0,
            parameter_index=base_model.model_info["parameter_index"],
            parameter_dimensions=base_model.model_info["parameter_dimensions"],
            dec_approx_param_base=diff_dec_approx_params,
            update_base_param=True,
        )

        # Restore torch model
        restored_params = icnn_tools.add(
            base_model_params, diff_rec_approx_data["parameters"]
        )

        base_model.restore_and_save(restored_params, reco_torch_file.name)

        # Reconstruction to complete representation of multiplier
        restored_params = torch.load(reco_torch_file.name)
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

        torch.save(restored_params, reco_torch_file.name)

        # Torch to Onnx
        torch_to_onnx(
            reco_torch_file.name, onnx_file.name, base_model_config
        )

        # onnx to SADL float
        command = (
            f"python ../common/conversion/onnx2sadl_modified.py --input_onnx {onnx_file.name} --output {sadl_f_file.name} "
            f"--out_quant {quantiser_file.name} --base_quantizers {base_quantizers_file.name} "
            f"--orig_params_to_new {map_orig_params_to_new_file.name}"
        )
        if os.system(command):
            sys.exit(-1)

        # convert float SADL to int16
        command_int = f"tail -n 1 {quantiser_file.name} | ./naive_quantization {sadl_f_file.name} {args.reco_model}"
        if os.system(command_int):
            sys.exit(-1)


if __name__ == "__main__":
    args = parse_arguments()
    decode_weight_udpate_and_2sadl()
    sys.exit(0)
