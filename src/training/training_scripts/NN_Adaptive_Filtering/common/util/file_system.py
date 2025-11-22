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

import json
import sys
from pathlib import Path
from typing import Dict, List, Tuple, Union

import numpy as np


def check_directory(input_path: Union[Path, str]) -> Path:
    """
    Checks whether the given path exists and corresponds to a directory
    :param input_path: directory path
    :return: Path obj
    """
    dir_path = Path(input_path) if isinstance(input_path, str) else input_path
    if dir_path.exists() and dir_path.is_dir():
        return dir_path

    print(f"{input_path} is not a directory")
    sys.exit(-1)


def check_file(input_path: Union[Path, str]) -> Path:
    """
    Checks whether the given path exists and corresponds to a file
    :param input_path: file path
    :return: Path obj
    """
    file_path = Path(input_path) if isinstance(input_path, str) else input_path
    if file_path.exists() and file_path.is_file():
        return file_path

    print(f"{input_path} is not a file")
    sys.exit(-1)


def list_dirs(input_dir: Path) -> List[Path]:
    """
    Lists the subdirectories of the given directory
    :param input_dir: Input directory
    :return: list of directories
    """
    return [f for f in input_dir.iterdir() if f.is_dir()]


def create_directory(input_path: Union[Path, str]) -> Path:
    """
    Creates a directory
    :param input_path: Input path
    :return Path obj
    """
    dir_path = Path(input_path) if isinstance(input_path, str) else input_path
    dir_path.mkdir(parents=True, exist_ok=True)
    return dir_path


def list_selected_dirs(
    input_dir: Path, pattern: Union[str, Tuple[str], List[str]]
) -> List[Path]:
    """
    Lists the subdirectories that contain a given text in their names
    :param input_dir: Input directory
    :param pattern: pattern to match
    :return: list of directories
    """
    if isinstance(pattern, str):
        return [f for f in input_dir.iterdir() if f.is_dir() and pattern in f.name]

    return [f for f in input_dir.iterdir() if f.is_dir() and f.name in pattern]


def read_json_file(json_path: Union[Path, str]) -> Dict:
    """
    Reads JSON file
    :param json_path: Absolute path to the JSON file
    :return: Dictionary containing JSON file data
    """
    file_path = check_file(json_path)
    with open(file_path, "r") as stream:
        config = json.load(stream)
    return config


def write_json_file(content: Dict, json_path: Union[Path, str]) -> None:
    """
    Writes a dictionary to a JSON file
    :param content: Dictionary to be saved
    :param json_path: Absolute path to the JSON file
    """
    file_path = Path(json_path) if isinstance(json_path, str) else json_path
    assert (
        file_path.parent.exists() and file_path.parent.is_dir()
    ), f"The parent directory {file_path.parent} does not exist"
    with open(file_path, "w") as stream:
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


def read_yuv_frame(
    file_path: Path,
    width: int,
    height: int,
    bit_depth: int,
    frame_idx: int,
    frame_skip: int = 0,
    temporal_subsample_ratio: int = 1,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """
    Reads YUV frame
    :param file_path: Absolute file path
    :param width: Luma width
    :param height: Luma height
    :param bit_depth: Bit-depth
    :param frame_idx: Frame index
    :param frame_skip: Number of frames to skip
    :param temporal_subsample_ratio: Temporal subsample ratio (see VTM config)
    :return: Y, U, V frames
    """
    word = 1 if bit_depth == 8 else 2
    pix_type = np.uint8 if bit_depth == 8 else np.uint16

    frame_pos = (frame_idx + frame_skip) * temporal_subsample_ratio
    frame_size = width * height * word * 3 // 2

    uv_width = width // 2
    uv_height = height // 2

    with open(file_path, "rb") as stream:
        stream.seek(frame_pos * frame_size)

        y = np.frombuffer(stream.read(width * height * word), pix_type)
        u = np.frombuffer(stream.read(uv_width * uv_height * word), pix_type)
        v = np.frombuffer(stream.read(uv_width * uv_height * word), pix_type)

    y = np.reshape(y, (height, width))
    u = np.reshape(u, (height // 2, width // 2))
    v = np.reshape(v, (height // 2, width // 2))

    if bit_depth == 8:
        pix_type = np.uint16
        y = y.astype(pix_type) * 4
        u = u.astype(pix_type) * 4
        v = v.astype(pix_type) * 4

    return y, u, v


def read_yuv_patch(
    file_path: Path,
    width: int,
    height: int,
    bit_depth: int,
    frame_idx: int,
    luma_pos: int,
    luma_patch_size: int,
    uv_pos: int,
    uv_patch_size: int,
    frame_skip: int = 0,
    temporal_subsample_ratio: int = 1,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """
    Reads YUV patch
    :param file_path: Absolute file path
    :param width: Luma frame width
    :param height: Luma frame height
    :param bit_depth: Bit-depth
    :param frame_idx: Frame index
    :param luma_pos: Top-left corner position of the luma patch
    :param luma_patch_size: Luma patch size (one side)
    :param uv_pos: Top-left corner position of the chroma patches
    :param uv_patch_size: Chroma patch size (one side)
    :param frame_skip: Number of frames to skip
    :param temporal_subsample_ratio: Temporal subsample ratio (see VTM config)
    :return: Y, U, V patches
    """
    word = 1 if bit_depth == 8 else 2
    pix_type = np.uint8 if bit_depth == 8 else np.uint16

    y_frame_size = width * height
    uv_frame_size = width // 2 * height // 2
    full_frame_size = y_frame_size + 2 * uv_frame_size

    frame_pos = (frame_idx + frame_skip) * temporal_subsample_ratio

    uv_width = width // 2

    y = np.zeros((luma_patch_size, luma_patch_size), dtype=np.uint16)
    u = np.zeros((uv_patch_size, uv_patch_size), dtype=np.uint16)
    v = np.zeros((uv_patch_size, uv_patch_size), dtype=np.uint16)

    with open(file_path, "rb") as stream:
        patch_start = word * (
            frame_pos * full_frame_size + luma_pos.y * width + luma_pos.x
        )
        stream.seek(patch_start, 0)

        for i in range(luma_patch_size):
            row = np.frombuffer(stream.read(luma_patch_size * word), pix_type)
            y[i, :] = row.astype(np.uint16) * 4 if bit_depth == 8 else row
            stream.seek(word * (width - luma_patch_size), 1)

        patch_start = word * (
            frame_pos * full_frame_size + y_frame_size + uv_pos.y * uv_width + uv_pos.x
        )
        stream.seek(patch_start, 0)

        for i in range(uv_patch_size):
            row = np.frombuffer(stream.read(uv_patch_size * word), pix_type)
            u[i, :] = row.astype(np.uint16) * 4 if bit_depth == 8 else row
            stream.seek(word * (uv_width - uv_patch_size), 1)

        patch_start = word * (
            frame_pos * full_frame_size
            + y_frame_size
            + uv_frame_size
            + uv_pos.y * uv_width
            + uv_pos.x
        )
        stream.seek(patch_start, 0)

        for i in range(uv_patch_size):
            row = np.frombuffer(stream.read(uv_patch_size * word), pix_type)
            v[i, :] = row.astype(np.uint16) * 4 if bit_depth == 8 else row
            stream.seek(word * (uv_width - uv_patch_size), 1)

    return y, u, v


def get_models(root_dir: Path) -> List[Path]:
    sub_dirs = list_dirs(root_dir)
    return [
        v / "models/best_model.pt"
        for v in sub_dirs
        if (v / "models/best_model.pt").is_file()
    ]
