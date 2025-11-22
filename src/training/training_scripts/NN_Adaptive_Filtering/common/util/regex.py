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

import re
from typing import Tuple

# regular expression to identify the segments
ra_segment_rgx = re.compile(r"p(\d+)")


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
    match = re.search(pattern, text)
    if match is None or len(match.groups()) != expected_number_of_groups:
        raise ValueError(f"Couldn't find pattern {pattern} in '{text}'")
    return match


def look_for_string_pattern_in_text(text: str, pattern: str) -> str:
    """
    Looks for a pattern in a text
    :param text: Input text
    :param pattern: Pattern
    :return: String in the text that matches the pattern
    """
    matches = re.findall(pattern, text)
    if len(matches) > 0:
        return matches[0]
    return "0"


def get_frame_info_from_decoder_log_line(text: str) -> Tuple[int, int, str, int]:
    """
    Given an input text, it extracts video frame information
    :param text: Input text
    :return: POC, temporal layer, slice type and QP
    """
    pattern = r"POC\s+(\d+)\s+LId:\s+\d+\s+TId:\s+(\d+)\s+\(\s+.*,\s+([I|P|B])-\w+,\s+QP\s+(\d+)"
    match = get_regex_groups_for_pattern(text, pattern, 4)
    return int(match.group(1)), int(match.group(2)), match.group(3), int(match.group(4))


def get_data_from_encoder_log(
    text: str,
) -> Tuple[str, int, int, float, float, float, float, float, float]:
    """
    It extracts the following data from a line of the encoder log:
    slice type, qp, bits, psnr yuv (x3), mssim yuv (x3)
    :param text: file line
    :return: Slice type, slice QP, bits, PSNR Y, PSNR U, PSNR V, MSSIM Y, MSSIM U, MSSIM V
    """
    pattern = r"([I|B])-SLICE\W\s+QP\s+(\d+)\s+\)\s+(\d+)\s+bits\s+\[Y\s+(\d+.\d+)\s+dB\s+U\s+(\d+.\d+)\s+dB\s+V\s+(\d+.\d+)\s+dB\]\s+\[\w+\s+\w+\s+\w+\s+\w+\s+\w+\s+\w+\]\s+\[MS-SSIM\s+Y\s+(\d\.\d+)\s+U\s+(\d+\.\d+)\s+V\s+(\d+\.\d+)"
    result = get_regex_groups_for_pattern(text, pattern, 9)
    return (
        result.group(1),
        int(result.group(2)),
        int(result.group(3)),
        float(result.group(4)),
        float(result.group(5)),
        float(result.group(6)),
        float(result.group(7)),
        float(result.group(8)),
        float(result.group(9)),
    )


def get_regex_groups_from_org_zip_file(file_stem: str) -> re.match:
    file_pattern = r"((\w+_\w+_*\w*)_(\d+)_part(\d+))"
    return get_regex_groups_for_pattern(file_stem, file_pattern, 4)


def get_bitrate_and_mse_from_encoder_log(
    text: str,
) -> Tuple[float, float, float, float, float]:
    """
    Extracts the bitrate and MSEs from the summary line in the encoder log
    :param text: file line
    :return: Bit-rate, MSE Y, MSE U, MSE V
    """
    pattern = r"(\d+\.\d+)\s+\d+\.\d+\s+\d+\.\d+\s+\d+\.\d+\s+\d+\.\d+\s+\w+\s+\w+\s+\w+\s+\d+\.\d+\s+\d+\.\d+\s+\d+\.\d+\s+(\d+\.\d+)\s+(\d+\.\d+)\s+(\d+\.\d+)\s+(\d+\.\d+)"
    result = get_regex_groups_for_pattern(text, pattern, 5)
    return (
        float(result.group(1)),
        float(result.group(2)),
        float(result.group(3)),
        float(result.group(4)),
        float(result.group(5)),
    )
