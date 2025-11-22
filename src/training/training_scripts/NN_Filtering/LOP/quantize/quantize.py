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


def parse_arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--json_config", action="store", type=str, help="global configuration file"
    )
    parser.add_argument(
        "--input_model",
        type=str,
        help="SADL float model name or training section name in the config.json",
        required=True,
    )
    parser.add_argument(
        "--output_model",
        type=str,
        help="sadl int16 model name or conversion section name in the config.json",
        required=True,
    )
    parser.add_argument(
        "--sadl_quantize",
        type=str,
        help="full path to sadl naive_quantizer",
        required=False,
    )
    args = parser.parse_args()
    return vars(args)


def qfactor_gen(content):
    word = "[INFO] id: "
    stop_word = "[INFO] == end model loading =="

    q = 11  # input
    groups = 1

    string = ""
    i = 0
    q_wt = 11

    for idx, line in enumerate(content):
        i += 1
        if line.find(word) != -1:
            line_split = line.split(" ")
            id = line_split[2]
            name = line_split[5]
            if name == "Placeholder\n":
                string = string + id + " " + str(q) + " "
            elif name == "Conv2D\n":
                if groups >= int(1):
                    layer_name = content[idx - 5]
                    layer_name_split = layer_name.split(" ")[4].split(".")[1]
                    q_upd = q_wt
                    groups = 0
                    if int(q) > 9:
                        string = string[0:-3] + str(q_upd) + " " + id + " 0 "
                    else:
                        string = string[0:-2] + str(q_upd) + " " + id + " 0 "
                else:
                    string = string + id + " 0 "
            elif (
                name == "LeakyRelu\n"
                or name == "Concat\n"
                or name == "Add\n"
                or name == "PReLU\n"
            ):
                id = id
            elif name == "BiasAdd\n":
                layer_name = content[idx - 5]
                layer_name_split = layer_name.split(" ")[4].split(".")[1]
                if (
                    "split_y_path.11" in layer_name
                    or "split_y_path.12" in layer_name
                    or "split_y_path.13" in layer_name
                ):
                    q_upd = 9
                elif (
                    "split_y_path.14" in layer_name
                    or "split_y_path.14" in layer_name
                    or "split_y_path.15" in layer_name
                ):
                    q_upd = 11
                elif "split_y_path" == layer_name_split:
                    q_upd = 10
                else:
                    q_upd = 11
                if int(q) > 9:
                    string = string[0:-3] + str(q_upd) + " "
                else:
                    string = string[0:-2] + str(q_upd) + " "
            else:
                if (name == "Const\n") and content[idx + 6].find("Concat") != -1:
                    q_upd = 0
                else:
                    q_upd = q
                string = string + id + " " + str(q_upd) + " "
                if name != "Const\n":
                    print("Entered here for wrong name", name)
        elif line.find(stop_word) != -1:
            break
        else:
            grp_line = content[idx + 6]
            if grp_line.find("groups:") != -1:
                groups = int(grp_line.split(" ")[-1][:-1])
    return string


if __name__ == "__main__":
    args = parse_arguments()
    json_config = args["json_config"]
    infile = args["input_model"]
    debug_text = os.path.join(
        os.path.dirname(args["output_model"]), "sadl_float_debug_dump.txt"
    )
    outfile = args["output_model"]
    sadl_quantize = args["sadl_quantize"]

    try:
        with open(json_config) as file:
            prm = json.load(file)
    except Exception:
        quit("[ERROR] unable to open json config")
    debug_model = os.path.join(prm["binaries"]["sadl_path"], "sample", "debug_model")

    debug_txt_content = open(debug_text, "w")
    process = subprocess.Popen([debug_model, infile], stdout=debug_txt_content)
    process.wait()

    debug_txt_content = open(debug_text, "r")
    q_log_string = qfactor_gen(debug_txt_content.readlines())
    os.remove(debug_text)
    sadl_quantize = os.path.join(
        prm["binaries"]["sadl_path"], "sample", "naive_quantization"
    )

    p = subprocess.Popen([sadl_quantize, infile, outfile], stdin=subprocess.PIPE)
    p.communicate(input=q_log_string.encode())
    print(f"[INFO] output model {outfile}")
