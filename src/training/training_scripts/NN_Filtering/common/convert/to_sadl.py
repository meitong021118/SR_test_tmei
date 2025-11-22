"""
/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2022, ITU/ISO/IEC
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

import json
import argparse
import os


def getKey(prm, s):
    L = s.split("/")
    p = prm
    for k in L:
        p = p[k]
    return p


parser = argparse.ArgumentParser()
parser.add_argument(
    "--json_config",
    action="store",
    type=str,
    help="global configuration file. If specified, read model paths from the json",
)
parser.add_argument(
    "--input_model",
    type=str,
    help="onnx model name or training section name in the config.json",
)
parser.add_argument(
    "--output_model",
    type=str,
    help="sadl model full path name or conversion/full_path_filename section name in the config.json",
)

parser.add_argument("--sadl_converter", type=str, help="full path to sadl converter")

args = parser.parse_args()


if args.json_config is None:
    infile = args.input_model
    outfile = args.output_model
    sadl_conv = args.sadl_converter
else:
    try:
        with open(args.json_config) as file:
            prm = json.load(file)
    except Exception:
        quit("[ERROR] unable to open json config")
    key_input = getKey(prm, args.input_model)
    outfile = getKey(prm, args.output_model)
    infile = os.path.join(
        key_input["path"], key_input["ckpt_dir"], key_input["model_onnx_filename"]
    )
    dd = os.path.dirname(outfile)
    if not os.path.isdir(dd):
        os.makedirs(dd, exist_ok=True)
    sadl_conv = os.path.join(prm["binaries"]["sadl_path"], "converter", "main.py")

# call with system, to be changed to python module
os.system("python3 " + sadl_conv + " --input_onnx " + infile + " --output " + outfile)
print(f"[INFO] output model {outfile}")
