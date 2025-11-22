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
import hashlib
from PIL import Image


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


def copyBytes(filenamein, filenameout, n):
    # handle content in binary form
    f = open(filenamein, "rb")
    f2 = open(filenameout, "wb")
    i = 0
    # warning: do not check if enough bytes
    while i + 4096 <= n:
        chunk = f.read(4096)
        if not chunk:
            break
        f2.write(chunk)
        i += 4096
    if n - i > 0:
        chunk = f.read(n - i)
        if chunk:
            f2.write(chunk)
    f.close()
    f2.close()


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


def extend(filename, nb, prms):
    size = prms["width"] * prms["height"]
    assert prms["chromaformat"] == 420
    b = 3 if prms["bitdepth"] == 10 else 1.5
    n = prms["frame_count"]
    with open(filename, "r+b") as file:
        file.seek(int((n - 1) * b * size), 0)
        frame = file.read(int(b * size))
        file.seek(0, 2)
        for i in range(n, nb):
            file.write(frame)


parser = argparse.ArgumentParser(
    prog="convert_dataset and generate a json file describing the dataset",
    usage="the dataset is either a set of PNG, in this case YUV will be created.\nIt can be an already available dataset, in which case the source YUV will be use.\nIf either --augmentation or --extend are specified, it will force the creation of new YUV.",
    formatter_class=argparse.RawDescriptionHelpFormatter,
)

parser.add_argument(
    "--json_config",
    action="store",
    type=str,
    help="global configuration file"
)

parser.add_argument(
    "--input_dataset",
    action="store",
    type=str,
    help="dataset to process: expressed as name from config.json. Eg: dataset_src/div2k_train, dataset_src/bvi",
    required=True,
)

parser.add_argument(
    "--output_location",
    action="store",
    type=str,
    help="output dataset: expressed as name from config.json. E.g: stage1/yuv, stage2/yuv etc.",
    required=True,
)

parser.add_argument(
    "--augmentation",
    action="store_true",
    help="perform augmentation: flip, rotate, downscale",
)

parser.add_argument(
    "--extend", type=int, help="extend the YUV by repeating the last frame"
)

args = parser.parse_args()
try:
    with open(args.json_config) as file:
        prm = json.load(file)
except Exception:
    quit("[ERROR] unable to open json config")


key_input = getKey(prm, args.input_dataset)
key_output = getKey(prm, args.output_location)

log = {}
if not os.path.isdir(key_output["path"]):
    os.makedirs(key_output["path"], exist_ok=True)

