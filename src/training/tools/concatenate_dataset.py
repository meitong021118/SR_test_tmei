"""
/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2025, ITU/ISO/IEC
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
import glob
import sys
import json
import re
import os


def getKey(prm, s):
    L = s.split("/")
    p = prm
    for k in L:
        p = p[k]
    return p


def getFullFilename(path, filename):
    if os.path.basename(filename) == filename:
        return os.path.join(path, filename)
    else:
        return filename


def extractEncoderInfo(dir_encoding, log_extension):
    db_logs = {}
    for d in dir_encoding:
        files = glob.glob(os.path.join(d, "*." + log_extension))
        print("Processing directory {}: {} files".format(d, len(files)))
        for f in files:
            with open(f, "r") as file:
                info = {"FrameSkip": 0, "TemporalSubsampleRatio": 1}  # default
                name = None
                for line in file:
                    m = re.match(r"^Input\s*File\s*:\s*([^\s]+)", line)
                    if m:
                        info["InputFile"] = m.group(1)
                    m = re.match(r"^Bitstream\s*File\s*:\s*([^\s]+)", line)
                    if m:
                        name = os.path.basename(m.group(1))
                    m = re.match(r"^TemporalSubsampleRatio\s*:\s*([0-9]+)", line)
                    if m:
                        info["TemporalSubsampleRatio"] = m.group(1)
                    #                  m = re.match("^QP\s*:\s*([0-9]+)", line)
                    #                 if m:
                    #                    info['QP']=m.group(1)
                    m = re.match(r"^FrameSkip\s*:\s*([0-9]+)", line)
                    if m:
                        info["FrameSkip"] = m.group(1)
                    m = re.match(r"^Intra period\s*:\s*([0-9]+)", line)
                    if m:
                        info["IntraPeriod"] = m.group(1)
                    m = re.match(r"^Input\s+bit\s+depth\s*:\s*\(Y:([0-9]+),", line)
                    if m:
                        info["InputBitDepth"] = m.group(1)
                    m = re.match(r"^InputBitDepth\s*:\s*([0-9]+)", line)
                    if m:
                        info["InputBitDepth"] = m.group(1)
                if name is not None:
                    if len(info) != 5:
                        sys.exit(
                            "Not enough information extracted for bitstream {}".format(
                                name
                            )
                        )
                    db_logs[name] = info
    return db_logs


def mergeDatasetEncoderInfo(ds, db_logs, more_info):
    for d in ds:
        if d["bsname"] in db_logs:
            info = db_logs[d["bsname"]]
            d["original_yuv"] = info["InputFile"]
            d["original_temporal_subsample"] = int(info["TemporalSubsampleRatio"])
            d["original_frame_skip"] = int(info["FrameSkip"])
            d["original_intra_period"] = int(info["IntraPeriod"])
            #              d['qp_base']=int(info['QP'])
            d["original_bitdepth"] = int(info["InputBitDepth"])
            key_seq = os.path.basename(d["original_yuv"])
            if key_seq in more_info:
                d["poc"] = more_info[key_seq]["poc"]


parser = argparse.ArgumentParser(
    prog="concatenate dataset",
    usage="create a global dataset from all the json file in a given directory. ",
    formatter_class=argparse.RawDescriptionHelpFormatter,
    epilog="""2 modes available:
   concatenate_dataset.py --input_dir dir1 --input_dir dir2 --output_json pre_dataset.json
   concatenate_dataset.py --input_json pre_dataset.json --input_dir_encoder direnc1 --input_dir_encoder direnc2 --output_json dataset.json
   concatenate_dataset.py --json_config config.json [--input_org_json stage1/yuv] --input_dir_json stage1/encdec --output_json stage1/encdec""",
)
parser.add_argument(
    "--input_dir_json",
    action="append",
    nargs="+",
    type=str,
    help="directory containing individual json files. Multiple options possible. If json_config is given, interpreted as keys in json file.",
)

parser.add_argument(
    "--input_dir_dataset_json",
    type=str,
    help="in json config, original dataset used to build the enc/dec dataset.",
)

parser.add_argument(
    "--dataset_range",
    type=str,
    default="",
    help="train or test dataset range (such as 0-1000), use all data by default",
)
parser.add_argument(
    "--input_json", action="store", nargs="?", type=str, help="input json database."
)
parser.add_argument(
    "--input_dir_encoder",
    action="append",
    nargs="+",
    type=str,
    help="directory containing individual encoder log files or encoder cfg files. Multiple options possible.",
)
parser.add_argument(
    "--log_extension",
    default="log",
    action="store",
    nargs="?",
    type=str,
    help="encoder log extension",
)
parser.add_argument(
    "--output_json",
    action="store",
    nargs="?",
    type=str,
    help="name of the output file with concatenated files. If json_config is given, interpreted as keys in json file.",
    required=True,
)

parser.add_argument(
    "--json_config",
    action="store",
    type=str,
    help="global configuration file. When used, other parameters are interpreted as location in the config.json",
)

args = parser.parse_args()

if args.json_config is not None:
    try:
        with open(args.json_config) as file:
            prm = json.load(file)
    except Exception:
        quit("[ERROR] unable to open json config")

# mode 1: concatenate all indiviual dataset into 1 file, setting the dirname to find the data
if args.input_dir_json is not None:
    input_dir_json = args.input_dir_json
    output_json = args.output_json
    header = {}
    lastheader = None
    db = []
    flat = [d for d1 in input_dir_json for d in d1]
    if args.json_config is not None:  # reinterpret args as name in config.json
        key_input = getKey(prm, args.input_dir_json[0][0])
        key_output = getKey(prm, args.output_json)
        flat = [os.path.join(key_input["path"], key_input["dump_dir"])]
        output_json = os.path.join(key_output["path"], key_output["dataset_file"])
        if not os.path.isdir(key_output["path"]):
            os.makedirs(key_output["path"], exist_ok=True)

    for d in flat:
        files = sorted(glob.glob(os.path.join(d, "*.json")))
        print("Processing directory {}: {} files".format(d, len(files)))
        for f in files:
            if args.dataset_range:
                temp = args.dataset_range.split("-")
                range_start, range_end = list(map(lambda x: int(x), temp))  # noqa: C417
                file_name = f.split("/")[-1]
                temp = file_name.split("_S")[1]
                file_idx = int(temp.split("_R")[0])
                if file_idx < range_start or file_idx > range_end:
                    continue
            with open(f, "r") as file:
                content = file.read()
                dcontent = json.loads(content)
                header = {}
                for key in dcontent:
                    if "suffix_" in key:
                        header[key] = dcontent[key]
                if lastheader is not None and not lastheader == header:
                    sys.exit(
                        "File {} does not contain the same data as other files".format(
                            f
                        )
                    )
                lastheader = header
                for data in dcontent["data"]:
                    if "dirname" not in data:  # no dirname yet
                        data["dirname"] = d
                    db.append(data)

    jout = header
    jout["data"] = db
    if args.json_config is not None:
        more_info = {}
        if args.input_dir_dataset_json is not None:
            dataset_input = getKey(prm, args.input_dir_dataset_json)
            input_dataset = getFullFilename(
                dataset_input["path"], dataset_input["dataset_file"]
            )
            with open(input_dataset) as file:
                more_info = json.load(file)
        enc_logs = extractEncoderInfo(
            [os.path.join(key_input["path"], key_input["enc_dir"])], "log"
        )
        mergeDatasetEncoderInfo(jout["data"], enc_logs, more_info)
    s = json.dumps(jout, indent=1)
    with open(output_json, "w") as file:
        file.write(s)
        print(f"[INFO] wrote {output_json}")

# mode 2: consolidate a dataset file by adding information on original yuv from encoder logs information
if args.input_json is not None:
    input_json = args.input_json
    output_json = args.output_json
    flat = [d for d1 in args.input_dir_encoder for d in d1]
    db_logs = extractEncoderInfo(flat, args.log_extension)

    with open(input_json, "r") as file:
        content = file.read()
        dcontent = json.loads(content)
        mergeDatasetEncoderInfo(dcontent["data"], db_logs)
        s = json.dumps(dcontent, indent=1)
        with open(output_json, "w") as file:
            file.write(s)
        print(f"[INFO] wrote {output_json}")
