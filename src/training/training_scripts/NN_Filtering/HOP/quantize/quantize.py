"""
/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2023, ITU/ISO/IEC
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
import json
import os
import subprocess


def getKey(prm, s):
    L = s.split("/")
    p = prm
    for k in L:
        p = p[k]
    return p


# inputs: REC, PRED, BS, QPb, QPs, IBP
Q = 11
s = f"0 {Q} 1 {Q} 2 {Q} 3 {Q} 4 {Q} 5 {Q} "

# conv2D + biais on inputs
Q = 11
s += f"6 {Q} 8 {Q} 12 {Q} 14 {Q} 18 {Q} 20 {Q} 24 {Q} 26 {Q} 30 {Q} 32 {Q} 36 {Q} 38 {Q} "

# conv2D internal quantization offset
L = [7, 13, 19, 25, 31, 37, 45, 51]
for i in L:
    s += f" {i} 0 "

# leaky relu
Q = 11
L = [10, 16, 22, 28, 34, 40, 48, 54]
for i in L:
    s += f" {i} {Q} "


# concatenate result NO QUANTIZATION on attribute
s += " 42 0 "

# conv2D+bias channel reduction
Q = 11
s += f" 44 {Q} 46 {Q} "

# conv2d+bias
Q = 11
s += f" 50 {Q} 52 {Q} "


# building blocks
Q = 11
for i in range(31):
    # conv internal quantization offset
    s += f"{57+i*31} 0 "
    s += f"{63+i*31} 0 "
    s += f"{67+i*31} 0 "
    s += f"{75+i*31} 0 "
    s += f"{79+i*31} 0 "
    s += f"{83+i*31} 0 "

    s += f"{72+i*31} 0 "

    # conv+bias
    s += f"{56+i*31} {Q} "
    s += f"{58+i*31} {Q} "
    s += f"{62+i*31} {Q} "
    s += f"{64+i*31} {Q} "
    s += f"{66+i*31} {Q} "
    s += f"{68+i*31} {Q} "
    s += f"{74+i*31} {Q} "
    s += f"{76+i*31} {Q} "
    s += f"{78+i*31} {Q} "
    s += f"{80+i*31} {Q} "
    s += f"{82+i*31} {Q} "
    s += f"{84+i*31} {Q} "

    # leaky relu
    s += f"{70+i*31} {Q} "
    s += f"{60+i*31} {Q} "

# final conv+bias
Q = 11
s += f" 1017 {Q} 1019 {Q} 1023 {Q} 1025 {Q}"

# leaky relu
s += f" 1021 {Q} "

# conv internal quantization offset
s += " 1018 0 1024 0 "

parser = argparse.ArgumentParser(
    prog="quantize SADL float model in in16 model",
    formatter_class=argparse.RawDescriptionHelpFormatter,
)
parser.add_argument(
    "--json_config", action="store", type=str, help="global configuration file"
)

parser.add_argument(
    "--input_model",
    type=str,
    help="SADL float model name or training section name in the config.json",
)
parser.add_argument(
    "--output_model",
    type=str,
    help="sadl int16 model name or conversion section name in the config.json",
)

parser.add_argument(
    "--sadl_quantize", type=str, help="full path to sadl naive_quantizer"
)


args = parser.parse_args()


if args.json_config is None:
    infile = args.input_model
    outfile = args.output_model
    sadl_quantize = args.sadl_quantize
else:
    try:
        with open(args.json_config) as file:
            prm = json.load(file)
    except Exception:
        quit("[ERROR] unable to open json config")
    key_input = getKey(prm, args.input_model)
    key_output = getKey(prm, args.output_model)
    infile = os.path.join(key_input["path"], key_input["model_filename"])
    if not os.path.isdir(key_output["path"]):
        os.makedirs(key_output["path"], exist_ok=True)
    outfile = os.path.join(key_output["path"], key_output["model_filename"])
    sadl_quantize = os.path.join(
        prm["binaries"]["sadl_path"], "sample_test", "naive_quantization"
    )

if not os.path.isfile(sadl_quantize):
    quit(f"[ERROR] missing binary {sadl_quantize}. Please compile")

# call with system, to be changed to python module
p = subprocess.Popen([sadl_quantize, infile, outfile], stdin=subprocess.PIPE)
p.communicate(input=s.encode())
print(f"[INFO] output model {outfile}")
