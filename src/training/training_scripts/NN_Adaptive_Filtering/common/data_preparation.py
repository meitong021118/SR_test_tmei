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

from common.util.file_system import (
    check_directory,
    check_file,
    list_dirs,
    read_json_file,
    write_json_file,
)
from common.util.regex import get_frame_info_from_decoder_log_line


def parse_arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--arch", type=str, required=True, help="Architecture of SADL model (lowercase)"
    )
    return parser.parse_args()


def extract_coding_info(root_dir: Path) -> None:
    """
    Extracts coding info from the configuration file and the encoding log
    :param root_dir: Directory that contains the coding simulation results
    """
    seq_dirs = list_dirs(root_dir)
    for seq_dir in seq_dirs:
        qp_dirs = list_dirs(seq_dir)
        for qp_dir in qp_dirs:
            coding_info = {
                "base_qp": int(qp_dir.name),
                "POC": {},
            }

            log_file = check_file(qp_dir / "log_dec.txt")
            with open(log_file, "r") as stream:
                for line in stream:
                    if line.startswith("POC"):
                        (
                            poc,
                            temporal_layer,
                            slice_type,
                            slice_qp,
                        ) = get_frame_info_from_decoder_log_line(line)

                        coding_info["POC"][poc] = {
                            "temporal_layer": temporal_layer,
                            "slice_type": slice_type,
                            "slice_qp": slice_qp,
                        }

            write_json_file(coding_info, qp_dir / "coding_info.json")


def decode_nnvc_bitstream(
    dataset_dir: Path, decoder_bin: Path, nnlf_path : Path, intra_filter_dir: Path
) -> None:
    """
    Decodes video bitstreams using NNVC
    :param dataset_dir: Directory that contains the bitstream (e.g. root_dir -> seq_dir -> qp -> bitstream.266)
    :param decoder_bin: Video decoder binary
    :param nnlf_path: Default LOP2 filter
    :param intra_filter_dir: Directory that contains intra filters
    """
    seq_dirs = list_dirs(dataset_dir)

    for seq_dir in seq_dirs:
        qp_dirs = list_dirs(seq_dir)
        for qp_dir in qp_dirs:
            print(seq_dir.name, qp_dir.name)
            bitstream = qp_dir / f"{seq_dir.name}_{qp_dir.name}.266"
            check_file(bitstream)
            log_file = qp_dir / "log_dec.txt"
            command = f"{decoder_bin} -b {bitstream} --DumpBasename={qp_dir / seq_dir.name} --NnlfModelName={nnlf_path} --PrefixAbsolutePathsToGraphsOutput={intra_filter_dir} > {log_file}"
            os.system(command)


def run_data_preparation(arch: str) -> None:
    config = read_json_file(Path("../common/resources/config.json"))

    if arch not in config["architecture"]:
        print(f"{arch} not supported")
        sys.exit(-1)

    dataset_deco_path = check_directory(config["dataset"]["deco_path"])
    decoder_bin = check_file(config["decoder_bin"])
    nnlf_path = check_file(config["sadl2torch"]["base_model_sadl_i"])
    nn_intra_dir = check_directory(config["intra_filters"])

    decode_nnvc_bitstream(
        dataset_deco_path,
        decoder_bin,
        nnlf_path,
        nn_intra_dir,
    )

    # Extract POC, frame QP and temporal layer
    extract_coding_info(dataset_deco_path)


if __name__ == "__main__":
    args = parse_arguments()
    run_data_preparation(args.arch)
