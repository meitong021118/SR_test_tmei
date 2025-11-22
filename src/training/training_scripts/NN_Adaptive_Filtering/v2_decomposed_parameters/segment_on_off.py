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
from pathlib import Path

import numpy as np
import pandas as pd

from common.util.file_system import (
    check_directory,
    check_file,
    create_directory,
    list_dirs,
    list_selected_dirs,
    read_json_file,
)
from common.util.regex import get_data_from_encoder_log, ra_segment_rgx


def get_encoding_data(root_dir: Path) -> pd.DataFrame:
    seq_dirs = list()
    sim_dirs = list_selected_dirs(root_dir, "vtm_ra")
    for sim_dir in sim_dirs:
        seq_dirs.extend(list_dirs(sim_dir))

    sims_data = list()
    for seq_dir in seq_dirs:
        seq_name = seq_dir.name
        if (args.video_sequences is not None) and (seq_name not in args.video_sequences):
            continue

        fps = config[seq_name]["fps"]
        for qp in args.qps:
            enc_logs = list(seq_dir.glob(f"**/log_enc_{qp}*.txt"))
            enc_logs = sorted(
                enc_logs,
                key=lambda s: int(ra_segment_rgx.search(s.stem).groups()[0]),
            )
            for enc_log in enc_logs:
                part = int(ra_segment_rgx.search(enc_log.stem).group(1))
                bitstream = seq_dir / f"{seq_dir.name}_{qp}_p{part}.266"

                check_file(bitstream)
                total_bits = 0

                sum_psnr_y = 0
                sum_psnr_u = 0
                sum_psnr_v = 0

                sum_mssim_y = 0
                sum_mssim_u = 0
                sum_mssim_v = 0

                num_frames = 0

                with open(enc_log, "r") as stream:
                    poc_line = 0
                    for line in stream:
                        if line.startswith("POC"):
                            poc_line += 1
                            if poc_line == 1 and part > 0:
                                continue
                            (
                                slice_type,
                                slice_qp,
                                bits,
                                psnr_y,
                                psnr_u,
                                psnr_v,
                                mssim_y,
                                mssim_u,
                                mssim_v,
                            ) = get_data_from_encoder_log(line)

                            sum_psnr_y += psnr_y
                            sum_psnr_u += psnr_u
                            sum_psnr_v += psnr_v

                            sum_mssim_y += mssim_y
                            sum_mssim_u += mssim_u
                            sum_mssim_v += mssim_v

                            total_bits += bits

                            num_frames += 1

                if ("A1_" in seq_name) or ("A2_" in seq_name) or ("B_" in seq_name):
                    ratio = 20
                elif ("C_" in seq_name):
                    ratio = 12
                else:
                    ratio = 8

                sims_data.append(
                    [
                        seq_name,
                        qp,
                        part,
                        ratio,
                        len(enc_logs),
                        num_frames,
                        fps,
                        total_bits,
                        sum_psnr_y,
                        sum_psnr_u,
                        sum_psnr_v,
                        sum_mssim_y,
                        sum_mssim_u,
                        sum_mssim_v,
                        bitstream,
                    ]
                )
    df = pd.DataFrame(
        sims_data,
        columns=[
            "sequence",
            "qp",
            "part",
            "ratio",
            "num_parts",
            "num_frames",
            "fps",
            "bits",
            "sum_psnr_y",
            "sum_psnr_u",
            "sum_psnr_v",
            "sum_mssim_y",
            "sum_mssim_u",
            "sum_mssim_v",
            "bitstream",
        ],
    )

    df = df.set_index(["sequence", "qp", "part"])
    return df


def create_parcat_script(df: pd.DataFrame) -> None:
    with open(output_dir / "run.sh", "w") as main_stream:
        main_stream.write("#!/bin/bash\n\n")
        main_stream.write(f"PARCAT={parcat_bin}\n\n")
        tmp = df[["num_parts", "bitstream"]]
        cmd = list()
        for it, (index, row) in enumerate(tmp.iterrows()):
            curr_seq, curr_qp, curr_part = index

            curr_part = int(curr_part)
            bitstream = row["bitstream"]
            num_parts = row["num_parts"]

            if curr_part == 0:
                cmd = ["$PARCAT"]

            # Adding best RA segment bitstream
            cmd.append(bitstream)

            if curr_part + 1 == num_parts:
                # Adding merge output bitstream to main script
                output_bitstream = output_dir / f"{curr_seq}_{curr_qp}.266"
                cmd.append(output_bitstream)
                main_stream.write(" ".join(str(s) for s in cmd))
                main_stream.write("\n\n")

                # Script to decode single merged bitstream
                seq_script = output_dir / f"{curr_seq}_{curr_qp}.sh"
                with open(seq_script, "w") as sequence_stream:
                    log_file = output_dir / f"{curr_seq}_{curr_qp}_log_dec.txt"
                    sequence_stream.write("#!/bin/bash\n\n")
                    sequence_stream.write(f"DECODER={decoder_bin}\n\n")

                    output_stem = output_dir / f"{curr_seq}_{curr_qp}"
                    sequence_stream.write(
                        f"$DECODER -b {output_bitstream} -o /dev/null --PrefixAbsolutePathsToGraphsOutput={intra_models_dir} --NnlfModelName={model_path} --NnfuOutputFileStem={output_stem} --NnlfArch={arch} > {log_file}"
                    )

                # Adding cluster params and calling script to decode single merged bitstream
                main_stream.write(
                    f"qsub -q batch.q -terse -cwd -S /bin/bash -V -o {log_file} -j y -N {curr_seq}_{curr_qp} -l vf=8000M {seq_script}\n\n"
                )


