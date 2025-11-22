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

try:
    import itertools.izip as zip
except ImportError:
    pass
import errno
import functools
import numpy
import os
import PIL.Image
import pickle
import random
import re
import subprocess
import sys
import tensorflow as tf

import constants

PATH_TO_DIRECTORY_ROOT_PROJECT = "../../../"

# The three variables below define the used Visual Studio version.
VERSION_VS_MAJOR = 16
VERSION_VS_MINOR_0 = 19
VERSION_VS_MINOR_1 = 29

if sys.platform in ("win32", "cygwin"):
    PATH_TO_EXE_ENCODER_VTM_REGULAR = os.path.join(
        "bin/",
        "vs{}".format(VERSION_VS_MAJOR),
        "msvc-{0}.{1}".format(VERSION_VS_MINOR_0, VERSION_VS_MINOR_1),
        "x86_64",
        "release",
        "regular",
        "EncoderApp.exe",
    )
    PATH_TO_EXE_DECODER_VTM_REGULAR = os.path.join(
        "bin/",
        "vs{}".format(VERSION_VS_MAJOR),
        "msvc-{0}.{1}".format(VERSION_VS_MINOR_0, VERSION_VS_MINOR_1),
        "x86_64",
        "release",
        "regular",
        "DecoderApp.exe",
    )
    PATH_TO_EXE_ENCODER_VTM_NN = os.path.join(
        "bin/",
        "vs{}".format(VERSION_VS_MAJOR),
        "msvc-{0}.{1}".format(VERSION_VS_MINOR_0, VERSION_VS_MINOR_1),
        "x86_64",
        "release",
        "search",
        "EncoderApp.exe",
    )
    PATH_TO_EXE_DECODER_VTM_NN = os.path.join(
        "bin/",
        "vs{}".format(VERSION_VS_MAJOR),
        "msvc-{0}.{1}".format(VERSION_VS_MINOR_0, VERSION_VS_MINOR_1),
        "x86_64",
        "release",
        "search",
        "DecoderApp.exe",
    )
    PATH_TO_EXE_ENCODER_VTM_NN_PARTIAL = os.path.join(
        "bin/",
        "vs{}".format(VERSION_VS_MAJOR),
        "msvc-{0}.{1}".format(VERSION_VS_MINOR_0, VERSION_VS_MINOR_1),
        "x86_64",
        "release",
        "search_partial",
        "EncoderApp.exe",
    )
    PATH_TO_EXE_DECODER_VTM_NN_PARTIAL = os.path.join(
        "bin/",
        "vs{}".format(VERSION_VS_MAJOR),
        "msvc-{0}.{1}".format(VERSION_VS_MINOR_0, VERSION_VS_MINOR_1),
        "x86_64",
        "release",
        "search_partial",
        "DecoderApp.exe",
    )
else:
    PATH_TO_EXE_ENCODER_VTM_REGULAR = "bin/regular/EncoderAppStatic"
    PATH_TO_EXE_DECODER_VTM_REGULAR = "bin/regular/DecoderAppStatic"
    PATH_TO_EXE_ENCODER_VTM_NN = "bin/search/EncoderAppStatic"
    PATH_TO_EXE_DECODER_VTM_NN = "bin/search/DecoderAppStatic"
    PATH_TO_EXE_ENCODER_VTM_NN_PARTIAL = "bin/search_partial/EncoderAppStatic"
    PATH_TO_EXE_DECODER_VTM_NN_PARTIAL = "bin/search_partial/DecoderAppStatic"

DICT_DESC_FULL = {
    (4, 4): 8,
    (4, 8): 11,
    (4, 16): 22,
    (4, 32): 44,
    (8, 8): 16,
    (8, 16): 22,
    (16, 16): 64,
}


def create_dconcurrently(value_in):
    if sys.version_info[0] < 3:
        try:
            os.makedirs(value_in)
        except OSError as err:
            if err.errno != errno.EEXIST:
                raise
    else:
        os.makedirs(value_in, exist_ok=True)


def getting_specialized(input_in):
    list_0 = input_in.split(",")
    if len(list_0) != 2:
        raise argparse.ArgumentTypeError(
            "\"{}\" does not contain two strings separated by a comma.".format(input_in)
        )
    if not list_0[0]:
        raise argparse.ArgumentTypeError(
            "In \"{}\", the first string on the left side of the comma is empty.".format(
                input_in
            )
        )
    try:
        if list_0[1]:
            tuple_0 = (int(list_0[0]), list_0[1])
        else:
            tuple_0 = (int(list_0[0]),)
    except ValueError:
        raise argparse.ArgumentTypeError(
            "In \"{}\", either the string on the left side of the comma or the string on the right side of the comma cannot be converted into an integer.".format(
                input_in
            )
        )
    if tuple_0[0] < 0:
        raise argparse.ArgumentTypeError(
            "In \"{}\", the string on the left side of the comma is not a positive integer.".format(
                input_in
            )
        )
    else:
        return tuple_0


def get_individual_saved(value_in):
    if value_in > 8:
        return value_in // 2
    else:
        return value_in


def get_sizes_ind_saved(value_in):
    if value_in <= 8:
        return (value_in << 1) + 4
    else:
        return value_in << 1


def getting_right_left(line_in, string_0, string_1):
    sre_match = re.search(
        r"(?<={0})\s*[0-9]+\s*(?={1})".format(string_0, string_1), line_in
    )
    if sre_match is None:
        raise RuntimeError("Error.")
    return int(sre_match.group(0))


def getting_above_only(line_in, string_0, string_1):
    sre_match = re.search(
        r"(?<={0})\s*-?[0-9]+\s*(?={1})".format(string_0, string_1), line_in
    )
    if sre_match is None:
        raise RuntimeError("Error.")
    return int(sre_match.group(0))


def extracting_partially(line_in, string_0, string_1, nbprsd):
    pttrn = "(?<={})".format(string_0)
    for i in range(nbprsd):
        pttrn += r"\s*[0-9]+\s*"
        if i < nbprsd - 1:
            pttrn += r"\|"
    pttrn += "(?={})".format(string_1)
    sre_match = re.search(pttrn, line_in)
    if sre_match is None:
        raise RuntimeError("Error.")
    return [int(item) for item in sre_match.group(0).split("|")]


