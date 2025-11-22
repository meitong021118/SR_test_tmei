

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
import hashlib
import re

sys.path.append(os.path.join(os.path.dirname(__file__), "..", "data_loader"))
from training.data_loader import data_loader # noqa: E402


def md5file(filename):
    md5 = hashlib.md5()
    # handle content in binary form
    f = open(filename, "rb")
    while True:
        chunk = f.read(4096)
        if not chunk:
            break
        md5.update(chunk)
    return md5.hexdigest()


def getKey(prm, s):
    L = s.split("/")
    p = prm
    for k in L:
        p = p[k]
    return p


parser = argparse.ArgumentParser(
    prog="create_unified_dataset",
    usage="creates a raw binary file containing data patches in int16",
    formatter_class=argparse.RawDescriptionHelpFormatter,
    epilog="""Typical usage:
   create_unified_dataset.py --input_dataset stage1/encdec --nb_samples 1000 --patch_size 128 --border_size 8 --output_location stage1/dataset --components "YUV,..." """,
)
parser.add_argument(
    "--input_dataset",
    action="store",
    nargs="?",
    type=str,
    help="input dataset. eg: stage1/encdec",
    required=True,
)
parser.add_argument(
    "--output_location",
    action="store",
    nargs="?",
    type=str,
    help="output location eg stage1/dataset",
    required=True,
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
    default=8,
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
parser.add_argument("--random", type=int, default=0, help="whether to sample randomly")

parser.add_argument(
    "--json_config",
    action="store",
    type=str,
    help="global configuration file",
    required=True,
)

args = parser.parse_args()

try:
    with open(args.json_config) as file:
        prm = json.load(file)
except Exception:
    quit("[ERROR] unable to open json config")


key_input = getKey(prm, args.input_dataset)
input_dataset = os.path.join(key_input["path"], key_input["dataset_file"])

# a bit adhoc trick
if "dataset_files" in args.output_location:  # multi dataset
    parent = re.sub("/dataset_files/.*", "", args.output_location)
    key_child = getKey(prm, args.output_location)
    key_output = getKey(prm, parent)
    output_file = os.path.join(key_output["path"], key_child["dataset_file"])
else:
    key_output = getKey(prm, args.output_location)
    output_file = os.path.join(key_output["path"], key_output["dataset_file"])
dl = data_loader.DataLoader(input_dataset, args.patch_size, args.poc_list, 1)


print("Nb samples available: {}".format(dl.nb_patches()))
print("Available components: {}".format(dl.components))

if args.nb_patches == -1:
    args.nb_patches = dl.nb_patches()

if args.components is None:
    print("Available components: {}".format(dl.components))
    quit("[ERROR] Please choose components to use")

comps = args.components.split(",")


if not os.path.isdir(key_output["path"]):
    os.makedirs(key_output["path"], exist_ok=True)

basename = os.path.splitext(output_file)[0]
output_bin = os.path.join(key_output["path"], f"{basename}.bin")

with open(output_bin, "wb") as file:
    print("[INFO] Dump {} patches in {}".format(args.nb_patches, output_bin))
    print(
        "[INFO] Patch: {}x{} + {} border, components={}".format(
            args.patch_size, args.patch_size, args.border_size, comps
        )
    )
    L = list(range(0, dl.nb_patches()))
    if args.random:
        random.Random(42).shuffle(L)
    n = args.nb_patches // 100 + 1
    for i in range(args.nb_patches):
        if i % n == 0:
            print(f"{i//n} %")
        p = dl.getPatchDataInt16(L[i], comps, args.border_size)
        p.tofile(file)

print("[INFO] compute md5sum")
md5result = md5file(output_bin)

with open(output_file, "w") as file:
    jout = {}
    jout["data"] = output_bin
    jout["type"] = "int16"
    jout["components"] = comps
    jout["patch_size"] = args.patch_size
    jout["border_size"] = args.border_size
    jout["nb_patches"] = args.nb_patches
    jout["original_db"] = input_dataset
    jout["md5"] = md5result
    s = json.dumps(jout, indent=1)
    file.write(s)
    print(f"[INFO] Wrote json description in {output_file}")
