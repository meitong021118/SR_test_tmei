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
import csv
import hashlib
import os


def check_content_directory_yuvs(path_to_directory_yuvs, nb_yuvs_expected, tuple_names_exceptions):
    """Checks that the directory at `path_to_directory_yuvs` only contains directories and `nb_yuvs_expected` files whose names end with ".yuv".

    Parameters
    ----------
    path_to_directory_yuvs : str
        Path to the directory storing the files whose names end with ".yuv".
    nb_yuvs_expected : int
        Expected number of files whose name ends with ".yuv".
    tuple_names_exceptions : tuple
        Names of files that must be found in `path_to_directory_yuvs`
        and are neither directories nor files whose names end with
        ".yuv".

    Raises
    ------
    OSError
        If an item in the directory at `path_to_directory_yuvs` is neither a
        directory nor a file whose name ends with ".yuv".
    AssertionError
        If the directory at `path_to_directory_yuvs` does not contain only
        directories and the `nb_yuvs_expected` files whose names end with
        ".yuv".

    """
    nb_scanned = 0
    for name_in_directory_yuv in os.listdir(path_to_directory_yuvs):
        if os.path.isdir(os.path.join(path_to_directory_yuvs, name_in_directory_yuv)):
            continue
        elif name_in_directory_yuv.endswith(".yuv"):
            nb_scanned += 1
        elif name_in_directory_yuv in tuple_names_exceptions:
            print("The file named \"{}\" is ignored by the check of the number of files \".yuv\".".format(name_in_directory_yuv))
            continue
        else:
            raise OSError("An item in the directory at `path_to_directory_yuvs` is neither a directory nor a file whose name ends with \".yuv\".")
    if nb_scanned != nb_yuvs_expected:
        raise AssertionError("The directory at `path_to_directory_yuvs` does not contain only directories and {} files whose names end with \".yuv\".".format(nb_yuvs_expected))


