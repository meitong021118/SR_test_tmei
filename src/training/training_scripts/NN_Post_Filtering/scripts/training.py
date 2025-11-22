# The copyright in this software is being made available under the BSD
# License, included below. This software may be subject to other third party
# and contributor rights, including patent rights, and no such rights are
# granted under this license.
#
# Copyright (c) 2010-2022, ITU/ISO/IEC
# All rights reserved.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#  * Redistributions of source code must retain the above copyright notice,
#    this list of conditions and the following disclaimer.
#  * Redistributions in binary form must reproduce the above copyright notice,
#    this list of conditions and the following disclaimer in the documentation
#    and/or other materials provided with the distribution.
#  * Neither the name of the ITU/ISO/IEC nor the names of its contributors may
#    be used to endorse or promote products derived from this software without
#    specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
# BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
# CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
# SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
# INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
# CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
# ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
# THE POSSIBILITY OF SUCH DAMAGE.
#

import random
import sys

import click
import tensorflow as tf

from models.joint_models import JointModels
from models.single_model import SingleModel
from util.dataset import Dataset


@click.command()
@click.option(
    "--stage",
    default="over-fitting",
    type=click.Choice(["fine-tuning", "over-fitting"]),
    help="Process stage",
)
@click.option(
    "--train_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains training images",
)
@click.option(
    "--train_prop_file",
    default=None,
    type=click.Path(),
    help="JSON file with sequence properties for training datasets",
)
@click.option(
    "--train_seq_qp",
    default=[],
    multiple=True,
    help="List of sequence QPs for training",
)
@click.option(
    "--valid_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains decoded validation images",
)
@click.option(
    "--valid_prop_file",
    default=None,
    type=click.Path(),
    help="JSON file with sequence properties for validation datasets",
)
@click.option(
    "--valid_seq_qp",
    default=[],
    multiple=True,
    help="List of sequence QPs for validation",
)
@click.option("--bit_depth", default=10, type=int, help="Sequence bit depth")
@click.option(
    "--block_size", default=64, type=int, help="Block/patch size of the label"
)
@click.option(
    "--pad_size", default=8, type=int, help="Padding size (sum of left and right)"
)
@click.option(
    "--use_frame_type",
    default=False,
    is_flag=True,
    help="Frames to be selected based on the frame type",
)
@click.option(
    "--frame_type", default="B", type=click.Choice(["I", "P", "B"]), help="Frame type"
)
@click.option(
    "--use_frame_qp",
    default=False,
    is_flag=True,
    help="Frames to be selected based on the frame QP",
)
@click.option(
    "--min_frame_qp", default=0, type=int, help="Minimum frame QP (inclueded)"
)
@click.option("--max_frame_qp", default=0, type=int, help="Maximum frame QP (included)")
@click.option(
    "--use_random_patches",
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
@click.option("--seq_name", default=None, type=str, help="Sequence name/tag")
@click.option(
    "--joint_training", default=False, is_flag=True, help="Use joint training"
)
@click.option("--epochs", default=50, type=int, help="Max number of epochs")
@click.option("--lr", default=1e-3, type=float, help="Learning rate")
@click.option("--batch_size", default=64, type=int, help="Batch size")
@click.option(
    "--base_model_dir",
    default=[],
    multiple=True,
    type=click.Path(),
    help="Directory that contains the base model",
)
@click.option(
    "--output_dir",
    default="/tmp/output_dir",
    type=click.Path(),
    help="Output directory",
)
@click.option(
    "--cache_dataset",
    default=False,
    type=bool,
    is_flag=True,
    help="Cache the dataset in RAM",
)
def run_model(
    stage,
    train_dir,
    train_prop_file,
    train_seq_qp,
    valid_dir,
    valid_prop_file,
    valid_seq_qp,
    bit_depth,
    block_size,
    pad_size,
    use_frame_type,
    frame_type,
    use_frame_qp,
    min_frame_qp,
    max_frame_qp,
    use_random_patches,
    num_patches,
    seq_name,
    joint_training,
    epochs,
    lr,
    batch_size,
    base_model_dir,
    output_dir,
    cache_dataset,
):
    gpus = tf.config.list_physical_devices("GPU")
    for gpu in gpus:
        tf.config.experimental.set_memory_growth(gpu, True)

    if stage == "over-fitting":
        assert (
            not joint_training
        ), "The joint training is only to be used in the fine-tuning stage"
        assert len(base_model_dir) == 1, "Only one model is over-fitted at the time"

    if joint_training:
        model = JointModels(
            base_model_dir, epochs, lr, batch_size, block_size, pad_size, output_dir
        )
    else:
        model = SingleModel(
            stage,
            base_model_dir,
            epochs,
            lr,
            batch_size,
            block_size,
            pad_size,
            output_dir,
        )

    train_data = Dataset(
        train_dir,
        train_prop_file,
        train_seq_qp,
        bit_depth,
        block_size,
        pad_size,
        use_frame_type,
        frame_type,
        use_frame_qp,
        min_frame_qp,
        max_frame_qp,
        use_random_patches,
        num_patches,
        False,
        cache_dataset,
    )
    train_data = train_data.create(seq_name, batch_size)

    if stage == "fine-tuning":
        valid_data = Dataset(
            valid_dir,
            valid_prop_file,
            valid_seq_qp,
            bit_depth,
            block_size,
            pad_size,
            use_frame_type,
            frame_type,
            False,
            0,
            0,
            use_random_patches,
            num_patches,
            True,
            cache_dataset,
        )
        valid_data = valid_data.create(None, batch_size)
    else:
        valid_data = None

    model.train_loop(train_data, valid_data)


def main(*args, **kwargs):
    print("call: {}".format(" ".join(sys.argv)))
    run_model(*args, **kwargs)


if __name__ == "__main__":
    """
    Make sure to set the environment variable `CUDA_VISIBLE_DEVICES=<gpu_idx>` before launching the python process
    """
    random.seed(1234)
    tf.random.set_seed(1234)
    main()
