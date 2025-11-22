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
import os
import pickle
import random
import re

import constants

# Path to the directory storing the ILSVRC2012 training dataset : about 1280000 RGB images.
PATH_TO_DIRECTORY_ILSVRC2012_TRAINING = ""

# Path to the directory storing the DIV2K training dataset : 800 RGB images.
PATH_TO_DIRECTORY_DIV2K_TRAINING = ""

# Path to the directory storing the DIV2K validation dataset : 100 RGB images.
PATH_TO_DIRECTORY_DIV2K_VALIDATION = ""

# Path to the directory storing BVI-DVC : 800 YUV video sequences.
PATH_TO_DIRECTORY_BVIDVC = ""

# Path to the directory storing TVD : 86 YUV video sequences.
PATH_TO_DIRECTORY_TVD = ""

# Path to the directory storing the portion of the AHG11 CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de : 100 YUV video sequences.
PATH_TO_DIRECTORY_RWTH_AACHEN = ""

# Path to the directory storing the portion of the AHG11 CTC coming from UGC : 132 YUV video sequences.
PATH_TO_DIRECTORY_UGC = ""

# All the raw data are divided into `NB_JOBS` subsets, each subset will be
# later processed by a different grid job in "generating_data_intra.py" to
# generate a different portion of training sets.
NB_JOBS = 0


def collecting_inout(psingle, list_grouping, params_inline):
    for str_given_in in os.listdir(psingle):
        item = os.path.join(psingle, str_given_in)
        if os.path.isdir(item):
            collecting_inout(item, list_grouping, params_inline)
        else:
            if item.endswith(params_inline):
                list_grouping.append(item)