def check_md5s(path_to_directory_yuvs, path_to_file_ctc_training_ahg11, nb_yuvs_expected, tuple_names_exceptions):
    """Computes the MD5 of each video sequence listed in the file at `path_to_file_ctc_training_ahg11`.

    Parameters
    ----------
    path_to_directory_yuvs : str
        Path to the directory storing the video sequences to be checked.
    path_to_file_ctc_training_ahg11 : str
        Path to the excel file summarizing the AHG11 CTC training datasets.
    nb_yuvs_expected : int
        Expected number of video sequences listed in the file at `path_to_file_ctc_training_ahg11`.
    tuple_names_exceptions : tuple
        Names of files listed in the file at `path_to_file_ctc_training_ahg11`
        for which the MD5 is not checked as these files have not been downloaded.

    Raises
    ------
    ValueError
        If a string in `tuple_names_exceptions` does not end with ".yuv".
    ValueError
        If `len(list_sequence)` is not equal to 3.
    ValueError
        If the string at the first row and the second column of the file
        at `path_to_file_ctc_training_ahg11` is not "Sequence".
    ValueError
        If the string at the first row and the third column of the file
        at `path_to_file_ctc_training_ahg11` is not "md5sum".
    ValueError
        If `list_sequence[1]` ends with neither ".yuv" nor "mp4" nor ".mkv".
    AssertionError
        If, for a video sequence, the computed MD5 does not match the read
        MD5.
    ValueError
        If the number of names of video sequences read from the file at
        `path_to_file_ctc_training_ahg11` is not equal to `nb_yuvs_expected`.

    """
    # The check below ensures that `tuple_names_exceptions` contains
    # strings exclusively and each string ends with ".yuv".
    for name_exception in tuple_names_exceptions:
        if not name_exception.endswith(".yuv"):
            raise ValueError("A string in `tuple_names_exceptions` does not end with \".yuv\".")
    with open(path_to_file_ctc_training_ahg11, "r") as file_csv:

        # `type(reader)` returns `_csv.reader`.
        reader = csv.reader(file_csv)

        # `type(list_sequence)` returns `list`.
        for i, list_sequence in enumerate(reader):
            if len(list_sequence) != 3:
                raise ValueError("`len(list_sequence)` is not equal to 3.")
            if i == 0:
                if list_sequence[1] != "Sequence":
                    raise ValueError("The string at the first row and the second column of the file at `path_to_file_ctc_training_ahg11` is not \"Sequence\".")
                if list_sequence[2] != "md5sum":
                    raise ValueError("The string at the first row and the third column of the file at `path_to_file_ctc_training_ahg11` is not \"md5sum\".")
            else:
                if list_sequence[1] in tuple_names_exceptions:
                    print("The video sequence named \"{}\" is ignored by the MD5 check.".format(list_sequence[1]))
                    continue
                if list_sequence[1].endswith(".yuv"):
                    name_search = list_sequence[1]
                elif list_sequence[1].endswith((".mp4", ".mkv")):
                    name_search = list_sequence[1][0:-4] + ".yuv"
                else:
                    raise ValueError("`list_sequence[1]` ends with neither \".yuv\" nor \"mp4\" nor \".mkv\".")
                with open(os.path.join(path_to_directory_yuvs, name_search), "rb") as file_yuv:
                    if hashlib.md5(file_yuv.read()).hexdigest() == list_sequence[2]:
                        print("The computed MD5 and the expected one match for the video sequence named \"{}\".".format(name_search))
                    else:
                        raise AssertionError("For the video sequence named \"{}\", the computed MD5 does not match the read MD5.".format(name_search))

        # This ensures that `nb_yuvs_expected` names of video sequences
        # have been read from the file at `path_to_file_ctc_training_ahg11`.
        if reader.line_num - 1 != nb_yuvs_expected:
            raise ValueError("The number of names of video sequences read from the file at `path_to_file_ctc_training_ahg11` is not equal to {}.".format(nb_yuvs_expected))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description="Checks the MD5 of each video sequence belonging to the AHG11 CTC training datasets.")
    parser.add_argument("path_to_directory_yuvs_bvidvc",
                        help="path to the directory containing the BVI-DVC video sequences whose MD5s are to be checked")
    parser.add_argument("path_to_directory_yuvs_tvd",
                        help="path to the directory containing the TVD video sequences whose MD5s are to be checked")
    parser.add_argument("path_to_directory_yuvs_rwth",
                        help="path to the directory containing the RWTH video sequences whose MD5s are to be checked")
    parser.add_argument("path_to_directory_yuvs_ugc",
                        help="path to the directory containing the UGC video sequences whose MD5s are to be checked")
    args = parser.parse_args()

    path_to_directory_ctc_training_ahg11 = "ctcs_ahg11"

    # `nb_yuvs_expected_bvidvc` is not equal to 800 because
    # the AHG11 CTC excel file at https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/nnvc-ctc/-/blob/master/training-data.csv?ref_type=heads
    # is apparently incomplete for BVI-DVC.
    nb_yus_expected_bvidvc = 764
    nb_yuvs_expected_tvd = 86
    nb_yuvs_expected_rwth = 100
    nb_yuvs_expected_ugc = 130

    check_md5s(args.path_to_directory_yuvs_bvidvc,
               os.path.join(path_to_directory_ctc_training_ahg11, "bvidvc.csv"),
               nb_yus_expected_bvidvc,
               ())

    # `check_content_directory_yuvs` is not called for BVI-DVC
    # as the AHG11 CTC excel file at https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/nnvc-ctc/-/blob/master/training-data.csv?ref_type=heads
    # is apparently incomplete for BVI-DVC.

    check_md5s(args.path_to_directory_yuvs_tvd,
               os.path.join(path_to_directory_ctc_training_ahg11, "tvd.csv"),
               nb_yuvs_expected_tvd,
               ())
    check_content_directory_yuvs(args.path_to_directory_yuvs_tvd,
                                 nb_yuvs_expected_tvd,
                                 ())
    check_md5s(args.path_to_directory_yuvs_rwth,
               os.path.join(path_to_directory_ctc_training_ahg11, "rwth.csv"),
               nb_yuvs_expected_rwth,
               ())
    check_content_directory_yuvs(args.path_to_directory_yuvs_rwth,
                                 nb_yuvs_expected_rwth,
                                 ())

    # The MD5s in the AHG11 CTC excel file at https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/nnvc-ctc/-/blob/master/training-data.csv?ref_type=heads
    # and those in the excel file at "ctcs_ahg11/ugc.csv" are different
    # as the MD5s in the AHG11 CTC excel file related to UGC may be
    # incorrect.
    check_md5s(args.path_to_directory_yuvs_ugc,
               os.path.join(path_to_directory_ctc_training_ahg11, "ugc.csv"),
               nb_yuvs_expected_ugc,
               ())
    check_content_directory_yuvs(args.path_to_directory_yuvs_ugc,
                                 nb_yuvs_expected_ugc,
                                 ())
