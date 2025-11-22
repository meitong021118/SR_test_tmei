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

from pathlib import Path

import click

from util.file_system import check_directory
from util.preprocessing import convert_yuv_to_png


@click.command()
@click.option(
    "--orig_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains original data",
)
@click.option(
    "--deco_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains decoded data",
)
@click.option("--output_dir", default=None, type=click.Path(), help="Output directory")
@click.option(
    "--dataset",
    default="DIV2K",
    type=click.Choice(["BVI-DVC", "DIV2K", "JVET"], case_sensitive=True),
    help="Dataset name",
)
def prepare_to_train(orig_dir, deco_dir, output_dir, dataset):
    check_directory(orig_dir)
    orig_dir = Path(orig_dir)

    check_directory(deco_dir)
    deco_dir = Path(deco_dir)

    output_dir = Path(output_dir)
    if dataset in ["BVI-DVC", "DIV2K"]:
        output_dir = output_dir / "train_data"
    elif "JVET" in dataset:
        output_dir = output_dir / "valid_data"

    output_dir.mkdir(parents=True, exist_ok=True)

    convert_yuv_to_png(orig_dir, output_dir / "orig", dataset)
    convert_yuv_to_png(deco_dir, output_dir / "deco", dataset)


if __name__ == "__main__":
    prepare_to_train()