def create_indef(line_in, list_in, list_out, file_0, file_1):
    for item in list_in:
        if re.search("(?<=" + item + r")\s*:", line_in) is not None:
            file_0.write(line_in)
            list_in.remove(item)
            return
    for item in list_out:
        if re.search("(?<=" + item + r")\s*:", line_in) is not None:
            file_1.write(line_in)
            list_out.remove(item)
            return


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Dispatches paths to raw data used to create the training sets via different jobs."
    )
    parser.add_argument(
        "--is_dry_run",
        help="if given, \"dry-run\" is activated. \"dry-run\" enables to run quickly the entire training of the neural network-based intra prediction mode on very little data, for the purpose of forecasting grid issues",
        action="store_true",
        default=False,
    )
    args = parser.parse_args()
    if constants.IS_DATA_RAW_LARGE:
        nb_ext_per_seq = 16
    else:
        nb_ext_per_seq = 32
    if args.is_dry_run:
        print("Dry-run is activated.")
        if PATH_TO_DIRECTORY_ILSVRC2012_TRAINING:
            raise ValueError(
                "`PATH_TO_DIRECTORY_ILSVRC2012_TRAINING` is not empty. `PATH_TO_DIRECTORY_ILSVRC2012_TRAINING` must be empty in dry-run."
            )
        if not PATH_TO_DIRECTORY_DIV2K_TRAINING:
            raise ValueError(
                "`PATH_TO_DIRECTORY_DIV2K_TRAINING` is empty. Please set it to the path to the directory storing a very small portion of the DIV2K training dataset, e.g. one RGB image."
            )
        if PATH_TO_DIRECTORY_DIV2K_VALIDATION:
            raise ValueError(
                "`PATH_TO_DIRECTORY_DIV2K_VALIDATION` is not empty. `PATH_TO_DIRECTORY_DIV2K_VALIDATION` must be empty in dry-run."
            )
        if PATH_TO_DIRECTORY_BVIDVC:
            raise ValueError(
                "`PATH_TO_DIRECTORY_BVIDVC` is not empty. `PATH_TO_DIRECTORY_BVIDVC` must be empty in dry-run."
            )
        if PATH_TO_DIRECTORY_TVD:
            raise ValueError(
                "`PATH_TO_DIRECTORY_TVD` is not empty. `PATH_TO_DIRECTORY_TVD` must be empty in dry-run."
            )
        if PATH_TO_DIRECTORY_RWTH_AACHEN:
            raise ValueError(
                "`PATH_TO_DIRECTORY_RWTH_AACHEN` is not empty. `PATH_TO_DIRECTORY_RWTH_AACHEN` must be empty in dry-run."
            )
        if PATH_TO_DIRECTORY_UGC:
            raise ValueError(
                "`PATH_TO_DIRECTORY_UGC` is not empty. `PATH_TO_DIRECTORY_UGC` must be empty in dry-run."
            )
    else:
        print("Dry-run is deactivated.")
        if not PATH_TO_DIRECTORY_DIV2K_TRAINING:
            raise ValueError(
                "`PATH_TO_DIRECTORY_DIV2K_TRAINING` is empty. Please set it to the path to the directory storing the DIV2K training dataset : 800 RGB images."
            )
        if not PATH_TO_DIRECTORY_DIV2K_VALIDATION:
            raise ValueError(
                "`PATH_TO_DIRECTORY_DIV2K_VALIDATION` is empty. Please set it to the path to the directory storing the DIV2K validation dataset : 100 RGB images."
            )
        if not PATH_TO_DIRECTORY_BVIDVC:
            raise ValueError(
                "`PATH_TO_DIRECTORY_BVIDVC` is empty. Please set it to the path to the directory storing BVI-DVC : 800 YUV video sequences."
            )
        if not PATH_TO_DIRECTORY_TVD:
            raise ValueError(
                "`PATH_TO_DIRECTORY_TVD` is empty. Please set it to the path to the directory storing TVD : 86 YUV video sequences."
            )
        if not PATH_TO_DIRECTORY_RWTH_AACHEN:
            raise ValueError(
                "`PATH_TO_DIRECTORY_RWTH_AACHEN` is empty. Please set it to the path to the directory storing the portion of the AHG11 CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de : 100 YUV video sequences."
            )
        if constants.IS_DATA_RAW_LARGE:
            if not PATH_TO_DIRECTORY_ILSVRC2012_TRAINING:
                raise ValueError(
                    "`constants.IS_DATA_RAW_LARGE` is true and `PATH_TO_DIRECTORY_ILSVRC2012_TRAINING` is empty. Please set `PATH_TO_DIRECTORY_ILSVRC2012_TRAINING` to the path to the directory storing the ILSVRC2012 training dataset : about 12800000 RGB images."
                )
            if PATH_TO_DIRECTORY_UGC:
                raise ValueError(
                    "`constants.IS_DATA_RAW_LARGE` is true and `PATH_TO_DIRECTORY_UGC` is not empty. Please set `PATH_TO_DIRECTORY_UGC` to an empty string."
                )
        else:
            if PATH_TO_DIRECTORY_ILSVRC2012_TRAINING:
                raise ValueError(
                    "`constants.IS_DATA_RAW_LARGE` is false and `PATH_TO_DIRECTORY_ILSVRC2012_TRAINING` is not empty. Please set `PATH_TO_DIRECTORY_ILSVRC2012_TRAINING` to an empty string."
                )
            if not PATH_TO_DIRECTORY_UGC:
                raise ValueError(
                    "`constants.IS_DATA_RAW_LARGE` is false and `PATH_TO_DIRECTORY_UGC` is empty. Please set `PATH_TO_DIRECTORY_UGC` to the path to the directory storing the portion of the AHG11 CTC coming from UGC : 97 YUV video sequences."
                )
    if NB_JOBS <= 0:
        if NB_JOBS == 0:
            raise ValueError(
                "`NB_JOBS` has its default value 0. Please set it to the number of grid jobs for generating the training sets via run_generating_data_intra.py."
            )
        else:
            raise ValueError(
                "`NB_JOBS` is not positive."
            )
    if args.is_dry_run:
        tuple_paths_to_directories_rgbs = (PATH_TO_DIRECTORY_DIV2K_TRAINING,)
        tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved = None
    else:
        list_paths_to_directories_rgbs = [
            PATH_TO_DIRECTORY_DIV2K_TRAINING,
            PATH_TO_DIRECTORY_DIV2K_VALIDATION
        ]
        if constants.IS_DATA_RAW_LARGE:
            list_paths_to_directories_rgbs.append(PATH_TO_DIRECTORY_ILSVRC2012_TRAINING)
        tuple_paths_to_directories_rgbs = tuple(list_paths_to_directories_rgbs)
        list_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved = [
            "cfgs_training/bvidvc",
            PATH_TO_DIRECTORY_BVIDVC,
            "cfgs_training/tvd",
            PATH_TO_DIRECTORY_TVD,
            "cfgs_training/rwth",
            PATH_TO_DIRECTORY_RWTH_AACHEN
        ]
        if not constants.IS_DATA_RAW_LARGE:
            list_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved += [
                "cfgs_training/ugc",
                PATH_TO_DIRECTORY_UGC
            ]
        tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved = tuple(
            list_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved
        )
    descrip_all_1 = "results/dispatching_paths_to_raw/"
    descrip_all_2 = "results/temporary/common/"
    if not os.path.isdir(descrip_all_2):
        os.makedirs(descrip_all_2)
    store_for_next = []
    if tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved is not None:
        if (
            len(tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved)
            % 2
            != 0
        ):
            raise ValueError(
                "`len(tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved)` is not divisible by 2."
            )
        for i in range(
            0,
            len(tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved),
            2,
        ):
            destin_0 = os.path.join(
                descrip_all_1,
                "configuration",
                "description",
                "dataset_video_{}".format(i // 2),
            )
            os.makedirs(destin_0)
            destin_1 = os.path.join(
                descrip_all_1,
                "configuration",
                "extension",
                "dataset_video_{}".format(i // 2),
            )
            os.makedirs(destin_1)
            list_grouping = []
            collecting_inout(
                tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved[i],
                list_grouping,
                ".cfg"
            )
            list_grouping.sort()
            for pbast in list_grouping:
                nm_data_on = None
                nb_acc = None
                width_video = None
                height_video = None
                list_oks = [False, False, False, False]
                with open(pbast, "r") as file:
                    for line_0 in file:
                        if re.search(r"(?<=InputFile)\s*:", line_0) is not None:
                            if list_oks[0]:
                                raise ValueError("`list_oks[0]` is True.")
                            nm_data_on = "".join(line_0.split(":")[1].split())
                            list_oks[0] = True
                        elif (
                            re.search(r"(?<=FramesToBeEncoded)\s*:", line_0) is not None
                        ):
                            if list_oks[1]:
                                raise ValueError("`list_oks[1]` is True.")
                            nb_acc = int(line_0.split(":")[1])
                            list_oks[1] = True
                        elif (
                            re.search(r"(?<=SourceWidth)\s*:", line_0) is not None
                        ):
                            if list_oks[2]:
                                raise ValueError("`list_oks[2]` is True.")
                            width_video = int(line_0.split(":")[1])
                            list_oks[2] = True
                        elif (
                            re.search(r"(?<=SourceHeight)\s*:", line_0) is not None
                        ):
                            if list_oks[3]:
                                raise ValueError("`list_oks[3]` is True.")
                            height_video = int(line_0.split(":")[1])
                            list_oks[3] = True
                if nm_data_on is None:
                    raise RuntimeError("`nm_data_on` is None.")
                if nb_acc is None:
                    raise RuntimeError("`nb_acc` is None.")
                if width_video is None:
                    raise RuntimeError("`width_video` is None.")
                if height_video is None:
                    raise RuntimeError("`height_video` is None.")
                if not all(list_oks):
                    raise RuntimeError("A boolean in `list_oks` is not True.")
                del list_oks
                if height_video % 8 == 0 and width_video % 8 == 0:
                    nb_pbfe_found = 0
                    for path_final_out, _, params_files_given in os.walk(
                        tuple_paths_to_directories_cfgs_paths_to_directories_yuvs_interleaved[
                            i + 1
                        ]
                    ):
                        for nmf in params_files_given:
                            if nmf == nm_data_on:
                                pbfe = os.path.join(path_final_out, nmf)
                                nb_pbfe_found += 1
                    if nb_pbfe_found != 1:
                        print(
                            "The configuration file {} is associated to no YUV frame. Therefore, this YUV frame is ignored.".format(
                                nm_data_on
                            )
                        )
                        print(
                            "Maybe your TVD dataset is partial (less than 86 video sequences)? Maybe your UVG dataset is partial (less than 23 video sequences)?"
                        )
                        continue
                    del nm_data_on
                    del nb_pbfe_found
                    list_in = [
                        "InputBitDepth",
                        "InputChromaFormat",
                        "SourceWidth",
                        "SourceHeight",
                        "FramesToBeEncoded",
                    ]
                    list_out = ["FrameRate", "Level"]
                    with open(pbast, "r") as file_2:
                        with open(
                            os.path.join(destin_0, os.path.basename(pbast)), "x"
                        ) as file_0:
                            with open(
                                os.path.join(destin_1, os.path.basename(pbast)), "x"
                            ) as file_1:
                                for line_in in file_2:
                                    create_indef(line_in, list_in, list_out, file_0, file_1)
                    if height_video % 8 != 0:
                        raise ValueError("`height_video` is not divisible by 8.")
                    if width_video % 8 != 0:
                        raise ValueError("`width_video` is not divisible by 8.")
                    if height_video * width_video < (1 << 21):
                        nb_ext_per_seq_used = 2 * nb_ext_per_seq
                    else:
                        nb_ext_per_seq_used = nb_ext_per_seq
                    if nb_ext_per_seq_used > nb_acc:
                        raise ValueError("`nb_ext_per_seq_used` is not smaller than `nb_acc`.")
                    if nb_ext_per_seq_used < 1:
                        raise ValueError("`nb_ext_per_seq_used` is not larger than 1.")
                    step_fr_skipped = nb_acc // nb_ext_per_seq_used
                    step_fr_skipped_doubled = 2 * step_fr_skipped
                    for nb_fixed in range(0, nb_acc, step_fr_skipped):
                        tuple_rpr_scaling_ratios = (None,)
                        tuple_are_orv = (False, True)
                        if nb_fixed % step_fr_skipped_doubled == 0:
                            tuple_are_orh = (False,)
                        else:
                            tuple_are_orh = (True,)
                        for data_ordered_0 in tuple_are_orv:
                            for data_ordered_1 in tuple_are_orh:
                                for rpr_scaling_ratio in tuple_rpr_scaling_ratios:
                                    if rpr_scaling_ratio is not None:
                                        if height_video % (rpr_scaling_ratio << 3) != 0 or width_video % (rpr_scaling_ratio << 3) != 0:
                                            raise ValueError("`height_video` is not divisible by 8*`rpr_scaling_ratio` or `width_video` is not divisible by 8*`rpr_scaling_ratio`.")
                                    store_for_next.append(
                                        {
                                            "pbfe": pbfe,
                                            "pdetx": os.path.join(
                                                destin_0, os.path.basename(pbast)
                                            ),
                                            "nb_fixed": nb_fixed,
                                            "pcetx": os.path.join(
                                                destin_1, os.path.basename(pbast)
                                            ),
                                            "data_ordered_0": data_ordered_0,
                                            "data_ordered_1": data_ordered_1,
                                            "rpr_scaling_ratio": rpr_scaling_ratio
                                        }
                                    )
                    del step_fr_skipped
                    del step_fr_skipped_doubled
                    del pbfe
                    del tuple_are_orv
                    del tuple_are_orh
                del nb_acc
                del height_video
                del width_video
    if tuple_paths_to_directories_rgbs is not None:
        list_grouping = []
        for psingle in tuple_paths_to_directories_rgbs:
            list_temporary = []
            collecting_inout(psingle, list_temporary, (".JPEG", ".jpg", ".png"))
            if len(list_temporary) > 1300000:
                print(
                    "[INFO] For the dataset of RGB images in the directory at \"{}\", the number of collected RGB images is limited to 1300000.".format(
                        psingle
                    )
                )
                list_grouping += list_temporary[0:1300000]
            else:
                list_grouping += list_temporary
        list_grouping.sort()
        if args.is_dry_run or constants.IS_DATA_RAW_LARGE:
            tuple_changes_vh = (False,)
        else:
            tuple_changes_vh = (False, True)
        for i, jjj in enumerate(list_grouping):
            for ii_v in tuple_changes_vh:
                for ii_h in tuple_changes_vh:
                    store_for_next.append(
                        {
                            "prdef": jjj,
                            "pbfe": os.path.join(
                                descrip_all_2,
                                "video_before_encoding_from_rgb_{0}_expv_{1}_exph_{2}.yuv".format(i, int(ii_v), int(ii_h)),
                            ),
                            "is_expanded_v": ii_v,
                            "is_expanded_h": ii_h
                        }
                    )
    if not len(store_for_next):
        raise ValueError(
            "No path to raw data is collected."
        )
    random.shuffle(store_for_next)
    kkk = len(store_for_next) % NB_JOBS
    li_00 = 0
    li_01 = 0
    list_prev = []
    for i in range(NB_JOBS):
        if i < kkk:
            temporary = (len(store_for_next) // NB_JOBS) + 1
        else:
            temporary = len(store_for_next) // NB_JOBS
        li_01 += temporary
        list_prev.append(store_for_next[li_00:li_01])
        li_00 += temporary
    path_to_dir_out = os.path.join(
        descrip_all_1, "list_dicts_characteristics_own"
    )
    if not os.path.isdir(path_to_dir_out):
        os.makedirs(path_to_dir_out)
    is_file_overwitten = False
    for i in range(NB_JOBS):
        path_to_subdir_out = os.path.join(
            path_to_dir_out, "job_{}".format(i + 1)
        )
        if not os.path.isdir(path_to_subdir_out):
            os.makedirs(path_to_subdir_out)
        path_to_file_out = os.path.join(
            path_to_subdir_out, "list_dicts_characteristics_own.pkl"
        )
        if os.path.isfile(path_to_file_out):
            print("[INFO] The file at \"{}\" is overwritten.".format(path_to_file_out))
            is_file_overwitten = True
            os.remove(path_to_file_out)
        with open(path_to_file_out, "xb") as file:
            pickle.dump(list_prev[i], file, protocol=2)
    if is_file_overwitten:
        print(
            "[WARNING] The dispatching of paths to raw data was probably run two times in a row, without removing the files written at the first run to the directory at \"{}\".".format(
                descrip_all_1
            )
        )
        print(
            "[WARNING] Please make sure that the same arguments were used for the two runs of the script \"dispatching_paths_to_raw.py\"."
        )
        print(
            "[WARNING] If different arguments were used for the two runs of the script \"dispatching_paths_to_raw.py\", two different dispatching are mixed up."
        )
    print("The dispatching of paths to raw data succeeded.")
