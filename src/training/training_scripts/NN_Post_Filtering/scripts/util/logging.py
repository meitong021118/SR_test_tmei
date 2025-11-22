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

from datetime import datetime
from typing import Dict

import tensorflow as tf

from util import Colour, COLOUR_LABEL, Metric, METRIC_LABEL

TIME_FORMAT: str = "%Y%m%d-%H%M%S"


def save_time(filename: str, start_time: str, end_time: str) -> None:
    """
    Writes in a file the time start time, end time and duration (end time - start time)
    :param filename: Output file
    :param start_time: Start time (string format)
    :param end_time: End time (string format)
    """
    duration = datetime.strptime(end_time, TIME_FORMAT) - datetime.strptime(
        start_time, TIME_FORMAT
    )
    with open(filename, "w") as stream:
        stream.writelines("start,end,duration\n")
        stream.writelines(f"{start_time},{end_time},{duration}\n")


def log_epoch_metrics(
    summary_writer: tf.summary.SummaryWriter,
    epoch_metrics: Dict[int, Dict[int, float]],
    epoch: int,
) -> None:
    """
    Logs metrics for an epoch. The data can be visualised in TensorBoard
    :param summary_writer: Summary writer
    :param epoch_metrics: Metrics associated to the given epoch index
    :param epoch: Epoch index
    """
    with summary_writer.as_default(step=epoch):
        for colour in range(Colour.NUM_COLOURS):
            for metric in range(Metric.NUM_METRICS):
                tf.summary.scalar(
                    f"{COLOUR_LABEL[colour]}_{METRIC_LABEL[metric]}",
                    epoch_metrics[colour][metric],
                )
