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

import json
import math
import sys
from typing import NamedTuple
import numpy as np
import struct
import os


class PatchInfo(NamedTuple):
    data_index: int
    frame_index: int
    patch_x0: int
    patch_y0: int


def getRefDistance(poc):
    distance = [32, 16, 8, 4, 2, 1]
    for d in distance:
        if poc % d == 0:
            return d


def readData(patch_size, border_size, norm, fn, off, nbb, ctype, h, w, x0, y0):
    t = np.zeros(
        (patch_size + 2 * border_size, patch_size + 2 * border_size), dtype="float32"
    )  # implicit zeros padding
    with open(fn, "rb") as file:
        cropc = [
            y0 - border_size,
            y0 + patch_size + border_size,
            x0 - border_size,
            x0 + patch_size + border_size,
        ]
        srcc = [max(cropc[0], 0), min(cropc[1], h), max(cropc[2], 0), min(cropc[3], w)]
        dstc = [
            srcc[0] - cropc[0],
            srcc[1] - cropc[0],
            srcc[2] - cropc[2],
            srcc[3] - cropc[2],
        ]
        data_h = srcc[1] - srcc[0]
        off += srcc[0] * w * nbb
        data = np.fromfile(file, dtype=ctype, count=data_h * w, offset=off).reshape(
            data_h, w
        )
        data = data[:, srcc[2] : srcc[3]]
        t[dstc[0] : dstc[1], dstc[2] : dstc[3]] = data
        return t.astype("float32") / norm


def readDataInt16(
    patch_size, border_size, norm, fn, off, nbb, ctype, h, w, x0, y0, scale
):
    t = np.zeros(
        (patch_size + 2 * border_size, patch_size + 2 * border_size), dtype="int16"
    )  # implicit zeros padding
    with open(fn, "rb") as file:
        cropc = [
            y0 - border_size,
            y0 + patch_size + border_size,
            x0 - border_size,
            x0 + patch_size + border_size,
        ]
        srcc = [max(cropc[0], 0), min(cropc[1], h), max(cropc[2], 0), min(cropc[3], w)]
        dstc = [
            srcc[0] - cropc[0],
            srcc[1] - cropc[0],
            srcc[2] - cropc[2],
            srcc[3] - cropc[2],
        ]
        data_h = srcc[1] - srcc[0]
        off += srcc[0] * w * nbb
        # print(h,w,data_h,ctype,off,x0,y0,cropc,srcc,dstc,srcc[0])
        data = np.fromfile(file, dtype=ctype, count=data_h * w, offset=off).reshape(
            data_h, w
        )
        data = data[:, srcc[2] : srcc[3]]
        t[dstc[0] : dstc[1], dstc[2] : dstc[3]] = data
        if scale:
            t = t.repeat(2, axis=0).repeat(2, axis=1)
        return t.astype("int16") * norm


def readOne(patch_size, border_size, norm, fn, off, ctype):
    with open(fn, "rb") as file:
        if ctype == "int32":
            file.seek(off)
            v = float(struct.unpack("i", file.read(4))[0]) / norm
        else:
            sys.exit("readOne todo")
        t = np.full(
            (patch_size + 2 * border_size, patch_size + 2 * border_size),
            v,
            dtype="float32",
        )
        return t


def readOneInt16(patch_size, border_size, norm, fn, off, ctype):
    with open(fn, "rb") as file:
        if ctype == "int32":
            file.seek(off)
            v = int(struct.unpack("i", file.read(4))[0]) * norm
        else:
            sys.exit("readOne todo")
        t = np.full(
            (patch_size + 2 * border_size, patch_size + 2 * border_size),
            v,
            dtype="int16",
        )
        return t


def getTypeComp(comp):
    is_y_extracted = False
    is_u_v_extracted = False
    for comp_i in comp:
        if "_Y" in comp_i:
            is_y_extracted = True
        if "_U" in comp_i or "_V" in comp_i:
            is_u_v_extracted = True
    if is_y_extracted and is_u_v_extracted:
        return None
    return is_u_v_extracted


