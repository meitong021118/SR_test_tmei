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

import os
from pathlib import Path

from imageio import imread, imwrite

from util.file_system import create_vtm_config_file, read_json_file, write_json_file
from util.parsing import extract_bitstream_info
from util.regex import (
    DIV2K_ORG_IMG_LR_FILENAME,
    get_info_from_video_stem,
    get_lr_method_from_div2k_dir_name,
    is_regex_in_text,
    TARGET_PNG_FORMAT,
    TARGET_YUV_FORMAT,
)


def convert_mp4_to_yuv(
    input_dir: Path, output_dir: Path, yuv_format: str = TARGET_YUV_FORMAT
) -> None:
    """
    Converts a set of mp4 videos to YUV. It also creates the configuration files for VTM encoding
    :param input_dir: Directory that contains the input mp4 videos
    :param output_dir: Directory to save the output YUV videos and configuration files
    :param yuv_format: Format for the YUV (e.g. yuv420p10le)
    """
    mp4_files = input_dir.glob("**/*.mp4")

    output_dir.mkdir(parents=True, exist_ok=True)

    for mp4_file in mp4_files:
        file_stem = mp4_file.stem
        yuv_dir = output_dir / file_stem
        yuv_dir.mkdir(parents=True, exist_ok=True)

        yuv_file = yuv_dir / f"{file_stem}.yuv"
        command = f"ffmpeg -i {mp4_file} -pix_fmt {yuv_format} {yuv_file}"
        os.system(command)

        label, width, height, fps = get_info_from_video_stem(file_stem)

        cfg_file = yuv_dir / f"{label}.cfg"
        create_vtm_config_file(cfg_file, yuv_file, width, height, fps, 64)


def convert_png_to_yuv(
    input_dir: Path, output_dir: Path, yuv_format: str = TARGET_YUV_FORMAT
) -> None:
    """
    Converts a set of PNGs to YUVs. It also creates the configuration files for VTM encoding
    :param input_dir: Directory that contains the PNG images
    :param output_dir: Directory to save the output YUV videos and configuration files
    :param yuv_format: Format for the YUV (e.g. yuv420p10le)
    """
    org_imgs = input_dir.glob("**/*.png")

    output_dir = Path(output_dir)

    for org_img in org_imgs:
        img = imread(org_img)
        height, width, _ = img.shape

        new_width = width - (width % 8)
        new_height = height - (height % 8)

        if width != new_width or height != new_height:
            img = img[:new_height, :new_width, :]
            imwrite(org_img, img)

        if is_regex_in_text(org_img.name, DIV2K_ORG_IMG_LR_FILENAME):
            lr_method = get_lr_method_from_div2k_dir_name(org_img.parent.parent.name)
            output_file = org_img.parent / f"{org_img.stem}_{lr_method}.png"
            org_img.rename(output_file)

    org_imgs = input_dir.glob("**/*.png")

    for org_img in org_imgs:
        img = imread(org_img)
        height, width, _ = img.shape
        file_stem = f"{org_img.stem}_{width}x{height}_30_{yuv_format}"
        yuv_dir = output_dir / file_stem
        yuv_dir.mkdir(parents=True, exist_ok=True)
        dst_video = yuv_dir / f"{file_stem}.yuv"
        command = f"ffmpeg -i {org_img} -pix_fmt {yuv_format} {dst_video}"
        os.system(command)

        cfg_file = yuv_dir / f"{org_img.stem}.cfg"
        create_vtm_config_file(cfg_file, dst_video, width, height, 1, 1)


def convert_yuv_to_png(
    root_input_dir: Path,
    root_output_dir: Path,
    dataset: str,
    png_format: str = TARGET_PNG_FORMAT,
) -> None:
    """
    Converts a YUV video to a PNG image. The conversion is done with ffmpeg. The output pattern is %05d.png and the
    start number is 0
    It also generates a JSON file with the info per frame of a compressed video
    :param root_input_dir: Directory that contains the YUV
    :param root_output_dir: Directory to save the generated PNGs
    :param dataset: Dataset name
    :param png_format: Output format for the PNG (e.g. gray16be)
    """
    yuv_files = list(root_input_dir.glob("**/*.yuv"))
    channels = ["y", "u", "v"]
    qps = ["22", "27", "32", "37", "42"]

    if dataset == "JVET":
        dataset_info = read_json_file(Path("resources/properties/jvet_labels.json"))

    for yuv_file in yuv_files:
        if yuv_file.parent.name in qps:
            seq_name = yuv_file.parent.parent.name
        else:
            seq_name = yuv_file.stem

        label, width, height, fps = get_info_from_video_stem(seq_name)

        if dataset == "JVET":
            label = dataset_info[seq_name]["label"]

        if yuv_file.parent.name in qps:
            img_output_dir = (
                root_output_dir / f"{label}" / yuv_file.parent.name / "images"
            )
        else:
            img_output_dir = root_output_dir / f"{label}" / "images"

        img_output_dir.mkdir(parents=True, exist_ok=True)

        if yuv_file.parent.name in qps:
            decoder_log = yuv_file.parent / "log_dec.txt"
            frame_info = extract_bitstream_info(decoder_log)
            write_json_file(frame_info, img_output_dir.parent / "frames_info.json")

        for ch in channels:
            output_file = img_output_dir / f"%05d_{ch}.png"
            command = (
                f"ffmpeg -y -r {fps} -s {width}x{height} -pix_fmt {TARGET_YUV_FORMAT} -i {yuv_file} "
                f'-vf "extractplanes={ch}" -pix_fmt {png_format} -start_number 0 {output_file}'
            )
            os.system(command)