def getting_content(dim_a, dim_t, nbfr, data_type, in_form, path, nbsk):
    if data_type == numpy.uint8:
        nbbpc = 1
    elif data_type == numpy.uint16:
        nbbpc = 2
    nbbpef = dim_a * dim_t * nbbpc
    if in_form == "400":
        nb_cs = 1
    elif in_form in ("420", "444"):
        nb_cs = 3
        if in_form == "420":
            factor_00 = 2
            factor_01 = 2
        else:
            factor_00 = 1
            factor_01 = 1
        nbbpppf = (dim_a * dim_t) // (factor_00 * factor_01)
        nbbpef += 2 * nbbpppf * nbbpc
    cont_out = numpy.zeros((dim_a, dim_t, nb_cs, nbfr), dtype=data_type)
    with open(path, "rb") as file:
        if nbsk > 0:
            file.seek(nbsk * nbbpef)
        for i in range(nbfr):
            cont_out[:, :, 0, i] = numpy.reshape(
                numpy.fromfile(file, dtype=data_type, count=dim_a * dim_t),
                (dim_a, dim_t),
            )
            if in_form in ("420", "444"):
                for j in (1, 2):
                    cont_out[:, :, j, i] = numpy.repeat(
                        numpy.repeat(
                            numpy.reshape(
                                numpy.fromfile(file, dtype=data_type, count=nbbpppf),
                                (dim_a // factor_00, dim_t // factor_01),
                            ),
                            factor_00,
                            axis=0,
                        ),
                        factor_01,
                        axis=1,
                    )
    return cont_out


def change_inpre_optionally(value_in, is_changed):
    value_modf = value_in
    if is_changed:
        if value_in not in (0, 1):
            value_modf = 68 - value_in
    return value_modf


class IndexerCtx(object):
    def __init__(self, pair_height_width_after_tr, tpl_factors_used, is_changed_def):
        self.pair_height_width_after_tr = pair_height_width_after_tr
        self.tpl_factors_used = tpl_factors_used
        self.is_changed_def = is_changed_def


def find_indexer_matching(tuple_pairs_reference, pair_imposed):
    if pair_imposed in tuple_pairs_reference:
        return IndexerCtx(pair_imposed, (1, 1), False)
    if (pair_imposed[1], pair_imposed[0]) in tuple_pairs_reference:
        return IndexerCtx((pair_imposed[1], pair_imposed[0]), (1, 1), True)
    if pair_imposed in ((8, 32), (32, 8)):
        if (8, 16) in tuple_pairs_reference:
            if pair_imposed == (8, 32):
                tuple_factors_prop = (1, 2)
                is_changed_def = False
            else:
                tuple_factors_prop = (2, 1)
                is_changed_def = True
            return IndexerCtx((8, 16), tuple_factors_prop, is_changed_def)
        if (16, 8) in tuple_pairs_reference:
            if pair_imposed == (8, 32):
                tuple_factors_prop = (1, 2)
                is_changed_def = True
            else:
                tuple_factors_prop = (2, 1)
                is_changed_def = False
            return IndexerCtx((16, 8), tuple_factors_prop, is_changed_def)
    if pair_imposed in ((128, 128), (64, 64), (32, 32), (16, 32), (32, 16)):
        if (16, 16) in tuple_pairs_reference:
            return IndexerCtx(
                (16, 16), (pair_imposed[0] // 16, pair_imposed[1] // 16), False
            )
    return None


def reduce_with_data_loss(array_input_optional, tuple_factors):
    array_temporary = numpy.reshape(
        array_input_optional,
        (
            array_input_optional.shape[0],
            array_input_optional.shape[1] // tuple_factors[0],
            tuple_factors[0],
            array_input_optional.shape[2] // tuple_factors[1],
            tuple_factors[1],
            array_input_optional.shape[3],
        ),
    )
    if array_input_optional.dtype == numpy.uint64:
        array_intermediate_temporary = array_temporary
    else:
        array_intermediate_temporary = array_temporary.astype(numpy.uint64)
    array_output = (
        numpy.sum(array_intermediate_temporary, axis=(2, 4))
        + (tuple_factors[0] * tuple_factors[1]) // 2
    ) // (tuple_factors[0] * tuple_factors[1])
    if array_input_optional.dtype == numpy.uint64:
        return array_output
    else:
        return array_output.astype(array_input_optional.dtype)


class GeneratorDataPart(object):
    def __enter__(self):
        for itemm in self._dict_attributes.values():
            if os.path.isfile(itemm["path_to_tfrecord"]):
                print(
                    "[WARNING] The same training set (at the same training cycle) is being re-written to the same directory once more. If it is expected, please remove the existing files to regenerate the same training set."
                )
                raise OSError(
                    "The file at \"{}\" already exists.".format(itemm["path_to_tfrecord"])
                )
            itemm["record_writer"] = tf.io.TFRecordWriter(itemm["path_to_tfrecord"])

    def __exit__(self, exception_type, exception_value, exception_traceback):
        self._evaluate_ccs_imposed_unchanged()
        for itemm in self._dict_attributes.values():
            itemm["record_writer"].close()
            itemm["record_writer"] = None

    def __init__(self, dict_hwt, are_csts_mapgsym):
        self._dict_attributes = {}
        for pair_key_dict in dict_hwt:
            self._dict_attributes[pair_key_dict] = {"ccs_imposed_unchanged": 0}
        self._are_csts_mapgsym = are_csts_mapgsym
        for pair_key_dict, itemm in self._dict_attributes.items():
            itemm["record_writer"] = None
            itemm["ccs_recomputed"] = numpy.zeros((2, 7), dtype=numpy.int64)
            itemm["nb_imposed_unchanged"] = dict_hwt[pair_key_dict]

    def _evaluate_ccs_imposed_unchanged(self):
        for item in self._dict_attributes.values():
            item["ccs_imposed_unchanged"] = 0

    def save_ccs_for_next(self, dict_in):
        for pair_key_dict, item in dict_in.items():
            numpy.save(item, self._dict_attributes[pair_key_dict]["ccs_recomputed"])

    def set_paths_completely(self, dict_in):
        for pair_key_dict, item in dict_in.items():
            self._dict_attributes[pair_key_dict]["path_to_tfrecord"] = item

    def run_generator_data_part(self, list_primary, dict_picked):
        for dict_chr_own in list_primary:
            if "prdef" in dict_chr_own:
                if dict_chr_own["prdef"].endswith("n02105855_2933.JPEG"):
                    continue
                try:
                    image = PIL.Image.open(dict_chr_own["prdef"])
                    if image.mode != "RGB":
                        raise ValueError("Error.")
                    data_given_uint8 = numpy.asarray(image)
                    if data_given_uint8.dtype != numpy.uint8:
                        raise TypeError("Error.")
                    if data_given_uint8.ndim != 3:
                        raise ValueError("Error.")
                    if data_given_uint8.shape[2] != 3:
                        raise ValueError("Error.")
                    data_given_float64 = data_given_uint8.astype(numpy.float64)
                    out_collected_0 = numpy.round(
                        numpy.stack(
                            (
                                0.299 * data_given_float64[:, :, 0]
                                + 0.587 * data_given_float64[:, :, 1]
                                + 0.114 * data_given_float64[:, :, 2],
                                128.0
                                - (0.299 / 1.772) * data_given_float64[:, :, 0]
                                - (0.587 / 1.772) * data_given_float64[:, :, 1]
                                + (0.886 / 1.772) * data_given_float64[:, :, 2],
                                128.0
                                + (0.701 / 1.402) * data_given_float64[:, :, 0]
                                - (0.587 / 1.402) * data_given_float64[:, :, 1]
                                - (0.114 / 1.402) * data_given_float64[:, :, 2],
                            ),
                            axis=2,
                        ).clip(min=0.0, max=float((1 << 8) - 1))
                    ).astype(numpy.uint8)
                except (TypeError, ValueError):
                    continue
                if dict_chr_own["is_expanded_v"] or dict_chr_own["is_expanded_h"]:
                    list_axis = []
                    if dict_chr_own["is_expanded_h"]:
                        list_axis.append(0)
                    if dict_chr_own["is_expanded_v"]:
                        list_axis.append(1)
                    out_collected_1 = numpy.flip(out_collected_0, axis=tuple(list_axis))
                    del list_axis
                else:
                    out_collected_1 = out_collected_0
                out_collected_2 = 4 * out_collected_1.astype(numpy.uint16)
                dict_input = {
                    "data_add_basic": out_collected_2[
                        0 : 8 * (out_collected_2.shape[0] // 8),
                        0 : 8 * (out_collected_2.shape[1] // 8),
                        :,
                    ]
                }
            else:
                dict_input = dict_chr_own.copy()
            if "data_add_basic" in dict_input:
                are_orgf_definitely = (False, False)
            else:
                are_orgf_definitely = (
                    dict_input["data_ordered_0"],
                    dict_input["data_ordered_1"],
                )
            if "data_add_basic" in dict_input:
                (height_video, width_video, nb_channels) = dict_input[
                    "data_add_basic"
                ].shape
                if dict_input["data_add_basic"].dtype == numpy.uint8:
                    input_bit_depth = 8
                elif dict_input["data_add_basic"].dtype == numpy.uint16:
                    input_bit_depth = 10
                if nb_channels == 1:
                    input_chroma_format = "400"
                elif nb_channels == 3:
                    input_chroma_format = "420"
                nb_frames = 1
                nb_fixed = 0
                pcetx = ""
                rpr_scaling_ratio = None
            else:
                dict_desc = {}
                with open(dict_input["pdetx"], "r") as file:
                    for line_0 in file:
                        if line_0.isspace() or line_0.startswith("#"):
                            continue
                        dict_desc[line_0.split(":")[0].strip()] = int(
                            line_0.split(":")[1]
                        )
                height_video = dict_desc["SourceHeight"]
                width_video = dict_desc["SourceWidth"]
                input_bit_depth = dict_desc["InputBitDepth"]
                input_chroma_format = str(dict_desc["InputChromaFormat"])
                nb_frames = 1
                del dict_desc
                nb_fixed = dict_input["nb_fixed"]
                pcetx = dict_input["pcetx"]
                rpr_scaling_ratio = dict_input["rpr_scaling_ratio"]
            if os.path.isfile(dict_picked["path_to_bitstream"]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["path_to_bitstream"]
                    )
                )
            if os.path.isfile(dict_picked["path_provided_0"]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["path_provided_0"]
                    )
                )
            if os.path.isfile(dict_picked["path_provided_1"]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["path_provided_1"]
                    )
                )
            if os.path.isfile(dict_picked["path_provided_2"]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["path_provided_2"]
                    )
                )
            if os.path.isfile(dict_picked["tuple_reference_writing"][0]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["tuple_reference_writing"][0]
                    )
                )
            if os.path.isfile(dict_picked["tuple_reference_writing"][1]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["tuple_reference_writing"][1]
                    )
                )
            if os.path.isfile(dict_picked["tuple_reference_writing"][2]):
                raise OSError(
                    "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                        dict_picked["tuple_reference_writing"][2]
                    )
                )
            if "data_add_basic" in dict_input:
                if os.path.isfile(dict_chr_own["pbfe"]):
                    raise OSError(
                        "The file at \"{}\" already exists. This file is a temporary file. It is supposed to be automatically suppressed after the decoding completion. Did the VTM-11-NNVC encoder/decoder crash? Please remove this file manually.".format(
                            dict_chr_own["pbfe"]
                        )
                    )
                with open(dict_chr_own["pbfe"], "xb") as file:
                    dict_input["data_add_basic"][:, :, 0].flatten().tofile(file)
                    if input_chroma_format == "420":
                        dict_input["data_add_basic"][::2, ::2, 1].flatten().tofile(file)
                        dict_input["data_add_basic"][::2, ::2, 2].flatten().tofile(file)
                    elif input_chroma_format == "444":
                        dict_input["data_add_basic"][:, :, 1].flatten().tofile(file)
                        dict_input["data_add_basic"][:, :, 2].flatten().tofile(file)
            qp_used = numpy.random.choice(dict_picked["qps_int"]).item()
            if rpr_scaling_ratio is not None:
                qp_used -= 5

            # The in-loop filters and LMCS are deactivated.
            args_encoding = [
                dict_picked["path_to_exe_encoder"],
                "-c",
                dict_picked["path_to_cfg"],
                "-i",
                dict_chr_own["pbfe"],
                "-b",
                dict_picked["path_to_bitstream"],
                "-wdt",
                str(width_video),
                "-hgt",
                str(height_video),
                "--InputBitDepth={}".format(input_bit_depth),
                "--OutputBitDepth={}".format(input_bit_depth),
                "--InputChromaFormat={}".format(input_chroma_format),
                "--SEIDecodedPictureHash=1",
                "--UpscaledOutput=0",
                "--ReconFile=",
                "--FramesToBeEncoded={}".format(nb_frames),
                "--FrameSkip={}".format(nb_fixed),
                "--QP={}".format(qp_used),
                "--DeblockingFilterDisable=1",
                "--ISP=0",
                "--SAO=0",
                "--ALF=0",
                "--CCALF=0",
                "--LMCSEnable=0",
                "--NnlfOption=0",
            ]
            if dict_picked["descr_stacked_up"]:
                args_encoding.append(
                    "--DescriptionPairHeightWidthPathToGraphOutput={}".format(
                        dict_picked["descr_stacked_up"]
                    )
                )
                args_encoding.append("--PrefixAbsolutePathsToGraphsOutput=")
                args_encoding.append("--NnIntraPred=1")
            else:
                args_encoding.append("--NnIntraPred=0")
            if pcetx:
                args_encoding += ["-c", pcetx]
            else:
                args_encoding.append("--FrameRate=25")
            if dict_picked["path_provided_0"]:
                args_encoding.append(
                    "--PathToQuadtreeRecords={}".format(dict_picked["path_provided_0"])
                )
            if self._are_csts_mapgsym:
                args_encoding.append("--AreCostsWritten=1")
            if are_orgf_definitely[0]:
                args_encoding.append("--AreOriginalFv=1")
            if are_orgf_definitely[1]:
                args_encoding.append("--AreOriginalFh=1")
            del are_orgf_definitely
            args_decoding = [
                dict_picked["path_to_exe_decoder"],
                "-b",
                dict_picked["path_to_bitstream"],
                "-o",
                dict_picked["path_provided_2"],
                "--OutputBitDepth={}".format(input_bit_depth),
                "--UpscaledOutput=0",
            ]
            if dict_picked["descr_stacked_up"]:
                args_decoding.append(
                    "--DescriptionPairHeightWidthPathToGraphOutput={}".format(
                        dict_picked["descr_stacked_up"]
                    )
                )
                args_decoding.append("--PrefixAbsolutePathsToGraphsOutput=")
            if dict_picked["path_provided_1"]:
                args_decoding.append(
                    "--PathToQuadtreeRecords={}".format(dict_picked["path_provided_1"])
                )
            if self._are_csts_mapgsym:
                args_decoding.append("--AreCostsWritten=1")
            args_encoding.append(
                "--PathToFileLOriginal={}".format(
                    dict_picked["tuple_reference_writing"][0]
                )
            )
            args_encoding.append(
                "--PathToFileLReconstructed={}".format(
                    dict_picked["tuple_reference_writing"][1]
                )
            )
            args_decoding.append(
                "--PathToFileLDecoded={}".format(
                    dict_picked["tuple_reference_writing"][2]
                )
            )
            if rpr_scaling_ratio is not None:
                if rpr_scaling_ratio != 2 and rpr_scaling_ratio != 3:
                    raise ValueError(
                        "`rpr_scaling_ratio` is not None and `rpr_scaling_ratio` does not belong to {2, 3}."
                    )
                if height_video % 8 * rpr_scaling_ratio != 0:
                    raise ValueError(
                        "`rpr_scaling_ratio` is not None and `height_video` is not divisible by 8*`rpr_scaling_ratio`."
                    )
                if width_video % 8 * rpr_scaling_ratio != 0:
                    raise ValueError(
                        "`rpr_scaling_ratio` is not None and `width_video` is not divisible by 8*`rpr_scaling_ratio`."
                    )
                args_encoding.append("--ScalingRatioHor={}".format(rpr_scaling_ratio))
                args_encoding.append("--ScalingRatioVer={}".format(rpr_scaling_ratio))
            subprocess.check_call(args_encoding, stdout=None, shell=False)
            subprocess.check_call(args_decoding, stdout=None, shell=False)
            del args_encoding
            del args_decoding
            if "data_add_basic" in dict_input:
                os.remove(dict_chr_own["pbfe"])
            os.remove(dict_picked["path_to_bitstream"])
            if rpr_scaling_ratio is None:
                height_video_used = height_video
                width_video_used = width_video
            else:
                height_video_used = height_video // rpr_scaling_ratio
                width_video_used = width_video // rpr_scaling_ratio
            outs_intims = (
                numpy.squeeze(
                    getting_content(
                        height_video_used,
                        width_video_used,
                        1,
                        numpy.uint16,
                        input_chroma_format,
                        dict_picked["tuple_reference_writing"][0],
                        0,
                    ),
                    axis=3,
                ),
                numpy.squeeze(
                    getting_content(
                        height_video_used,
                        width_video_used,
                        1,
                        numpy.uint16,
                        input_chroma_format,
                        dict_picked["tuple_reference_writing"][1],
                        0,
                    ),
                    axis=3,
                ),
                numpy.squeeze(
                    getting_content(
                        height_video_used,
                        width_video_used,
                        1,
                        numpy.uint16,
                        input_chroma_format,
                        dict_picked["tuple_reference_writing"][2],
                        0,
                    ),
                    axis=3,
                ),
            )
            del height_video_used
            del width_video_used
            os.remove(dict_picked["tuple_reference_writing"][0])
            os.remove(dict_picked["tuple_reference_writing"][1])
            os.remove(dict_picked["tuple_reference_writing"][2])
            os.remove(dict_picked["path_provided_2"])
            numpy.testing.assert_equal(
                outs_intims[1], outs_intims[2], err_msg="Unexpected"
            )
            ch_single_or_pair_given = numpy.concatenate(
                (outs_intims[0][:, :, 0:1], outs_intims[2][:, :, 0:1]), axis=2
            )
            del outs_intims
            is_r0 = False
            is_r1 = False
            list_3 = []
            with open(dict_picked["path_provided_0"], "r") as file_0, open(
                dict_picked["path_provided_1"], "r"
            ) as file_1:
                for line_0, line_1 in zip(file_0, file_1):
                    if not is_r0:
                        if (
                            line_0.find("GOP of index 0 - Frame of index 0 - Beginning")
                            == -1
                            or line_1.find(
                                "GOP of index 0 - Frame of index 0 - Beginning"
                            )
                            == -1
                        ):
                            raise RuntimeError("Error.")
                        is_r0 = True
                        continue
                    if line_0.find("GOP of index 0 - Frame of index 0 - End") != -1:
                        if line_1.find("GOP of index 0 - Frame of index 0 - End") == -1:
                            raise RuntimeError("Error.")
                        is_r1 = True
                        break
                    if line_0.isspace() and line_1.isspace():
                        continue
                    if getting_right_left(line_0, "channel index", ";") == 0:
                        list_0 = (
                            re.search(
                                r"(?<=block size)\s*[0-9]+\s*x\s*[0-9]+\s*(?=;)", line_0
                            )
                            .group(0)
                            .split("x")
                        )
                        list_1 = (
                            re.search(
                                r"(?<=block position \()\s*[0-9]+\s*,\s*[0-9]+\s*(?=\)\s*;)",
                                line_0,
                            )
                            .group(0)
                            .split(",")
                        )
                        list_2 = extracting_partially(
                            line_0, "intra prediction SATDs regular", ";", 6
                        )
                        try:
                            is_ok = True
                            dpnn = getting_right_left(
                                line_0, "intra prediction SATD PNN", ";"
                            )
                        except RuntimeError:
                            is_ok = False
                        else:
                            list_2.append(dpnn)
                        dict_chr = {
                            "base_without_extra": numpy.array(
                                [
                                    int(list_0[1]),
                                    int(list_0[0]),
                                    int(list_1[1]),
                                    int(list_1[0]),
                                    getting_right_left(
                                        line_0, "intra prediction mode index", ";"
                                    ),
                                    getting_right_left(
                                        line_0,
                                        "depth of the TB relatively to its CB",
                                        ";",
                                    ),
                                    getting_right_left(
                                        line_0,
                                        "flag of splitting the CB into 4 PBs",
                                        ";",
                                    ),
                                ],
                                dtype=numpy.uint32,
                            ),
                            "mip_flag": getting_right_left(line_0, "MIP flag", ";"),
                            "idb_measuring": numpy.array(
                                extracting_partially(
                                    line_0, "indices best modes SATDs regular", ";", 6
                                ),
                                dtype=numpy.uint8,
                            ),
                            "dist_selected": numpy.array(list_2, dtype=numpy.uint64),
                            "msk_chosen": numpy.array(
                                [
                                    getting_above_only(line_1, "width mask above", ";"),
                                    getting_above_only(line_1, "height mask left", ";"),
                                ],
                                dtype=numpy.int32,
                            ),
                        }
                        if is_ok:
                            dict_chr["extra_init"] = numpy.array(
                                [
                                    float(item)
                                    for item in re.search(
                                        r"(?<=measures of discrepancies PNN \()\s*\s*[0-9]+\.?[0-9]*\s*(e[+\-][0-9]+)?\s*\s*,\s*[+\-]?\s*[0-9]+\.?[0-9]*\s*(e[+\-][0-9]+)?\s*\s*(?=\);)",
                                        line_0,
                                    )
                                    .group(0)
                                    .split(",")
                                ],
                                dtype=numpy.float64,
                            )
                        if self._are_csts_mapgsym:
                            pttrn = "(?<=costs mapping)"
                            for i in range(14):
                                pttrn += r"\s*[0-9]+\.?[0-9]*\s*(e[+\-][0-9]+)?\s*"
                                if i < 13:
                                    pttrn += r"\|"
                            pttrn += "(?=;)"
                            srematch = re.search(pttrn, line_0)
                            if srematch is None:
                                list_0 = []
                            else:
                                list_0 = [
                                    float(item) for item in srematch.group(0).split("|")
                                ]
                            dict_chr["costs_found_finally"] = numpy.array(
                                list_0, dtype=numpy.float64
                            )
                        list_3.append(dict_chr)
            if not is_r1:
                raise RuntimeError("Error.")
            del is_r0
            del is_r1
            list_0 = []
            for dict_chr in list_3:
                chrc = dict_chr["base_without_extra"]
                if (
                    find_indexer_matching(
                        ((4, 4), (4, 8), (4, 16), (4, 32), (8, 8), (8, 16), (16, 16)),
                        (chrc[0].item(), chrc[1].item()),
                    )
                    is not None
                ):
                    if (chrc[0].item() <= 8 or chrc[1].item() <= 8) and chrc[
                        0
                    ].item() * chrc[1].item() < 256:
                        tpllines = (
                            min(chrc[0].item(), chrc[1].item()),
                            min(chrc[0].item(), chrc[1].item()),
                        )
                    else:
                        tpllines = (
                            get_individual_saved(chrc[0].item()),
                            get_individual_saved(chrc[1].item()),
                        )
                    tplctx = (
                        get_sizes_ind_saved(chrc[0].item()),
                        get_sizes_ind_saved(chrc[1].item()),
                    )
                    if (
                        chrc[2].item() >= tpllines[0]
                        and chrc[3].item() >= tpllines[1]
                        and chrc[2].item() + tplctx[0]
                        <= ch_single_or_pair_given.shape[0]
                        and chrc[3].item() + tplctx[1]
                        <= ch_single_or_pair_given.shape[1]
                    ):
                        list_0.append(dict_chr)
            random.shuffle(list_0)
            self._evaluate_ccs_imposed_unchanged()
            for dict_chr in list_0:
                if "costs_found_finally" in dict_chr:
                    if dict_chr["costs_found_finally"].size != 0:
                        costs_found_finally = numpy.expand_dims(
                            dict_chr["costs_found_finally"].astype(numpy.float32),
                            axis=0,
                        )
                    else:
                        continue
                else:
                    costs_found_finally = None
                pair_key_dict = (
                    dict_chr["base_without_extra"][0].item(),
                    dict_chr["base_without_extra"][1].item(),
                )
                transfos = find_indexer_matching(
                    ((4, 4), (4, 8), (4, 16), (4, 32), (8, 8), (8, 16), (16, 16)),
                    pair_key_dict,
                )
                if transfos.pair_height_width_after_tr in self._dict_attributes:
                    if (
                        self._dict_attributes[transfos.pair_height_width_after_tr][
                            "ccs_imposed_unchanged"
                        ]
                        < self._dict_attributes[transfos.pair_height_width_after_tr][
                            "nb_imposed_unchanged"
                        ]
                    ):
                        is_authorized = dict_chr["base_without_extra"][
                            5
                        ].item() != 0 and not (
                            dict_chr["base_without_extra"][6].item() != 0
                        )
                        if "extra_init" in dict_chr:
                            if is_authorized:
                                is_not_finalized = (
                                    dict_chr["base_without_extra"][4].item() == 71
                                )
                            else:
                                is_not_finalized = (
                                    dict_chr["dist_selected"][-1].item()
                                    < 1.05 * dict_chr["dist_selected"][4].item()
                                    + DICT_DESC_FULL[
                                        transfos.pair_height_width_after_tr
                                    ]
                                    and dict_chr["extra_init"][0].item() > 0.6
                                    and dict_chr["extra_init"][1].item() > 0.6
                                )
                        else:
                            is_not_finalized = not is_authorized
                        if is_not_finalized:
                            if (
                                pair_key_dict[0] <= 8 or pair_key_dict[1] <= 8
                            ) and pair_key_dict[0] * pair_key_dict[1] < 256:
                                lines_pairing = (
                                    min(pair_key_dict[0], pair_key_dict[1]),
                                    min(pair_key_dict[0], pair_key_dict[1]),
                                )
                            else:
                                lines_pairing = (
                                    get_individual_saved(pair_key_dict[0]),
                                    get_individual_saved(pair_key_dict[1]),
                                )
                            sizes_pairing = (
                                get_sizes_ind_saved(pair_key_dict[0]),
                                get_sizes_ind_saved(pair_key_dict[1]),
                            )
                            row_1sts = (
                                dict_chr["base_without_extra"][2:3] - lines_pairing[0]
                            )
                            col_1sts = (
                                dict_chr["base_without_extra"][3:4] - lines_pairing[1]
                            )
                            dict_transfos = {
                                "tpl_wh_used": tuple(dict_chr["msk_chosen"]),
                                "tpl_factors_used": transfos.tpl_factors_used,
                                "is_changed_def": transfos.is_changed_def,
                            }
                            if (
                                "idb_measuring" in dict_chr
                                and "dist_selected" in dict_chr
                            ):
                                tuple_iind_unchanged = (
                                    numpy.expand_dims(
                                        dict_chr["idb_measuring"], axis=0
                                    ),
                                    numpy.expand_dims(
                                        dict_chr["dist_selected"], axis=0
                                    ),
                                )
                            elif (
                                "idb_measuring" not in dict_chr
                                and "dist_selected" not in dict_chr
                            ):
                                tuple_iind_unchanged = None
                            portsa_uint8or16 = numpy.zeros(
                                (
                                    row_1sts.size,
                                    lines_pairing[0],
                                    lines_pairing[1] + sizes_pairing[1],
                                    1,
                                ),
                                dtype=ch_single_or_pair_given.dtype,
                            )
                            portsl_uint8or16 = numpy.zeros(
                                (row_1sts.size, sizes_pairing[0], lines_pairing[1], 1),
                                dtype=ch_single_or_pair_given.dtype,
                            )
                            targs_uint8or16 = numpy.zeros(
                                (row_1sts.size, pair_key_dict[0], pair_key_dict[1], 1),
                                dtype=ch_single_or_pair_given.dtype,
                            )
                            for i in range(row_1sts.size):
                                idxx = ch_single_or_pair_given.shape[2] - 1
                                portsa_uint8or16[i] = ch_single_or_pair_given[
                                    row_1sts[i].item() : row_1sts[i].item()
                                    + lines_pairing[0],
                                    col_1sts[i].item() : col_1sts[i].item()
                                    + lines_pairing[1]
                                    + sizes_pairing[1],
                                    idxx : idxx + 1,
                                ]
                                portsl_uint8or16[i] = ch_single_or_pair_given[
                                    row_1sts[i].item()
                                    + lines_pairing[0] : row_1sts[i].item()
                                    + lines_pairing[0]
                                    + sizes_pairing[0],
                                    col_1sts[i].item() : col_1sts[i].item()
                                    + lines_pairing[1],
                                    idxx : idxx + 1,
                                ]
                                targs_uint8or16[i] = ch_single_or_pair_given[
                                    row_1sts[i].item()
                                    + lines_pairing[0] : row_1sts[i].item()
                                    + lines_pairing[0]
                                    + pair_key_dict[0],
                                    col_1sts[i].item()
                                    + lines_pairing[1] : col_1sts[i].item()
                                    + lines_pairing[1]
                                    + pair_key_dict[1],
                                    0:1,
                                ]
                            if dict_transfos is None:
                                intermediate_a = portsa_uint8or16
                                intermediate_l = portsl_uint8or16
                                intermediate_t = targs_uint8or16
                                tuple_mann = None
                            else:
                                tuple_portions_dwd = (
                                    reduce_with_data_loss(
                                        portsa_uint8or16,
                                        dict_transfos["tpl_factors_used"],
                                    ),
                                    reduce_with_data_loss(
                                        portsl_uint8or16,
                                        dict_transfos["tpl_factors_used"],
                                    ),
                                )
                                if dict_transfos["is_changed_def"]:
                                    intermediate_a = numpy.concatenate(
                                        (
                                            numpy.transpose(
                                                tuple_portions_dwd[0][
                                                    :,
                                                    :,
                                                    0 : tuple_portions_dwd[1].shape[2],
                                                    :,
                                                ],
                                                axes=(0, 2, 1, 3),
                                            ),
                                            numpy.transpose(
                                                tuple_portions_dwd[1], axes=(0, 2, 1, 3)
                                            ),
                                        ),
                                        axis=2,
                                    )
                                    intermediate_l = numpy.transpose(
                                        tuple_portions_dwd[0][
                                            :, :, tuple_portions_dwd[1].shape[2] :, :
                                        ],
                                        axes=(0, 2, 1, 3),
                                    )
                                    intermediate_t = numpy.transpose(
                                        reduce_with_data_loss(
                                            targs_uint8or16,
                                            dict_transfos["tpl_factors_used"],
                                        ),
                                        axes=(0, 2, 1, 3),
                                    )
                                    tuple_mann = (
                                        dict_transfos["tpl_wh_used"][1]
                                        // dict_transfos["tpl_factors_used"][0],
                                        dict_transfos["tpl_wh_used"][0]
                                        // dict_transfos["tpl_factors_used"][1],
                                    )
                                else:
                                    (
                                        intermediate_a,
                                        intermediate_l,
                                    ) = tuple_portions_dwd
                                    intermediate_t = reduce_with_data_loss(
                                        targs_uint8or16,
                                        dict_transfos["tpl_factors_used"],
                                    )
                                    tuple_mann = (
                                        dict_transfos["tpl_wh_used"][0]
                                        // dict_transfos["tpl_factors_used"][1],
                                        dict_transfos["tpl_wh_used"][1]
                                        // dict_transfos["tpl_factors_used"][0],
                                    )
                            if costs_found_finally is None:
                                csts_mapgsym = None
                            else:
                                arrtempin = numpy.reshape(
                                    costs_found_finally,
                                    (costs_found_finally.shape[0], 2, 7),
                                )
                                if dict_transfos["is_changed_def"]:
                                    arrtempinin = arrtempin.copy()
                                    arrtempinin[..., 1:] = numpy.flip(
                                        arrtempin[..., 1:], axis=-1
                                    )
                                else:
                                    arrtempinin = arrtempin
                                csts_mapgsym = numpy.reshape(
                                    arrtempinin, (costs_found_finally.shape[0], -1)
                                )
                            if tuple_iind_unchanged is None:
                                tpl_indices_distmssym = None
                            else:
                                tpl_indices_distmssym = (
                                    numpy.reshape(
                                        numpy.array(
                                            list(
                                                map(
                                                    functools.partial(
                                                        change_inpre_optionally,
                                                        is_changed=dict_transfos[
                                                            "is_changed_def"
                                                        ],
                                                    ),
                                                    tuple_iind_unchanged[0].flatten(),
                                                )
                                            ),
                                            dtype=tuple_iind_unchanged[0].dtype,
                                        ),
                                        tuple_iind_unchanged[0].shape,
                                    ),
                                    tuple_iind_unchanged[1],
                                )
                            if intermediate_a.dtype == numpy.uint8:
                                intermediate_aa = 4 * intermediate_a.astype(
                                    numpy.uint16
                                )
                                intermediate_ll = 4 * intermediate_l.astype(
                                    numpy.uint16
                                )
                                targs_fin = 4 * intermediate_t.astype(numpy.uint16)
                            elif intermediate_a.dtype == numpy.uint16:
                                intermediate_aa = intermediate_a
                                intermediate_ll = intermediate_l
                                targs_fin = intermediate_t
                            width_mareg = max(
                                0,
                                -intermediate_aa.shape[2]
                                + intermediate_ll.shape[2]
                                + 2 * targs_fin.shape[2]
                                + tuple_mann[0],
                            )
                            height_mareg = max(
                                0,
                                -intermediate_ll.shape[1]
                                + 2 * targs_fin.shape[1]
                                + tuple_mann[1],
                            )
                            above_substs = numpy.squeeze(
                                intermediate_aa[
                                    :,
                                    intermediate_aa.shape[1] - 1,
                                    intermediate_ll.shape[2]
                                    - 1 : intermediate_ll.shape[2]
                                    + 2 * targs_fin.shape[2],
                                    :,
                                ],
                                axis=2,
                            )
                            left_substs = numpy.squeeze(
                                intermediate_ll[
                                    :,
                                    0 : 2 * targs_fin.shape[1],
                                    intermediate_ll.shape[2] - 1,
                                    :,
                                ],
                                axis=2,
                            )
                            if width_mareg:
                                above_substs[
                                    ..., above_substs.shape[-1] - width_mareg :
                                ] = numpy.expand_dims(
                                    above_substs[
                                        ..., above_substs.shape[-1] - width_mareg - 1
                                    ],
                                    axis=above_substs.ndim - 1,
                                )
                            if height_mareg:
                                left_substs[
                                    ..., left_substs.shape[-1] - height_mareg :
                                ] = numpy.expand_dims(
                                    left_substs[
                                        ..., left_substs.shape[-1] - height_mareg - 1
                                    ],
                                    axis=left_substs.ndim - 1,
                                )
                            portsa_int16 = intermediate_aa.astype(numpy.int16)
                            portsl_int16 = intermediate_ll.astype(numpy.int16)
                            unnb_pixels = portsa_int16.shape[1] * (
                                portsa_int16.shape[2] - tuple_mann[0]
                            ) + portsl_int16.shape[2] * (
                                portsl_int16.shape[1] - tuple_mann[1]
                            )
                            mctxts = (
                                (
                                    numpy.sum(
                                        numpy.squeeze(
                                            portsa_int16[
                                                :,
                                                :,
                                                0 : portsa_int16.shape[2]
                                                - tuple_mann[0],
                                                :,
                                            ],
                                            axis=3,
                                        ),
                                        axis=(1, 2),
                                        dtype=numpy.int32,
                                    )
                                    + numpy.sum(
                                        numpy.squeeze(
                                            portsl_int16[
                                                :,
                                                0 : portsl_int16.shape[1]
                                                - tuple_mann[1],
                                                :,
                                                :,
                                            ],
                                            axis=3,
                                        ),
                                        axis=(1, 2),
                                        dtype=numpy.int32,
                                    )
                                    + unnb_pixels // 2
                                )
                                // unnb_pixels
                            ).astype(numpy.int16)
                            portsa_int16 -= numpy.reshape(
                                mctxts, (mctxts.size, 1, 1, 1)
                            )
                            portsl_int16 -= numpy.reshape(
                                mctxts, (mctxts.size, 1, 1, 1)
                            )
                            portsa_int16[
                                :, :, portsa_int16.shape[2] - tuple_mann[0] :, :
                            ] = 0
                            portsl_int16[
                                :, portsl_int16.shape[1] - tuple_mann[1] :, :, :
                            ] = 0
                            for i in range(targs_fin.shape[0]):
                                if csts_mapgsym is None:
                                    csts_mapg = None
                                else:
                                    csts_mapg = csts_mapgsym[i]
                                if tpl_indices_distmssym is None:
                                    tpl_indices_distms = None
                                else:
                                    tpl_indices_distms = (
                                        tpl_indices_distmssym[0][i],
                                        tpl_indices_distmssym[1][i],
                                    )
                                feature = {
                                    "data_written_0": tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[portsa_int16[i].tobytes()]
                                        )
                                    ),
                                    "data_written_1": tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[portsl_int16[i].tobytes()]
                                        )
                                    ),
                                    "data_written_2": tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[targs_fin[i].tobytes()]
                                        )
                                    ),
                                    "data_written_3": tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[mctxts[i].tobytes()]
                                        )
                                    ),
                                    "data_written_4": tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[above_substs[i].tobytes()]
                                        )
                                    ),
                                    "data_written_5": tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[left_substs[i].tobytes()]
                                        )
                                    ),
                                }
                                if csts_mapg is not None:
                                    feature["data_written_6"] = tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[csts_mapg.tobytes()]
                                        )
                                    )
                                if tpl_indices_distms is not None:
                                    feature["data_written_7"] = tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[tpl_indices_distms[0].tobytes()]
                                        )
                                    )
                                    feature["data_written_8"] = tf.train.Feature(
                                        bytes_list=tf.train.BytesList(
                                            value=[
                                                (
                                                    tpl_indices_distms[1].astype(
                                                        numpy.int64
                                                    )
                                                ).tobytes()
                                            ]
                                        )
                                    )
                                self._dict_attributes[
                                    transfos.pair_height_width_after_tr
                                ]["record_writer"].write(
                                    tf.train.Example(
                                        features=tf.train.Features(feature=feature)
                                    ).SerializeToString()
                                )
                            if costs_found_finally is not None:
                                arrtempin = numpy.reshape(
                                    costs_found_finally,
                                    (costs_found_finally.shape[0], 2, 7),
                                )
                                if transfos.is_changed_def:
                                    arrtempinin = arrtempin.copy()
                                    arrtempinin[..., 1:] = numpy.flip(
                                        arrtempin[..., 1:], axis=-1
                                    )
                                else:
                                    arrtempinin = arrtempin
                                diffusers_temp = numpy.argmin(arrtempinin, axis=2)
                                for i in range(diffusers_temp.shape[0]):
                                    for j in range(diffusers_temp.shape[1]):
                                        self._dict_attributes[
                                            transfos.pair_height_width_after_tr
                                        ]["ccs_recomputed"][
                                            j, diffusers_temp[i, j].item()
                                        ] += 1
                            self._dict_attributes[transfos.pair_height_width_after_tr][
                                "ccs_imposed_unchanged"
                            ] += 1
            os.remove(dict_picked["path_provided_0"])
            os.remove(dict_picked["path_provided_1"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Creates a training set.")
    parser.add_argument(
        "path_to_directory_sets_training",
        help="path to the directory containing the different training sets",
    )
    parser.add_argument(
        "tuple_index_cycle_tag_sparsity",
        help="index of the training cycle and tag characterizing the sparsity constraints on the weights of the neural network",
        type=getting_specialized,
    )
    parser.add_argument(
        "index_job",
        help="index of the job creating a portion of the training set",
        type=int,
    )
    parser.add_argument(
        "--are_costs_parsed",
        help="if given, the costs are parsed",
        action="store_true",
        default=False,
    )
    parser.add_argument(
        "--is_dry_run",
        help="if given, \"dry-run\" is activated. \"dry-run\" enables to run quickly the entire training of the neural network-based intra prediction mode on very little data, for the purpose of forecasting grid issues",
        action="store_true",
        default=False,
    )
    parser.add_argument(
        "--is_partial",
        help="if given, the partial re-training of the neural network-based intra prediction mode from the training cycle of index 2 is done",
        action="store_true",
        default=False,
    )
    args = parser.parse_args()
    if args.is_dry_run and args.is_partial:
        raise ValueError("`args.is_dry_run` is True and `args.is_partial` is True.")
    index_cycle = args.tuple_index_cycle_tag_sparsity[0]
    if args.is_partial and index_cycle != 2:
        raise ValueError("`args.is_partial` is True and `index_cycle` is not equal to 2.")
    if not index_cycle:
        if len(args.tuple_index_cycle_tag_sparsity) != 1:
            raise ValueError(
                "`args.tuple_index_cycle_tag_sparsity[0]` is equal to 0 and `len(tuple_index_cycle_tag_sparsity)` is not equal to 1."
            )
    tag_training_set = "partitioning_{}_reconstruction_vtm".format(index_cycle)
    if args.are_costs_parsed:
        tag_training_set += "_ttm"
    tag_suffix_job = os.path.join(tag_training_set, "job_{}".format(args.index_job))
    path_to_directory_temp = os.path.join("results/temporary/", tag_suffix_job)
    create_dconcurrently(path_to_directory_temp)
    if index_cycle:
        if args.is_partial:
            path_to_exe_encoder = PATH_TO_EXE_ENCODER_VTM_NN_PARTIAL
            path_to_exe_decoder = PATH_TO_EXE_DECODER_VTM_NN_PARTIAL
        else:
            path_to_exe_encoder = PATH_TO_EXE_ENCODER_VTM_NN
            path_to_exe_decoder = PATH_TO_EXE_DECODER_VTM_NN
    else:
        path_to_exe_encoder = PATH_TO_EXE_ENCODER_VTM_REGULAR
        path_to_exe_decoder = PATH_TO_EXE_DECODER_VTM_REGULAR
    if index_cycle:
        if args.is_partial:
            dfout = ""
            for i, pair_hw in enumerate(
                ((4, 4), (4, 8), (4, 16), (4, 32), (8, 8), (8, 16), (16, 16))
            ):
                dfout += "{0},{1},".format(pair_hw[0], pair_hw[1])
                dfout += os.path.join(
                    PATH_TO_DIRECTORY_ROOT_PROJECT,
                    "models/intra/",
                    "graph_output_{0}_{1}_int16.sadl".format(pair_hw[0], pair_hw[1]),
                )
                if i != 6:
                    dfout += ";"
        else:
            tag_sf = os.path.join(
                "partitioning_{}_reconstruction_vtm".format(index_cycle - 1),
                args.tuple_index_cycle_tag_sparsity[1],
                "float",
                "graph_output.pb",
            )
            dfout = ""
            for i, pair_hw in enumerate(
                ((4, 4), (4, 8), (4, 16), (4, 32), (8, 8), (8, 16), (16, 16))
            ):
                dfout += "{0},{1},".format(pair_hw[0], pair_hw[1])
                dfout += os.path.join(
                    "results/freezing_graph_pnn/",
                    "target_{0}_{1}".format(pair_hw[0], pair_hw[1]),
                    tag_sf,
                )
                if i != 6:
                    dfout += ";"
    else:
        dfout = ""
    dict_picked = {
        "path_provided_2": os.path.join(
            path_to_directory_temp, "video_after_decoding.yuv"
        ),
        "path_to_cfg": os.path.join(
            PATH_TO_DIRECTORY_ROOT_PROJECT, "cfg/encoder_intra_nnvc.cfg"
        ),
        "path_to_bitstream": os.path.join(
            path_to_directory_temp, "bitstream.bin"
        ),
        "path_to_exe_encoder": path_to_exe_encoder,
        "path_to_exe_decoder": path_to_exe_decoder,
        "descr_stacked_up": dfout,
        "path_provided_0": os.path.join(
            path_to_directory_temp, "file_quad_encoder.txt"
        ),
        "path_provided_1": os.path.join(
            path_to_directory_temp, "file_quad_decoder.txt"
        ),
        "tuple_reference_writing": (
            os.path.join(
                path_to_directory_temp, "video_before_encoding_after_check.yuv"
            ),
            os.path.join(
                path_to_directory_temp, "video_after_encoding_before_check.yuv"
            ),
            os.path.join(
                path_to_directory_temp, "video_after_decoding_before_check.yuv"
            ),
        ),
    }

    # In "dry-run, for an encoding via VTM-11-NNVC, QP belongs to {32, 42}.
    if args.is_dry_run:
        dict_picked["qps_int"] = numpy.array([32, 42])
    else:
        dict_picked["qps_int"] = numpy.array([18, 19, 20, 21, 22, 27, 32, 37])
    dict_hwt = {}
    dict_in = {}
    if args.are_costs_parsed:
        dict_supp = {}
    else:
        dict_supp = None
    for pair_key in ((4, 4), (4, 8), (4, 16), (4, 32), (8, 8), (8, 16), (16, 16)):
        if constants.IS_DATA_RAW_LARGE:
            if pair_key in (
                (4, 16),
                (16, 4),
                (8, 16),
                (16, 8),
                (4, 32),
                (32, 4),
                (16, 16),
            ):
                dict_hwt[pair_key] = 32768
            else:
                dict_hwt[pair_key] = 1024
        else:
            if pair_key in ((8, 16), (16, 8), (16, 16)):
                dict_hwt[pair_key] = 8192
            else:
                dict_hwt[pair_key] = 131072
        path_location = os.path.join(
            args.path_to_directory_sets_training,
            "target_{0}_{1}".format(pair_key[0], pair_key[1]),
            tag_suffix_job,
        )
        create_dconcurrently(path_location)
        dict_in[pair_key] = os.path.join(path_location, "data.tfrecord")
        if args.are_costs_parsed:
            dict_supp[pair_key] = os.path.join(path_location, "ccs_tm_saved.npy")
    with open(
        os.path.join(
            "results",
            "dispatching_paths_to_raw",
            "list_dicts_characteristics_own",
            "job_{}".format(args.index_job),
            "list_dicts_characteristics_own.pkl",
        ),
        "rb",
    ) as file:
        list_primary = pickle.load(file)
    generator_data_part = GeneratorDataPart(dict_hwt, dict_supp is not None)
    generator_data_part.set_paths_completely(dict_in)
    with generator_data_part:
        generator_data_part.run_generator_data_part(list_primary, dict_picked)
    if dict_supp is not None:
        generator_data_part.save_ccs_for_next(dict_supp)
    print(
        "The generation of the portion of the training sets for the job of index {} succeeded.".format(
            args.index_job
        )
    )