def hasLuma(comp):
    for comp_i in comp:
        if "_Y" in comp_i:
            return True
    return False


class DataLoader:
    components = []
    database = None  # contains the whole database
    patch_info = None  # contains address of each patch in the database: dataset index, frame index in the dataset, patch_index in the frame
    suffix = {}  # suffix for each file

    # patch_size in luma sample
    def __init__(
        self,
        jsonfile,
        patch_size,
        poc_list,
        generate_type,
        qp_filter=-1,
        slice_type_filter=-1,
    ):
        self.generate_type = generate_type
        if self.generate_type == 0:
            self.normalizer_rec = 1023.0
            self.normalizer_pred = 1023.0
            self.normalizer_bs = 1023.0
            self.normalizer_cu_average = 1023.0
            self.normalizer_org8bits = 255.0
            self.normalizer_org10bits = 1023.0
            self.normalizer_qp = 1023.0
            self.normalizer_slice_type = 1023.0
        else:
            self.normalizer_rec = 1024.0
            self.normalizer_pred = 1024.0
            self.normalizer_bs = 1024.0
            self.normalizer_cu_average = 1024.0
            self.normalizer_org8bits = 256.0
            self.normalizer_org10bits = 1024.0
            self.normalizer_qp = 64.0
        self.patch_size = patch_size
        self.patch_info = []
        with open(jsonfile, "r") as file:
            content = file.read()
            dcontent = json.loads(content)
            if qp_filter > 0 and "suffix_qp" not in dcontent:
                sys.exit("Filtering on qp impossible: no qp data in the dataset")
            if slice_type_filter > 0 and "suffix_slicetype" not in dcontent:
                sys.exit(
                    "Filtering on slice type impossible: no slice data in the dataset"
                )
            if qp_filter > 0 or slice_type_filter > 0:
                sys.exit("todo")
            self.components.append("org_Y")
            self.components.append("org_U")
            self.components.append("org_V")
            if "suffix_sr" in dcontent:
                self.suffix["sr"] = dcontent["suffix_sr"]  
                self.components.append("scaling_ratio")  
            if "suffix_rec" in dcontent:
                self.suffix["rec"] = dcontent["suffix_rec"]
                self.components.append("rec_Y")
                self.components.append("rec_U")
                self.components.append("rec_V")
            if "suffix_rec_after_dbf" in dcontent:
                self.suffix["rec_after_dbf"] = dcontent["suffix_rec_after_dbf"]
                self.components.append("rec_after_dbf_Y")
                self.components.append("rec_after_dbf_U")
                self.components.append("rec_after_dbf_V")
            if "suffix_rec_before_dbf" in dcontent:
                self.suffix["rec_before_dbf"] = dcontent["suffix_rec_before_dbf"]
                self.components.append("rec_before_dbf_Y")
                self.components.append("rec_before_dbf_U")
                self.components.append("rec_before_dbf_V")
            if "suffix_pred" in dcontent:
                self.suffix["pred"] = dcontent["suffix_pred"]
                self.components.append("pred_Y")
                self.components.append("pred_U")
                self.components.append("pred_V")
            if "suffix_bs" in dcontent:
                self.suffix["bs"] = dcontent["suffix_bs"]
                self.components.append("bs_Y")
                self.components.append("bs_U")
                self.components.append("bs_V")
            if "suffix_partition_cu_average" in dcontent:
                self.suffix["partition_cu_average"] = dcontent[
                    "suffix_partition_cu_average"
                ]
                self.components.append("partition_cu_average_Y")
                self.components.append("partition_cu_average_U")
                self.components.append("partition_cu_average_V")
            if "suffix_qp_block" in dcontent:
                self.components.append("qp_block_Y")
                self.components.append("qp_block_U")
                self.components.append("qp_block_V")
                self.suffix["qp_block"] = dcontent["suffix_qp_block"]
            elif "suffix_qp" in dcontent:
                self.components.append("qp_slice")
                self.suffix["qp_slice"] = dcontent["suffix_qp"]
            self.components.append("qp_base")  # always here
            if "suffix_slicetype" in dcontent:
                self.components.append("slice_type")
                self.suffix["slice_type"] = dcontent["suffix_slicetype"]
            if "suffix_bpm" in dcontent:
                self.suffix["bpm"] = dcontent["suffix_bpm"]
                self.components.append("bpm_Y")
                self.components.append("bpm_U")
                self.components.append("bpm_V")
                self.components.append("ipb_Y")
                self.components.append("ipb_U")
                self.components.append("ipb_V")

            self.database = dcontent["data"]
            # create array of patches adress

        if self.generate_type == 0:
            psize = self.patch_size
            for didx in range(len(self.database)):
                d = self.database[didx]
                w = int(d["width"])
                h = int(d["height"])
                w -= w % psize
                h -= h % psize
                nb_w = int(w // psize - 2)
                nb_h = int(h // psize - 2)

                frames = range(int(d["data_count"]))
                if "_T2RA_" in d["bsname"]:
                    if int(d["original_intra_period"]) == 32:
                        frames = [2, 8, 16, 21, 28]
                    else:
                        frames = [2, 8, 16, 32, 51, 60]
                for fidx in frames:
                    for y0 in range(nb_h):
                        for x0 in range(nb_w):
                            self.patch_info.append(
                                PatchInfo(didx, fidx, 1 + x0, 1 + y0)
                            )
        else:
            for didx in range(len(self.database)):
                d = self.database[didx]
                nb_w = int(math.floor(float(d["width"]) / patch_size))
                nb_h = int(math.floor(float(d["height"]) / patch_size))
                frames = range(int(d["data_count"])) if not poc_list else poc_list
                if "poc" in d:
                    frames = d["poc"]
                    print(frames)
                for fidx in frames:
                    if fidx >= d["data_count"]:
                        sys.exit(
                            "exceed max number of frames ({})".format(d["data_count"])
                        )
                    for y0 in range(nb_h):
                        for x0 in range(nb_w):
                            self.patch_info.append(PatchInfo(didx, fidx, x0, y0))

    def nb_patches(self):
        return len(self.patch_info)

    def getPatchData(self, idx, comp, border_size=0):
        assert idx < len(self.patch_info)
        pinfo = self.patch_info[idx]
        d = self.database[pinfo.data_index]
        psize = self.patch_size
        bsize = border_size
        # print(pinfo,d)
        chroma_block = getTypeComp(comp)
        if chroma_block is None:
            raise AssertionError(
                "The second argument of getPatchData contains strings ending with '_Y' and strings ending with '_U' or '_V', which is not allowed."
            )
        w = int(d["width"])
        h = int(d["height"])
        frame_size_Y = w * h
        if chroma_block:
            psize //= 2
            bsize //= 2
            w //= 2
            h //= 2
        tsize = bsize + psize + bsize
        x0 = pinfo.patch_x0 * psize
        y0 = pinfo.patch_y0 * psize
        t = np.zeros((1, tsize, tsize, len(comp)), dtype="float32")

        for idx, c in enumerate(comp):
            assert c in self.components

            if "org" in c:
                fn = d["original_yuv"]
                off_frame = d["original_frame_skip"] + pinfo.frame_index
                if d["original_bitdepth"] == 8:  # 8bits
                    norm = self.normalizer_org8bits
                    b = "uint8"
                    nbb = 1
                else:  # 10bits
                    norm = self.normalizer_org10bits
                    b = "uint16"
                    nbb = 2
                off = off_frame * (frame_size_Y * nbb * 3 // 2)
                if c == "org_U":
                    off += frame_size_Y * nbb
                elif c == "org_V":
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                v = readData(psize, bsize, norm, fn, off, nbb, b, h, w, x0, y0)

            elif (
                "rec_after_dbf" in c
                or "rec_before_dbf" in c
                or "pred" in c
                or "partition_cu_average" in c
                or "bs" in c
                or "qp_block" in c
            ):
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix[c[:-2]])
                nbb = 2  # 16 bits data
                off = pinfo.frame_index * (frame_size_Y * nbb * 3 // 2)
                if "_U" in c:
                    off += frame_size_Y * nbb
                elif "_V" in c:
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                if "rec_after_dbf" in c or "rec_before_dbf" in c:
                    norm = self.normalizer_rec
                elif "pred" in c:
                    norm = self.normalizer_pred
                elif "bs" in c:
                    norm = self.normalizer_bs
                elif "partition_cu_average" in c:
                    norm = self.normalizer_cu_average
                elif "qp_block" in c:
                    norm = self.normalizer_qp

                v = readData(psize, bsize, norm, fn, off, nbb, "uint16", h, w, x0, y0)

            elif "ref_list_0" in c or "ref_list_1" in c:
                fn = os.path.join(
                    d["dirname"], d["basename"] + self.suffix["rec_before_dbf"]
                )
                nbb = 2  # 16 bits data
                if "ref_list_0" in c:
                    off = (pinfo.frame_index - getRefDistance(pinfo.frame_index)) * (
                        frame_size_Y * nbb * 3 // 2
                    )
                else:
                    off = (pinfo.frame_index + getRefDistance(pinfo.frame_index)) * (
                        frame_size_Y * nbb * 3 // 2
                    )
                if "_U" in c:
                    off += frame_size_Y * nbb
                elif "_V" in c:
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4

                norm = self.normalizer_rec

                v = readData(psize, bsize, norm, fn, off, nbb, "uint16", h, w, x0, y0)

            elif c == "qp_slice":
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix["qp_slice"])
                norm = self.normalizer_qp
                off = pinfo.frame_index * 4
                v = readOne(psize, bsize, norm, fn, off, "int32")

            elif c == "qp_base":
                norm = self.normalizer_qp
                f = float(d["qp_base"]) / norm
                v = np.full((tsize, tsize), f, dtype="float32")
            elif c == "slice_type":
                fn = os.path.join(
                    d["dirname"], d["basename"] + self.suffix["slice_type"]
                )
                norm = 1
                off = pinfo.frame_index * 4
                v = readOne(psize, bsize, norm, fn, off, "int32")
                v[v != 2] = self.normalizer_slice_type
                v[v == 2] = 0
                v /= self.normalizer_slice_type
            else:
                sys.exit("Unkwown component {}".format(c))
            t[0, :, :, idx] = v
        return t

    def getPatchDataInt16(self, idx, comp, border_size):
        assert idx < len(self.patch_info)
        pinfo = self.patch_info[idx]
        d = self.database[pinfo.data_index]
        psize = self.patch_size
        bsize = border_size
        # print(pinfo,d)
        w = int(d["width"])
        h = int(d["height"])
        frame_size_Y = w * h
        tsize = bsize + psize + bsize
        noLuma = not hasLuma(comp)
        psizeUV = psize // 2
        bsizeUV = bsize // 2
        wUV = w // 2
        hUV = h // 2
        if noLuma:
            psize = psizeUV
            bsize = bsizeUV
            w = wUV
            h = hUV
        x0 = pinfo.patch_x0 * psize
        y0 = pinfo.patch_y0 * psize
        x0UV = pinfo.patch_x0 * psizeUV
        y0UV = pinfo.patch_y0 * psizeUV
        t = np.zeros((1, tsize, tsize, len(comp)), dtype="int16")

        for idx, c in enumerate(comp):
            assert c in self.components, f"No {c} in {self.components}"

            if "org" in c:
                fn = d["original_yuv"]
                off_frame = d["original_frame_skip"] + pinfo.frame_index
                if d["original_bitdepth"] == 8:  # 8bits
                    norm = 4
                    b = "uint8"
                    nbb = 1
                else:  # 10bits
                    norm = 1
                    b = "uint16"
                    nbb = 2
                off = off_frame * (frame_size_Y * nbb * 3 // 2)

                if c == "org_Y":
                    cpsize = psize
                    cbsize = bsize
                    ch = h
                    cw = w
                    cx0 = x0
                    cy0 = y0
                    scale = False
                else:
                    cpsize = psizeUV
                    cbsize = bsizeUV
                    ch = hUV
                    cw = wUV
                    cx0 = x0UV
                    cy0 = y0UV
                    scale = not noLuma
                if c == "org_U":
                    off += frame_size_Y * nbb
                elif c == "org_V":
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                v = readDataInt16(
                    cpsize, cbsize, norm, fn, off, nbb, b, ch, cw, cx0, cy0, scale
                )

            elif (
                "rec_after_dbf" in c
                or "rec_before_dbf" in c
                or "pred" in c
                or "partition_cu_average" in c
                or "bs" in c
                or "bpm" in c
                or "qp_block" in c
            ):
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix[c[:-2]])
                nbb = 2  # 16 bits data
                off = pinfo.frame_index * (frame_size_Y * nbb * 3 // 2)
                if "_Y" in c:
                    cpsize = psize
                    cbsize = bsize
                    ch = h
                    cw = w
                    cx0 = x0
                    cy0 = y0
                    scale = False
                else:
                    cpsize = psizeUV
                    cbsize = bsizeUV
                    ch = hUV
                    cw = wUV
                    cx0 = x0UV
                    cy0 = y0UV
                    scale = not noLuma

                if "_U" in c:
                    off += frame_size_Y * nbb
                elif "_V" in c:
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                norm = 1
                v = readDataInt16(
                    cpsize,
                    cbsize,
                    norm,
                    fn,
                    off,
                    nbb,
                    "uint16",
                    ch,
                    cw,
                    cx0,
                    cy0,
                    scale,
                )
            elif "ipb" in c:
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix["bpm"])
                nbb = 2  # 16 bits data
                off = pinfo.frame_index * (frame_size_Y * nbb * 3 // 2)
                if "_Y" in c:
                    cpsize = psize
                    cbsize = bsize
                    ch = h
                    cw = w
                    cx0 = x0
                    cy0 = y0
                    scale = False
                else:
                    cpsize = psizeUV
                    cbsize = bsizeUV
                    ch = hUV
                    cw = wUV
                    cx0 = x0UV
                    cy0 = y0UV
                    scale = not noLuma

                if "_U" in c:
                    off += frame_size_Y * nbb
                elif "_V" in c:
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                norm = 1
                v = readDataInt16(
                    cpsize,
                    cbsize,
                    norm,
                    fn,
                    off,
                    nbb,
                    "uint16",
                    ch,
                    cw,
                    cx0,
                    cy0,
                    scale,
                )
                # First right shift to make it Ipred=0, IBC=1, uni-pred=2, bi-pred=3
                v = np.right_shift(v, 1)
                # Next add 1 everywhere we have 0 to make it Ipred/IBC = 1, uni-pred=2, bi-pred=3
                # Now subtract 1 and divide by 2 to make it Ipred/IBC=0, uni-pred=1, bi-pred=2
                v = (v == 0) + v - 1

            elif "ref_list_0" in c or "ref_list_1" in c:
                fn = os.path.join(
                    d["dirname"], d["basename"] + self.suffix["rec_before_dbf"]
                )
                nbb = 2  # 16 bits data
                if "ref_list_0" in c:
                    off = (pinfo.frame_index - getRefDistance(pinfo.frame_index)) * (
                        frame_size_Y * nbb * 3 // 2
                    )
                else:
                    off = (pinfo.frame_index + getRefDistance(pinfo.frame_index)) * (
                        frame_size_Y * nbb * 3 // 2
                    )
                if "_U" in c:
                    quit("todo")  # off += frame_size_Y * nbb
                elif "_V" in c:
                    quit(
                        "todo"
                    )  # off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                norm = 1
                v = readDataInt16(
                    psize, bsize, norm, fn, off, nbb, "uint16", h, w, x0, y0, False
                )

            elif c == "qp_slice":
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix["qp_slice"])
                norm = 1
                off = pinfo.frame_index * 4
                v = readOneInt16(psize, bsize, norm, fn, off, "int32")

            elif c == "qp_base":
                f = d["qp_base"]
                v = np.full((tsize, tsize), f, dtype="int16")

            elif c == "slice_type":
                fn = os.path.join(
                    d["dirname"], d["basename"] + self.suffix["slice_type"]
                )
                norm = 1
                off = pinfo.frame_index * 4
                v = readOneInt16(psize, bsize, norm, fn, off, "int32")
            # 新增：处理 rec_Y、rec_U、rec_V（独立的 rec.yuv 文件）
            elif c in ["rec_Y", "rec_U", "rec_V"]:
                # 1. 构建 rec 文件路径（使用 JSON 中的 suffix_rec，如 "_rec.yuv"）
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix["rec"])
                # 2. 假设 rec 文件是 16 位数据（根据实际格式调整，8 位则 nbb=1，ctype=uint8）
                nbb = 2
                ctype = "uint16"
                norm = 1  # 归一化系数（根据位深调整，8 位可用 4，10 位可用 1）
                
                # 3. 计算帧偏移（YUV420 格式，一帧包含 Y+U+V 分量）
                frame_size_Y = w * h  # Y 分量尺寸
                off = pinfo.frame_index * (frame_size_Y * nbb * 3 // 2)  # 总偏移 = 帧数 × 一帧大小
                
                # 4. 区分 Y/U/V 分量，设置各自的尺寸和偏移
                if c == "rec_Y":
                    # Y 分量：无额外偏移，尺寸与原图一致
                    cpsize = psize
                    cbsize = bsize
                    ch = h
                    cw = w
                    cx0 = x0
                    cy0 = y0
                    scale = False
                elif c == "rec_U":
                    # U 分量：偏移 = Y 分量总大小（frame_size_Y * nbb）
                    off += frame_size_Y * nbb
                    cpsize = psizeUV  # UV 尺寸是 Y 的 1/2
                    cbsize = bsizeUV
                    ch = hUV
                    cw = wUV
                    cx0 = x0UV
                    cy0 = y0UV
                    scale = not noLuma
                elif c == "rec_V":
                    # V 分量：偏移 = Y + U 分量总大小（Y + Y/2）
                    off += frame_size_Y * nbb + (frame_size_Y * nbb) // 4
                    cpsize = psizeUV
                    cbsize = bsizeUV
                    ch = hUV
                    cw = wUV
                    cx0 = x0UV
                    cy0 = y0UV
                    scale = not noLuma
                
                # 5. 读取数据并填充到 patch
                v = readDataInt16(
                    cpsize, cbsize, norm, fn, off, nbb, ctype, ch, cw, cx0, cy0, scale
                )
            # 新增：处理 scaling_ratio（从 _sr.dat 文件读取）
            elif c == "scaling_ratio":
                # 1. 构建 sr 文件路径（使用 JSON 中的 suffix_sr，如 "_sr.dat"）
                fn = os.path.join(d["dirname"], d["basename"] + self.suffix["sr"])
                # 2. 假设 scaling_ratio 是 int32 类型，每个帧占 4 字节
                off = pinfo.frame_index * 4  # 偏移 = 帧数 × 4 字节
                norm = 1  # 无需归一化，直接读取原始值
                
                # 3. 读取值并填充到整个 patch（与 qp_slice 逻辑一致）
                v = readOneInt16(psize, bsize, norm, fn, off, "int32")
            else:
                sys.exit("Unkwown component {}".format(c))
            t[0, :, :, idx] = v
        return t
