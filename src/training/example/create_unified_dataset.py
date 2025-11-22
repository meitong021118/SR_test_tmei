#!/usr/bin/env python3
# -*- coding: utf-8 -*-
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

import argparse
import sys
import os
import random
import json

sys.path.append(os.path.join(os.path.dirname(__file__), "..", "data_loader"))
import data_loader  # noqa: E402


parser = argparse.ArgumentParser(
    prog="create_unified_dataset",
    usage="sample program to demonstrate the use of the dataloader. It creates a raw binary file containing data patches in float.",
    formatter_class=argparse.RawDescriptionHelpFormatter,
    epilog="""Typical usage:
   create_unified_dataset.py --input_json dataset.json --nb_samples 1000 --patch_size 128 --border_size 8 --output_file patches.bin""",
)
parser.add_argument(
    "--input_json", action="store", nargs="?", type=str, help="input json database."
)
parser.add_argument(
    "--poc_list",
    nargs="*",
    type=int,
    default=[],
    help="pocs of frames for training (e.g. --poc_list 1 3 5), use all frames by default",
)
parser.add_argument(
    "--patch_size",
    action="store",
    nargs="?",
    default=128,
    type=int,
    help="patch size to extract",
)
parser.add_argument(
    "--border_size",
    action="store",
    nargs="?",
    default=0,
    type=int,
    help="border size of the patch",
)
parser.add_argument(
    "--components",
    action="store",
    nargs="?",
    type=str,
    help="comma separated list of components to put in each patch",
)
parser.add_argument(
    "--nb_patches",
    action="store",
    default=1,
    nargs="?",
    type=int,
    help="nb patches to extract, nb_patches=-1 means extracting all patches",
)
parser.add_argument(
    "--output_file",
    action="store",
    nargs="?",
    type=str,
    help="output binary file (patches in float format)",
)
parser.add_argument(
    "--random_sample", type=int, default=1, help="whether to sample randomly"
)
parser.add_argument(
    "--generate_type",
    type=int,
    help="0 ~ using some specifications for the data loading of NN-based loop filter set 0; 1 ~ using some specifications for the data loading of NN-based loop filter set 1",
    required=True,
)
args = parser.parse_args()


dl = data_loader.DataLoader(
    args.input_json, args.patch_size, args.poc_list, args.generate_type
)

print("Nb samples available: {}".format(dl.nb_patches()))
print("Available components: {}".format(dl.components))

if args.nb_patches == -1:
    args.nb_patches = dl.nb_patches()

if args.components is None:
    sys.exit("Please choose components to use")

comps = args.components.split(",")

luma_only = False
for c in comps:
    if "_Y" in c:
        luma_only = True

chroma_only = False
for c in comps:
    if "_U" in c or "_V" in c:
        chroma_only = True

if luma_only and chroma_only:
    sys.exit("Cannot dump mix of luma and chroma patches (different size)")


if args.output_file:
    with open(args.output_file, "wb") as file:
        print("Dump {} patches in {}".format(args.nb_patches, args.output_file))
        print(
            " Patch: {}x{} + {} border, components={}".format(
                args.patch_size, args.patch_size, args.border_size, comps
            )
        )
        for i in range(args.nb_patches):
            idx = random.randint(0, dl.nb_patches() - 1) if args.random_sample else i
            p = dl.getPatchData(idx, comps, args.border_size)
            p.tofile(file)
    with open(args.output_file + ".json", "w") as file:
        jout = {}
        jout["data"] = args.output_file
        jout["components"] = comps
        if "_U" in comps[0] or "_V" in comps[0]:
            jout["patch_size"] = args.patch_size // 2
            jout["border_size"] = args.border_size // 2
        else:
            jout["patch_size"] = args.patch_size
            jout["border_size"] = args.border_size
        jout["nb_patches"] = args.nb_patches
        jout["original_db"] = args.input_json
        s = json.dumps(jout, indent=1)
        file.write(s)
        print("Wrote json description in {}".format(args.output_file + ".json"))