if "count" in key_input:
    print("[INFO] convert numbered PNG images")
    # expect images from start to start+count
    for i in range(
        int(key_input["start"]), int(key_input["count"]) + int(key_input["start"])
    ):
        filename = os.path.join(
            key_input["path"], f"{i:04d}.png"
        )  # can be generalized later
        print(f"[INFO] processing {i:04d}.png")
        if not os.path.isfile(filename):
            quit(f"[ERROR] unable to find {filename}")
        fileout = os.path.join(key_output["path"], f"{i:04d}.yuv")
        im = Image.open(filename)
        w, h = im.size
        w = (w // 8) * 8
        h = (h // 8) * 8
        os.system(
            prm["binaries"]["ffmpeg"]
            + " -y -hide_banner -loglevel error -i "
            + filename
            + f' -vf "crop={w}:{h}:0:0"'
            + " -pix_fmt yuv420p10le "
            + "-color_primaries bt709 "
            + "-color_trc bt709 "
            + "-colorspace bt709 "
            + fileout
            + " "
        )
        if not os.path.isfile(fileout):
            quit("[ERROR] unable to find {}".format(fileout))
        md = md5file(fileout)
        log[f"{i:04d}.yuv"] = {}
        log[f"{i:04d}.yuv"]["md5"] = md
        log[f"{i:04d}.yuv"]["width"] = w
        log[f"{i:04d}.yuv"]["height"] = h
        log[f"{i:04d}.yuv"]["bitdepth"] = 10
        log[f"{i:04d}.yuv"]["frame_count"] = 1
        log[f"{i:04d}.yuv"]["framerate"] = 30
        log[f"{i:04d}.yuv"]["chromaformat"] = 420

        if args.augmentation:
            for aug in ["flip", "rotate", "downscale"]:
                if aug == "flip":
                    im2 = im.transpose(Image.FLIP_LEFT_RIGHT)
                elif aug == "rotate":
                    im2 = im.transpose(Image.ROTATE_90)
                else:
                    im2 = im.resize((im.size[0] // 2, im.size[1] // 2))
                filename = os.path.join(key_output["path"], "tempo.png")
                im2.save(filename)
                if not os.path.isfile(filename):
                    quit(f"[ERROR] unable to find {filename}")
                print(f"[INFO] processing {i:04d}_{aug}.png")
                w, h = im2.size
                w = (w // 8) * 8
                h = (h // 8) * 8
                fileout = os.path.join(key_output["path"], f"{i:04d}_{aug}.yuv")
                os.system(
                    prm["binaries"]["ffmpeg"]
                    + " -y -hide_banner -loglevel error -i "
                    + filename
                    + f' -vf "crop={w}:{h}:0:0"'
                    + " -pix_fmt yuv420p10le "
                    + "-color_primaries bt709 "
                    + "-color_trc bt709 "
                    + "-colorspace bt709 "
                    + fileout
                    + " "
                )
                os.remove(filename)
                if not os.path.isfile(fileout):
                    quit("[ERROR] unable to find {}".format(fileout))
                md = md5file(fileout)
                log[f"{i:04d}_{aug}.yuv"] = {}
                log[f"{i:04d}_{aug}.yuv"]["md5"] = md
                log[f"{i:04d}_{aug}.yuv"]["width"] = w
                log[f"{i:04d}_{aug}.yuv"]["height"] = h
                log[f"{i:04d}_{aug}.yuv"]["bitdepth"] = 10
                log[f"{i:04d}_{aug}.yuv"]["frame_count"] = 1
                log[f"{i:04d}_{aug}.yuv"]["framerate"] = 30
                log[f"{i:04d}_{aug}.yuv"]["chromaformat"] = 420

    print(f"[INFO] all images converted in {key_input['path']}")

if "dataset_file" in key_input:
    dsfile = getFullFilename(key_input["path"], key_input["dataset_file"])
    try:
        with open(dsfile) as file:
            ds = json.load(file)
    except Exception:
        quit(f"[ERROR] unable to open dataset file {dsfile}")
    if args.extend is not None:
        for seq, val in ds.items():
            outfile = os.path.join(key_output["path"], seq)
            if not os.path.exists(outfile):
                infile = os.path.join(key_input["path"], seq)
                size = val["width"] * val["height"]
                assert val["chromaformat"] == 420
                b = 3 if val["bitdepth"] == 10 else 1.5
                n = val["frame_count"]
                copyBytes(infile, outfile, int(size * b * n))
                extend(outfile, args.extend, val)
                if not os.path.isfile(outfile):
                    quit("[ERROR] unable to find {}".format(outfile))
                md = md5file(outfile)
                ds[seq]["md5"] = md
                ds[seq]["frame_count"] = args.extend
                print(f"[INFO] extended {outfile}")
            else:
                print(f"[CACHED] already extended {outfile}")
    else:
        ds["path_yuv"] = key_input["path"]
    log = ds

# append to existing
output_json = os.path.join(key_output["path"], key_output["dataset_file"])
if os.path.isfile(output_json):
    with open(output_json) as file:
        log2 = json.load(file)
    log.update(log2)
    print(f"[WARNING] merge new data into existing {output_json}")

# save results
with open(output_json, "w") as file:
    json.dump(log, file, indent=1)
    print(f"[INFO] dataset saved in {output_json}")
