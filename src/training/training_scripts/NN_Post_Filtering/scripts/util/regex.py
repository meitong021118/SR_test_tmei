# The copyright in this software is being made available under the BSD
# License, included below. This software may be subject to other third party
# and contributor rights, including patent rights, and no such rights are
# granted under this license.
#
# Copyright (c) 2010-2022, ITU/ISO/IEC
# All rights reserved.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#  * Redistributions of source code must retain the above copyright notice,
#    this list of conditions and the following disclaimer.
#  * Redistributions in binary form must reproduce the above copyright notice,
#    this list of conditions and the following disclaimer in the documentation
#    and/or other materials provided with the distribution.
#  * Neither the name of the ITU/ISO/IEC nor the names of its contributors may
#    be used to endorse or promote products derived from this software without
#    specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
# BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
# CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
# SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
# INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
# CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
# ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
# THE POSSIBILITY OF SUCH DAMAGE.
#

import re
from typing import Tuple


DIV2K_ORG_IMG_LR_FILENAME = r"\d+x\d*\.png"
TARGET_PNG_FORMAT = "gray16be"
TARGET_YUV_FORMAT = "yuv420p10le"


def get_regex_groups_for_pattern(
    text: str, pattern: str, expected_number_of_groups: int
) -> re.match:
    """
    Matches a regular expression from the beginning of a given text
    :param text: Input text
    :param pattern: Regular expression
    :param expected_number_of_groups: number of groups to extract
    :return: match
    """
    match = re.match(pattern, text)
    if match is None or len(match.groups()) != expected_number_of_groups:
        raise ValueError(f"Couldn't find pattern {pattern} in '{text}'")
    return match


def is_regex_in_text(text: str, pattern: str) -> bool:
    """
    It returns true if a regular expression is found in the text
    :param text: Input text
    :param pattern: Regular expression
    :return: Whether the regular expression is in the text
    """
    return bool(re.search(pattern, text))


def get_frame_info_from_decoder_log_line(text: str) -> Tuple[int, int, str, int]:
    """
    Given an input text, it extracts video frame information
    :param text: Input text
    :return: POC, temporal layer, slice type and QP
    """
    file_pattern = r"POC\s+(\d+)\s+LId:\s+\d+\s+TId:\s+(\d+)\s+\(\s+.*,\s+([I|P|B])-\w+,\s+QP\s+(\d+)"
    match = get_regex_groups_for_pattern(text, file_pattern, 4)
    return int(match.group(1)), int(match.group(2)), match.group(3), int(match.group(4))


def get_info_from_video_stem(stem: str) -> Tuple[str, int, int, int]:
    """
    Given the stem of a video, it extracts video information
    :param stem: Stem of the input video
    :return: video label, width, height and fps
    """
    stem_pattern = r"(\w+[_\w]*|\d+x\d_\w+)_(\d+)x(\d+)p*_(\d+)[fps]*"
    match = get_regex_groups_for_pattern(stem, stem_pattern, 4)
    return match.group(1), int(match.group(2)), int(match.group(3)), int(match.group(4))


def get_lr_method_from_div2k_dir_name(dir_name: str) -> str:
    """
    Extracts the down-sampling method out of the directory name in DIV2K
    :param dir_name: Directory name
    :return: down-sampling method
    """
    dir_name_pattern = r"\w+_\w+_\w+_(\w+)*"
    match = get_regex_groups_for_pattern(dir_name, dir_name_pattern, 1)
    return match.group(1)
