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


class Colour:
    Y = 0
    Cb = 1
    Cr = 2
    YCbCr = 3
    NUM_COLOURS = 4


class Metric:
    LOSS = 0
    PSNR = 1
    DELTA_PSNR_WRT_VTM = 2
    DELTA_PSNR_WRT_BASE = 3
    NUM_METRICS = 4


COLOUR_LABEL = {Colour.Y: "Y", Colour.Cb: "Cb", Colour.Cr: "Cr", Colour.YCbCr: "YCbCr"}
COLOUR_WEIGHTS = {Colour.Y: 4.0 / 6.0, Colour.Cb: 1.0 / 6.0, Colour.Cr: 1.0 / 6.0}
METRIC_LABEL = {
    Metric.LOSS: "Loss",
    Metric.PSNR: "PSNR",
    Metric.DELTA_PSNR_WRT_VTM: "dPSNR_wrt_VTM",
    Metric.DELTA_PSNR_WRT_BASE: "dPSNR_wrt_base",
}
