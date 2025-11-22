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

from typing import Dict, Tuple

import tensorflow as tf

from util import Colour, COLOUR_WEIGHTS, Metric
from util.image_ops import de_interleave_luma


@tf.function
def compute_metrics(
    ground_truth: tf.Tensor, prediction: tf.Tensor
) -> Tuple[tf.Tensor, tf.Tensor]:
    """
    Computes the MSE and the PSNR between two 4D tensors (single channel), the computation is done in the batch dimension
    :param ground_truth: Ground-truth tensor
    :param prediction: Test tensor
    :return: MSE and PSNR
    """
    mse = tf.reduce_mean(
        tf.math.squared_difference(ground_truth, prediction), axis=[1, 2, 3]
    )
    psnr = 10.0 * (tf.math.log(1.0 / mse) / tf.math.log(10.0))
    return mse, psnr


@tf.function
def compute_loss(
    ground_truth: tf.Tensor,
    prediction: tf.Tensor,
    loss_weights: Dict[int, float] = COLOUR_WEIGHTS,
) -> Tuple[Dict[int, tf.Tensor], Dict[int, tf.Tensor]]:
    """
    Computes the loss function and the associated PSNR for all channels
    :param ground_truth: Ground-truth tensor
    :param prediction: Test tensor
    :param loss_weights: Weights used to compute the average across all channels
    :return: Channel-wise loss and channel-wise PSNR
    """
    mask = ground_truth[:, :, :, 6:]
    ground_truth = ground_truth[:, :, :, :6]
    ground_truth = tf.multiply(ground_truth, mask)
    prediction = tf.multiply(prediction, mask)

    y_orig = de_interleave_luma(ground_truth[:, :, :, :4])
    y_pred = de_interleave_luma(prediction[:, :, :, :4])
    y_mse, y_psnr = compute_metrics(y_orig, y_pred)

    cb_mse, cb_psnr = compute_metrics(
        ground_truth[:, :, :, 4:5], prediction[:, :, :, 4:5]
    )
    cr_mse, cr_psnr = compute_metrics(
        ground_truth[:, :, :, 5:6], prediction[:, :, :, 5:6]
    )

    y_weight = loss_weights[Colour.Y]
    cb_weight = loss_weights[Colour.Cb]
    cr_weight = loss_weights[Colour.Cr]

    mse = y_weight * y_mse + cb_weight * cb_mse + cr_weight * cr_mse
    psnr = y_weight * y_psnr + cb_weight * cb_psnr + cr_weight * cr_psnr

    mse = {Colour.Y: y_mse, Colour.Cb: cb_mse, Colour.Cr: cr_mse, Colour.YCbCr: mse}
    psnr = {
        Colour.Y: y_psnr,
        Colour.Cb: cb_psnr,
        Colour.Cr: cr_psnr,
        Colour.YCbCr: psnr,
    }

    return mse, psnr


@tf.function
def compute_psnr_gain(
    test_psnr: Dict[int, tf.Tensor], base_psnr: Dict[int, tf.Tensor]
) -> Dict[int, tf.Tensor]:
    """
    Computes the PSNR gain (delta PSNR = filtered reconstruction PSNR - VTM reconstruction PSNR).
    Note that if any input PSNR is infinite, the PSNR gain is zero
    :param test_psnr: PSNR of the filtered reconstruction
    :param base_psnr: PSNR of the VTM reconstruction
    :return: PSNR gain
    """
    psnr_gain = {}
    for colour in test_psnr.keys():
        diff = test_psnr[colour] - base_psnr[colour]
        is_inf = tf.reduce_any(
            [tf.math.is_inf(test_psnr[colour]), tf.math.is_inf(base_psnr[colour])],
            axis=0,
        )
        psnr_gain[colour] = tf.where(is_inf, 0.0, diff)
    return psnr_gain


def compute_epoch_metrics(
    batch_metrics: Dict[int, Dict[int, tf.metrics.Mean]],
    epoch_metrics: Dict[int, Dict[int, int]],
) -> None:
    """
    Computes the epoch metrics
    :param batch_metrics: Batch metrics before accumulation
    :param epoch_metrics: Epoch metrics
    """
    for colour in range(Colour.NUM_COLOURS):
        for metric in range(Metric.NUM_METRICS):
            epoch_metrics[colour][metric] = batch_metrics[colour][metric].result()
            batch_metrics[colour][metric].reset_states()
