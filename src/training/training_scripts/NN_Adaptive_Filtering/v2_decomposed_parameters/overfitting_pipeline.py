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

import sys
from tempfile import NamedTemporaryFile

import click
import numpy as np
from torch.utils.data.dataloader import DataLoader
from tqdm import tqdm

from v2_decomposed_parameters.trainer import Trainer
from common.util.dataset_bin import NnFilterBinDataset
from common.util.dataset_yuv import NnFilterYuvDataset
from common.util.file_system import read_json_file
from util.multiplier_decomposition import determine_optimal_decp_id, adjust_learning_rate_for_decp
from wu_encoding import compress_one_model_and_2sadl


@click.command()
@click.option(
    "--deco_dir_train",
    default=None,
    type=click.Path(),
    help="Directory that contains decoded training data",
)
@click.option(
    "--orig_dir_train",
    default=None,
    type=click.Path(),
    help="Directory that contains original training data",
)
@click.option(
    "--prop_file_train",
    default=None,
    type=click.Path(),
    help="Properties file for the training data",
)
@click.option(
    "--seq_qp_train", default=list(), multiple=True, help="List of training QPs"
)
@click.option(
    "--slice_type",
    default="B",
    type=click.Choice(["I", "B", "*"]),
    help="Slice type",
)
@click.option("--min_slice_qp", default=0, type=int, help="Minimum slice QP (included)")
@click.option(
    "--max_slice_qp", default=63, type=int, help="Maximum slice QP (included)"
)
@click.option(
    "--block_size",
    default=128,
    type=int,
    help="Size of the luma block",
)
@click.option(
    "--border_size",
    default=8,
    type=int,
    help="Size of the border to be added to the input patch (one side for chroma)",
)
@click.option(
    "--random_patches",
    default=False,
    is_flag=True,
    help="Patches are selected randomly",
)
@click.option(
    "--num_patches",
    default=10,
    type=int,
    help="Number of patches to extract from each frame",
)
@click.option("--bit_depth", default=10, type=int, help="Sequence bit depth")
@click.option("--seq_name", default=None, type=str, help="Sequence name/tag")
@click.option(
    "--num_workers", default=16, type=int, help="Number of threads used to load data"
)
@click.option("--start_epoch", default=0, type=int, help="Starting epoch")
@click.option("--max_epochs", default=100, type=int, help="Max number of epochs")
@click.option("--lr", default=0.001, type=float, help="Learning rate")
@click.option(
    "--lr_patience",
    default=30,
    type=int,
    help="Number of epochs to drop the learning rate when the loss stops improving",
)
@click.option(
    "--lr_gamma",
    default=0.1,
    type=float,
    help="Learning rate drop factor for the scheduler",
)
@click.option(
    "--weight_decay",
    default=0.0,
    type=float,
    help="Weight decay for regularisation",
)
@click.option("--batch_size", default=64, type=int, help="Batch size")
@click.option("--arch", default=None, type=str, help="Model architecture")
@click.option(
    "--base_nn_params",
    default=None,
    type=click.Path(),
    help="Abs path to NN parameters of base model",
)
@click.option(
    "--base_quantizers",
    default=None,
    type=click.Path(),
    help="Abs path to base model quantizers",
)
@click.option(
    "--map_orig_params_to_new",
    default=None,
    type=click.Path(),
    help="Abs path to file that maps original parameters to new parameters",
)
@click.option(
    "--nn_params", default=None, type=click.Path(), help="Abs path to NN parameters"
)
@click.option(
    "--optimiser_params",
    default=None,
    type=click.Path(),
    help="Abs path to optimiser parameters",
)
@click.option(
    "--lr_scheduler_params",
    default=None,
    type=click.Path(),
    help="Abs path to learning rate scheduler parameters",
)
@click.option(
    "--loss_op", default="mse", type=click.Choice(["mse", "mae"]), help="Loss operation"
)
@click.option(
    "--stop_patience",
    default=50,
    type=int,
    help="Number of epochs to stop training when the metrics stops improving",
)
@click.option(
    "--freq_save_ckpt",
    default=30,
    type=int,
    help="Number of epochs to save model checkpoint",
)
@click.option(
    "--output_dir",
    default="/tmp/output_dir",
    type=click.Path(),
    help="Output directory",
)
@click.option(
    "--min_poc",
    default=0,
    type=int,
    help="minimum poc idx",
)
@click.option(
    "--max_poc",
    default=1000,
    type=int,
    help="max poc idx",
)
@click.option(
    "--part_idx",
    default=0,
    type=int,
    help="Random Access segment idx",
)
@click.option(
    "--select_layer",
    is_flag=True,
    help="if select layer during the training",
)
@click.option(
    "--num_param",
    default=1000,
    type=int,
    help="number of parameters to be selected during the training",
)
@click.option(
    "--nnr_models_dir", type=click.Path(), default=None, help="Path to nnr models"
)
@click.option(
    "--onnx_models_dir", type=click.Path(), default=None, help="Path to onnx models"
)
@click.option(
    "--sadl_float_dir",
    type=click.Path(),
    default=None,
    help="Path to SADL float models",
)
@click.option(
    "--sadl_int_dir",
    type=click.Path(),
    default=None,
    help="Path to SADL integer models",
)
@click.option(
    "--quantizers_dir", type=click.Path(), default=None, help="Path to quantizers"
)
@click.option(
    "--decp_id",
    type=str,
    default="00",
    help="Index of size combination of dimension-wise decomposition",
)
@click.option(
    "--candidate_training_epochs",
    default=5,
    type=int,
    help="Number of epoch used for determination process of size combination",
)
@click.option(
    "--psnr_bit_ratio",
    default=10,
    type=float,
    help="Performance ratio between psnr and bit cost",
)
def run_pipeline(
    deco_dir_train,
    orig_dir_train,
    prop_file_train,
    seq_qp_train,
    slice_type,
    min_slice_qp,
    max_slice_qp,
    block_size,
    border_size,
    random_patches,
    num_patches,
    bit_depth,
    seq_name,
    num_workers,
    start_epoch,
    max_epochs,
    lr,
    lr_patience,
    lr_gamma,
    weight_decay,
    batch_size,
    arch,
    base_nn_params,
    base_quantizers,
    map_orig_params_to_new,
    nn_params,
    optimiser_params,
    lr_scheduler_params,
    loss_op,
    stop_patience,
    freq_save_ckpt,
    output_dir,
    min_poc,
    max_poc,
    part_idx,
    select_layer,
    num_param,
    nnr_models_dir,
    onnx_models_dir,
    sadl_float_dir,
    sadl_int_dir,
    quantizers_dir,
    decp_id,
    candidate_training_epochs,
    psnr_bit_ratio,
):
    assert block_size % 2 == 0, "The block size must be multiple of 2"
    assert border_size % 2 == 0, "The border size must be multiple of 2"

    if arch not in ["lop2", "lop3", "vlop", "lop4"]:
        print(f"{arch} architecture not supported")
        sys.exit(-1)

    model_config = read_json_file("models/models.json")[arch]
    decp_config = read_json_file("models/mul_decp.json")

    train_data_yuv = NnFilterYuvDataset(
        deco_dir_train,
        orig_dir_train,
        prop_file_train,
        seq_name,
        seq_qp_train,
        bit_depth,
        block_size,
        border_size,
        slice_type,
        min_slice_qp,
        max_slice_qp,
        random_patches,
        num_patches,
        min_poc,
        max_poc,
    )

    input_keys = [
        "rec_before_dbf_Y",
        "rec_before_dbf_U",
        "rec_before_dbf_V",
        "pred_Y",
        "pred_U",
        "pred_V",
        "bs_Y",
        "bs_U",
        "bs_V",
        "ipb_Y",
    ]
    label_keys = ["orig_Y", "orig_U", "orig_V", "mask_Y", "mask_U", "mask_V"]
    num_patches = len(train_data_yuv)
    # Store pre-processed data as Temporary file to save training time
    with NamedTemporaryFile(
        dir="", suffix=".bin", prefix=f"{seq_name}_{seq_qp_train[0]}_part{part_idx}_"
    ) as tmp_data:
        print("[INFO] Dump {} patches in {}".format(num_patches, tmp_data.name))

        for idx in tqdm(range(num_patches), disable=True):
            input_data, label_data, base_qp, slice_qp = train_data_yuv[idx]
            for k in input_keys:
                data = input_data[k].cpu().detach().numpy()
                data.tofile(tmp_data)
            for k in label_keys:
                data = label_data[k].cpu().detach().numpy()
                data.tofile(tmp_data)
            np.array([base_qp, slice_qp], dtype=np.float32).tofile(tmp_data)

        train_data = NnFilterBinDataset(
            tmp_data.name,
            block_size,
            border_size,
            input_keys,
            label_keys,
            num_patches,
            np.float32,
        )

        train_loader = DataLoader(
            train_data,
            batch_size=batch_size,
            shuffle=True,
            drop_last=True,
            num_workers=num_workers,
            pin_memory=True,
        )

        print("Size of training data: ", num_patches)

        if decp_id not in decp_config["available_decp"]:
            print("[MUL_DECP] No decomposition specified OR decp_id invalid, invoke determination process...")
            decp_id = determine_optimal_decp_id(
                decp_config,
                arch,
                model_config,
                lr,
                lr_patience,
                lr_gamma,
                weight_decay,
                block_size,
                border_size,
                base_nn_params,
                nn_params,
                optimiser_params,
                lr_scheduler_params,
                loss_op,
                stop_patience,
                max_epochs,
                candidate_training_epochs,
                output_dir,
                select_layer,
                start_epoch,
                train_loader,
                num_param,
                nnr_models_dir,
                onnx_models_dir,
                sadl_float_dir,
                sadl_int_dir,
                quantizers_dir,
                base_quantizers,
                map_orig_params_to_new,
                psnr_bit_ratio,
            )
            print(f"[MUL_DECP] After determination, use decp_id {{{decp_id}}}")
        else:
            print(f"[MUL_DECP] Pre-configured id {{{decp_id}}} existed and valid")

        lr = adjust_learning_rate_for_decp(lr, decp_id)

        trainer = Trainer(
            model_config,
            lr,
            lr_patience,
            lr_gamma,
            weight_decay,
            block_size,
            border_size,
            base_nn_params,
            nn_params,
            optimiser_params,
            lr_scheduler_params,
            loss_op,
            stop_patience,
            freq_save_ckpt,
            output_dir,
            select_layer,
            decp_id,
        )

        trainer.train_loop(start_epoch, max_epochs, train_loader, num_param)

        # NNR Compression
        compress_one_model_and_2sadl(
            output_dir,
            base_nn_params,
            model_config,
            base_quantizers,
            map_orig_params_to_new,
            nnr_models_dir,
            onnx_models_dir,
            sadl_float_dir,
            sadl_int_dir,
            quantizers_dir,
            train_loader,
            block_size,
            border_size,
            decp_id,
            True,
        )


def main(*args, **kwargs):
    print("call: {}".format(" ".join(sys.argv)))
    run_pipeline()


if __name__ == "__main__":
    main()
