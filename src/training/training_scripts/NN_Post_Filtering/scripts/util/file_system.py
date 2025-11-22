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

import json
import os
from pathlib import Path
from typing import Dict, List, Tuple, Union


def check_directory(input_path: str) -> None:
    """
    Checks whether the given path exists and corresponds to a directory
    :param input_path: Absolute path
    :return:
    """
    assert os.path.exists(input_path) and os.path.isdir(
        input_path
    ), f"{input_path} is not a directory"


def check_file(input_path: str) -> None:
    """
    Checks whether the given path exists and corresponds to a file
    :param input_path: Absolute path
    """
    assert os.path.exists(input_path) and os.path.isfile(
        input_path
    ), f"{input_path} is not a file"


def list_dirs(input_dir: Path) -> List[Path]:
    """
    Lists the subdirectories of the given directory
    :param input_dir: Input directory
    :return: List of directories
    """
    return [f for f in input_dir.iterdir() if f.is_dir()]


def list_selected_dirs(
    input_dir: Path, pattern: Union[Tuple[str], List[str]]
) -> List[Path]:
    """
    Lists the subdirectories that contain a given text in their names
    :param input_dir: Input directory
    :param pattern: text to match
    :return: List of directories
    """
    return [f for f in input_dir.iterdir() if f.is_dir() and f.name in pattern]


def read_json_file(json_path: Path) -> Dict:
    """
    Reads JSON file
    :param json_path: Absolute path to the JSON file
    :return: Dictionary containing JSON file data
    """
    assert json_path.exists() and json_path.is_file(), f"{json_path} is not a file"
    with open(json_path, "r") as stream:
        config = json.load(stream)
    return config


def write_json_file(content: Dict, output_file: Path) -> None:
    """
    Writes a dictionary to a JSON file
    :param content: Dictionary to be saved
    :param output_file: Absolute path to the JSON file
    """
    assert (
        output_file.parent.exists() and output_file.parent.is_dir()
    ), f"The parent directory {output_file.parent} does not exist"
    with open(output_file, "w") as stream:
        json.dump(content, stream, sort_keys=True, indent=4)


def create_vtm_config_file(
    cfg_file: Path, filename: Path, width: int, height: int, fps: int, num_frames: int
) -> None:
    """
    Creates the sequence config file for VTM encoding
    :param cfg_file: Output file name
    :param filename: YUV file name
    :param width: Width of the YUV
    :param height: Height of the YUV
    :param fps: Frame rate of the YUV
    :param num_frames: Number of frames to be encoded
    """
    with open(cfg_file, "w") as stream:
        stream.write(f"InputFile:           {filename}\n")
        stream.write(f"SourceWidth:         {width}\n")
        stream.write(f"SourceHeight:        {height}\n")
        stream.write("InputBitDepth:       10\n")
        stream.write("InputChromaFormat:   420\n")
        stream.write(f"FrameRate:           {fps}\n")
        stream.write("FrameSkip:           0\n")
        stream.write(f"FramesToBeEncoded:   {num_frames}\n")
        stream.write("Level:               5.1\n")
