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

# Build SADL first to get sadl/sample_test/naive_quantization.
# Example usage:
# python quantize.py -c my_config.json --stage 3
# or
# python quantize.py -c my_config.json --stage 3 --float_model float.sadl \
# --int_model int.sadl

import os
import argparse
import json


def parse_arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--config", "-c", type=str, help="config file"
    )
    parser.add_argument(
        "--stage",
        type=int,
        choices=range(1, 4),
        help="if specified use a model from a particular stage [1-3]",
    )
    parser.add_argument(
        "--float_model",
        type=str,
    )
    parser.add_argument(
        "--int_model",
        type=str,
    )
    args = parser.parse_args()
    return vars(args)


def qfactor_gen(content):
    output_q_str = ''
    linenumber = 0
    q0 = '13'
    q_prev = q0
    for line in content:
        linenumber += 1
        if line[:11] == '[INFO] id: ':
            layer_str = line.split(' ')
            layer_id = layer_str[2]
            layer_name = layer_str[-1][:-1]

            if layer_name == 'Placeholder':
                qq = q0
            elif layer_name == 'Const':
                next_layer = content[linenumber + 5]
                layer_str2 = next_layer.split(' ')
                next_layer_name = layer_str2[-1][:-1]
                if next_layer_name == 'Concat':
                    qq = '0'
                else:
                    node_name_str0 = content[linenumber]
                    if 'split_y_path.' in node_name_str0:
                        node_name_str = node_name_str0.split('split_y_path')
                        node_module_str = node_name_str[1].split('.')[1]
                        node_module_int = int(node_module_str)
                        if node_module_int <= 2 :
                            qq = '11'
                        elif node_module_int > 2 and node_module_int <= 4:
                            qq = '10'
                        elif node_module_int > 4 and node_module_int <= 6:
                            qq = '9'
                        elif node_module_int == 7:
                            qq = '11'
                        else :
                            qq = q0
                        print(layer_id, node_name_str0[:-1], node_module_str, qq)
                    elif 'branches' in node_name_str0 or \
                         'split_uv_path.2' in node_name_str0 or \
                         'split_uv_path.3' in node_name_str0 or \
                         'split_uv_path.4' in node_name_str0 or \
                         'split_uv_path.5' in node_name_str0 or \
                         'split_uv_path.6' in node_name_str0 :
                        qq = q0
                        print(layer_id, node_name_str0[:-1], qq)
                    elif 'split_uv_path.0' in node_name_str0:
                        qq = '12'
                        print(layer_id, node_name_str0[:-1], qq)
                    elif 'split_uv' in node_name_str0 :
                        qq = '11'
                        print(layer_id, node_name_str0[:-1], qq)
                    elif next_layer_name == 'PReLU':
                        qq = q_prev
                        print(layer_id, 'PReLU', qq)
                    else:
                        # fuse layers
                        qq = '12'
                        print(layer_id, node_name_str0[:-1], qq)

            elif layer_name == 'Conv2D':
                qq = '0'
            elif layer_name == 'Mul':
                qq = '0'
            elif layer_name == 'BiasAdd' or \
                    layer_name == 'LeakyRelu' or \
                    layer_name == 'Concat' or \
                    layer_name == 'Shape' or \
                    layer_name == 'Expand' or \
                    layer_name == 'Add' or \
                    layer_name == 'Transpose' or \
                    layer_name == 'Reshape' or \
                    layer_name == 'PReLU' or \
                    layer_name == 'Slice' :
                continue
            else:
                print('Undecided layer name', layer_name)
                continue
            q_prev = qq
            output_q_str = output_q_str + layer_id + ' ' + qq + '   '
    return output_q_str


if __name__ == "__main__":
    args = parse_arguments()
    json_config = args["config"]
    stage = args["stage"]
    print(args)

    try:
        with open(json_config) as file:
            config = json.load(file)
    except Exception:
        quit("[ERROR] unable to open json config")

    main_dir = config['binaries']['sadl_path']
    sadl_build_dir = os.path.join(main_dir, 'sample_test')
    debug_cpp_dir = os.path.join(sadl_build_dir, 'debug_model')
    if args["float_model"]:
        float_sadl_dir = args["float_model"]
    else:
        float_sadl_dir = config[f"stage{stage}"]['conversion']['full_path_filename']
    if args["int_model"]:
        int_sadl_dir = args["int_model"]
    else:
        int_sadl_dir = config[f"stage{stage}"]['quantize']['full_path_filename']
    debug_log_dir = float_sadl_dir[:-5] + '_debug.txt'

    print(f"[INFO] SADL build dir {sadl_build_dir}")
    print(f"[INFO] input model {float_sadl_dir}")

    # debug float SADL model and get the log
    cmd_debug = [debug_cpp_dir, float_sadl_dir, '>', debug_log_dir]
    cmd_debug = " ".join(cmd_debug)
    os.system(cmd_debug)

    # read layer info and set quantizer
    file = open(debug_log_dir)
    content = file.readlines()
    output_q_str = qfactor_gen(content)
    file.close()

    # apply quantization
    naive_quantizer_cpp_dir = os.path.join(sadl_build_dir, 'naive_quantization')
    cmd_quantize = ["echo '", output_q_str , " ' | ",
                    naive_quantizer_cpp_dir,
                    float_sadl_dir,
                    int_sadl_dir, ";"]
    cmd_quantize = " ".join(cmd_quantize)
    os.system(cmd_quantize)
