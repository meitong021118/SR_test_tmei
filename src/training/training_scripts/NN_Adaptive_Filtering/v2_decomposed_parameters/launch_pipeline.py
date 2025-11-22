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

from common.util.file_system import create_directory, read_json_file
from util.multiplier_decomposition import get_decp_psnr_bit_ratio


def parse_arguments():
    parser = argparse.ArgumentParser(
        description="Launching whole pipeline of overfittings, including training, nnr compression and conversion to SADL"
    )
    parser.add_argument("--arch", type=str, required=True, help="Model architecture")
    parser.add_argument(
        "-vs",
        "--video_sequences",
        nargs="+",
        type=str,
        required=True,
        help="Sequence name/tag",
    )
    parser.add_argument("--qps", nargs="+", type=str, required=True, help="Sequence QP")
    return parser.parse_args()


def launch_pipeline():
    data_cfg = read_json_file(data_cfg_file)
    for seq_name in args.video_sequences:
        num_frames = data_cfg[seq_name]["frames"]
        intra_period = 64 if data_cfg[seq_name]["fps"] > 32 else 32
        num_part = int((num_frames - 1) // intra_period) + 1

        for qp in args.qps:
            num_param = min(
                num_layer_config[seq_name][qp], config["training"]["num_layers"]
            )
            # if num_param == maximum number of param to overfit, so no need to select layers
            select_layers = num_param < config["training"]["num_layers"]

            for part in range(num_part):
                min_poc = part * intra_period
                max_poc = min(min_poc + intra_period + 1, num_frames)

                print(
                    f"\x1b[6;30;42m Overfitting for video: {seq_name}, qp: {qp}, part: {part} \x1b[0m"
                )

                curr_overfitting_dir = overfittings_dir / f"{seq_name}_{qp}_part{part}"

                command = (
                    f"python {script_to_execute} --max_epochs={epochs} "
                    f"--deco_dir_train={dataset_deco_path} --orig_dir_train={dataset_orig_path} --prop_file_train={data_cfg_file} "
                    f"--seq_qp_train={qp} --seq_name={seq_name} --slice_type=* --base_nn_params={base_model_path} "
                    f"--output_dir={curr_overfitting_dir} --arch={args.arch} "
                    f"--stop_patience {stop_patience} --freq_save_ckpt {freq_save_ckpt} --lr_patience {lr_patience} --lr={lr} "
                    f"--min_poc {min_poc} --max_poc {max_poc} --part_idx {part} --num_param {num_param} "
                    f"--nnr_models_dir {nnr_models_dir} --onnx_models_dir {onnx_models_dir} --sadl_float_dir {sadl_float_dir} --sadl_int_dir {sadl_int_dir} --quantizers_dir {quantizers_dir} "
                    f"--base_quantizers {base_quantizers} --map_orig_params_to_new {map_orig_params_to_new} "
                )

                if select_layers:
                    command = command + "--select_layer "

                if start_epoch:
                    nn_params = (
                        curr_overfitting_dir
                        / f"models/checkpoints/model_{start_epoch:03d}.pt"
                    )
                    optimiser_params = (
                        curr_overfitting_dir
                        / f"models/checkpoints/model_{start_epoch:03d}_optimiser.pt"
                    )
                    lr_scheduler_params = (
                        curr_overfitting_dir
                        / f"models/checkpoints/model_{start_epoch:03d}_lr_scheduler.pt"
                    )
                    command = (
                        command
                        + f"--start_epoch {start_epoch} --nn_params {nn_params} --optimiser_params {optimiser_params} --lr_scheduler_params {lr_scheduler_params}"
                    )

                # if decp_id preconfigured, use corresponding as input
                decp_id = config_decp[args.arch][seq_name]["QP" + str(qp)]["part" + str(part)] if (config_decp is not None) else "-1"
                command = (
                    command
                    + f"--decp_id {decp_id} "
                )
                if decp_id == "-1":
                    psnr_bit_ratio = get_decp_psnr_bit_ratio(seq_name)
                    command = (
                        command
                        + f"--candidate_training_epochs {candidate_training_epochs} --psnr_bit_ratio {psnr_bit_ratio} "
                    )

                os.system(command)


if __name__ == "__main__":
    args = parse_arguments()

    config = read_json_file("../common/resources/config.json")

    # path to configuration of multiplier decomposition
    config_decp = read_json_file("resources/config_decp.json") if Path("resources/config_decp.json").exists() else None

    if args.arch not in config["architecture"]:
        print(f"{args.arch} architecture not supported")
        sys.exit(-1)

    config = config[args.arch]

    dataset_orig_path = config["dataset"]["orig_path"]
    dataset_deco_path = config["dataset"]["deco_path"]
    data_cfg_file = Path("../common/resources/datasets/jvet.json")
    output_dir = Path(config["training"]["output_path"])

    # path to overfitted models
    overfittings_dir = output_dir / "overfittings"

    # path to nnr models
    nnr_models_dir = output_dir / "nnr_models"

    # path to SADL models
    sadl_float_dir = output_dir / "sadl_float_models"
    sadl_int_dir = output_dir / "sadl_int_models"
    quantizers_dir = output_dir / "quantizers"
    onnx_models_dir = output_dir / "onnx_models"

    create_directory(overfittings_dir)
    create_directory(nnr_models_dir)
    create_directory(nnr_models_dir / "nnr")
    create_directory(sadl_float_dir)
    create_directory(sadl_int_dir)
    create_directory(quantizers_dir)
    create_directory(onnx_models_dir)

    base_model_path = config["sadl2torch"]["base_model_torch"]
    base_quantizers = config["sadl2torch"]["base_model_quantizers"]
    map_orig_params_to_new = config["sadl2torch"]["base_model_params_to_new"]

    num_layer_config = read_json_file("../common/resources/num_layers.json")

    script_to_execute = "overfitting_pipeline.py"
    epochs = 100
    lr = 1e-3
    stop_patience = 50
    freq_save_ckpt = 30
    lr_patience = 100
    weight_decay = 0
    start_epoch = 0

    # settings related to determination process of decp_id
    candidate_training_epochs = 5
    psnr_bit_ratio = 10

    launch_pipeline()
