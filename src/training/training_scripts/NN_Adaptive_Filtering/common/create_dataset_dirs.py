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
import sys
from pathlib import Path

from common.util.file_system import create_directory, read_json_file


def parse_arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--arch", type=str, required=True, help="Architecture of SADL model (lowercase)"
    )
    return parser.parse_args()


def create_directories(arch: str) -> None:
    config = read_json_file(Path("../common/resources/config.json"))

    if arch not in config["architecture"]:
        print(f"{arch} not supported")
        sys.exit(-1)

    dataset_config = config[arch]["dataset"]
    dataset_orig_path = create_directory(dataset_config["orig_path"])
    dataset_deco_path = create_directory(dataset_config["deco_path"])

    seq_labels = read_json_file(Path("../common/resources/datasets/jvet_labels.json"))
    qps = [str(qp) for qp in dataset_config["qps"]]

    for seq, label in seq_labels.items():
        create_directory(dataset_orig_path / label)

        deco_seq_path = create_directory(dataset_deco_path / label)
        for qp in qps:
            create_directory(deco_seq_path / qp)


if __name__ == "__main__":
    args = parse_arguments()
    create_directories(args.arch)