def segment_on_off() -> None:
    # Overfitted segments are determined to be merged or not, based on ratio between PSNR and bitrate cost improvement, e.g.:
    # ((overfitted_avgPSNR - base_avgPSNR) / (base_avgPSNR)) * ratio - ((overfitted_bitrate - base_bitrate) / (base_bitrate))
    # Example codes are provided

    pass1_df = get_encoding_data(pass1_dir)
    pass2_df = get_encoding_data(pass2_dir)

    df = pass1_df.join(pass2_df, lsuffix="_pass1", rsuffix="_pass2")

    # Ratio of psnr increase
    yuv_weight = 10
    df["psnr_pass1"] = (
        (df["sum_psnr_y_pass1"] * yuv_weight + df["sum_psnr_u_pass1"] + df["sum_psnr_v_pass1"])
        / (yuv_weight + 2)
        / df["num_frames_pass1"]
    )
    df["psnr_pass2"] = (
        (df["sum_psnr_y_pass2"] * yuv_weight + df["sum_psnr_u_pass2"] + df["sum_psnr_v_pass2"])
        / (yuv_weight + 2)
        / df["num_frames_pass2"]
    )
    df["psnr_delta"] = (df["psnr_pass2"] - df["psnr_pass1"]) / df["psnr_pass1"]

    # Ratio of bitrate increase
    df["bitrate_pass1"] = (
        df["bits_pass1"].astype("float") / (df["num_frames_pass1"].astype("float") / df["fps_pass1"].astype("float")) / 1000
    )
    df["bitrate_pass2"] = (
        df["bits_pass2"].astype("float") / (df["num_frames_pass2"].astype("float") / df["fps_pass2"].astype("float")) / 1000
    )
    df["bitrate_delta"] = (df["bitrate_pass2"] - df["bitrate_pass1"]) / df["bitrate_pass1"]

    # Merging overfitted stream with 1) psnr gain without bitrate increase; 2) when psnr and bitrate increase, psnr gains more
    df["pass1"] = ~(
        ((df["psnr_delta"] > 0) & (df["bitrate_delta"] < 0))
        | (((df["psnr_delta"] > 0) & (df["bitrate_delta"] > 0)) & (df["psnr_delta"] * df["ratio_pass2"] - df["bitrate_delta"] > 0))
    )

    best = df.filter(["sequence", "qp", "part"], axis=1)
    metrics = [
        "bits",
        "sum_psnr_y",
        "sum_psnr_u",
        "sum_psnr_v",
        "sum_mssim_y",
        "sum_mssim_u",
        "sum_mssim_v",
        "bitstream",
        "num_parts",
    ]
    for metric in metrics:
        best[metric] = np.where(
            df["pass1"], df[f"{metric}_pass1"], df[f"{metric}_pass2"]
        )

    create_parcat_script(best)

    best["fps"] = df["fps_pass1"]
    best["num_frames"] = df["num_frames_pass1"]
    best = best.drop(columns=["num_parts", "bitstream"])

    best = best.groupby(["sequence", "qp", "fps"]).sum()
    best = best.reset_index()

    metrics = metrics[:-2]
    for metric in metrics:
        if "bits" in metric:
            best["bitrate"] = best.get("bits").astype("float") * (
                best.get("fps").astype("float")
                / 1000
                / best.get("num_frames").astype("float")
            )
        else:
            tokens = metric.split("_")
            best[f"avg_{tokens[1]}_{tokens[2]}"] = best.get(metric) / best.get(
                "num_frames"
            ).astype("float")

    best["seq_qp"] = best["sequence"] + "_" + best["qp"]
    best = best.set_index("seq_qp").sort_values(
        by=["sequence", "qp"], key=lambda x: x.map(custom_order)
    )
    best = best.drop(columns=metrics).drop(
        columns=["sequence", "qp", "fps", "num_frames"]
    )
    best.to_excel(output_dir / "metrics.xlsx")


def parse_arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "-vs",
        "--video_sequences",
        nargs="+",
        type=str,
        help="Sequence name/tag",
    )
    parser.add_argument("--qps", nargs="+", type=str, required=True, help="NNVC QP")
    parser.add_argument("--pass1", type=str, required=True, help="First pass directory")
    parser.add_argument(
        "--pass2", type=str, required=True, help="Second pass directory"
    )
    parser.add_argument(
        "--parcat_bin", type=str, required=True, help="Path to parcat binary"
    )
    parser.add_argument(
        "--decoder_bin", type=str, required=True, help="Path to decoder binary"
    )
    parser.add_argument(
        "--intra_models_dir",
        type=str,
        required=True,
        help="Path to NN intra pred models dir",
    )
    parser.add_argument(
        "--arch", type=str, required=True, help="Architecture of SADL model (lowercase)"
    )
    parser.add_argument(
        "--model_path", type=str, required=True, help="Path to SADL model"
    )
    parser.add_argument(
        "--output_dir", type=str, required=True, help="Output directory"
    )
    return parser.parse_args()


if __name__ == "__main__":
    # If video_sequences arg is not given, all sequences in the directories are processed
    # pass1 and pass2 point to the main directory simulation (the one that contains the
    # directories vtm_ra* or vtm_rasplitall*)
    args = parse_arguments()

    pass1_dir = check_directory(args.pass1)
    pass2_dir = check_directory(args.pass2)

    parcat_bin = check_file(args.parcat_bin)
    decoder_bin = check_file(args.decoder_bin)

    intra_models_dir = check_directory(args.intra_models_dir)
    model_path = check_file(args.model_path)
    arch = args.arch

    output_dir = create_directory(args.output_dir)

    config = read_json_file("../common/resources/datasets/jvet.json")

    custom_order = {}
    for idx, seq in enumerate(config.keys()):
        custom_order[seq] = idx + 1

    segment_on_off()
