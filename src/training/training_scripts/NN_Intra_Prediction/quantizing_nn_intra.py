"""
The copyright in this software is being made available under the BSD
License, included below. This software may be subject to other third party
and contributor rights, including patent rights, and no such rights are
granted under this license.

Copyright (c) 2010-2022, ITU/ISO/IEC
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

    Redistributions of source code must retain the above copyright notice,
    this list of conditions and the following disclaimer.
    Redistributions in binary form must reproduce the above copyright notice,
    this list of conditions and the following disclaimer in the documentation
    and/or other materials provided with the distribution.
    Neither the name of the ITU/ISO/IEC nor the names of its contributors may
    be used to endorse or promote products derived from this software without
    specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
THE POSSIBILITY OF SUCH DAMAGE.
"""

import argparse
import subprocess


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Quantizes a neural network for intra prediction."
    )
    parser.add_argument(
        "path_to_exe_quantization",
        help="path to the executable of the SADL naive quantizer",
    )
    parser.add_argument(
        "path_to_graph_input_float",
        help="path to the input binary file : neural network graph in floats",
    )
    parser.add_argument(
        "path_to_graph_output_int16",
        help="path to the output binary file : neural network graph in 16-bit signed integer",
    )
    parser.add_argument(
        "str_quantizers",
        help="string in which each layer ID is paired with its quantizer. Two successive pairs are separated by a comma. In a pair, the layer ID and its quantizer are separated by a comma",
    )
    args = parser.parse_args()
    process = subprocess.Popen([args.path_to_exe_quantization, args.path_to_graph_input_float, args.path_to_graph_output_int16], stdin=subprocess.PIPE)
    process.communicate(input=args.str_quantizers.encode())
    print("[INFO] The output binary file containing the neural network graph in 16-bit signed integer is written at {}.".format(args.path_to_graph_output_int16))
