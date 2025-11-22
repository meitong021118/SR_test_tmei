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

import math
from typing import Dict, Tuple

import torch
from torch import Tensor

from common.util import COLOUR_WEIGHT, Colour


def compute_sample_loss_psnr(
    ground_truth: Tensor, prediction: Tensor, loss_func
) -> Tuple[Tensor, Tensor, Tensor]:
    """
    Computes the MSE and PSNR per sample
    :param ground_truth: Ground-truth
    :param prediction: Prediction
    :param loss_func: Loss function
    :return: MSE, PSNR and mask that indicates what PSNR values are valid (not inf nor nan)
    """

    label, loss = loss_func(ground_truth, prediction)

    if label == "MSE":
        psnr = 10.0 * (torch.log(1.0 / loss) / math.log(10.0))
    else:
        mse = torch.mean((ground_truth - prediction) ** 2, dim=(1, 2, 3))
        psnr = 10.0 * (torch.log(1.0 / mse) / math.log(10.0))

    psnr, mask = zero_out_inf_nan(psnr)
    return loss, psnr, mask


def zero_out_negative(in_tensor: Tensor) -> Tuple[Tensor, Tensor]:
    """
    Zeroes out values in the input tensor that are negative
    :param in_tensor: Input tensor
    :return: Tensor with zero on those positions where there was previously a negative value. Also a mask that
    indicates what are the valid values in the tensor
    """
    out_tensor = torch.where(in_tensor < 0.0, 0.0, in_tensor)
    mask = torch.where(in_tensor > 0.0, 1.0, 0.0)
    return out_tensor, mask


def zero_out_inf_nan(in_tensor: Tensor) -> Tuple[Tensor, Tensor]:
    """
    Zeroes out values in the input tensor that are either inf or nan
    :param in_tensor: Input tensor
    :return: Tensor with zero on those positions where there was previously an inf or nan value. Also a mask that
    indicates what are the valid values in the tensor
    """
    condition = torch.logical_or(torch.isinf(in_tensor), torch.isnan(in_tensor))
    out_tensor = torch.where(condition, 0.0, in_tensor)
    mask = torch.where(condition, 0.0, 1.0)
    return out_tensor, mask


def compute_loss_psnr(
    ground_truth: Dict,
    prediction_Y: Tensor,
    prediction_U: Tensor,
    prediction_V: Tensor,
    loss_func,
) -> Tuple[Tensor, Tensor, Tensor]:
    """
    Computes both the Loss and PSNR colour- and sample-wise
    :param ground_truth: Ground-truth
    :param prediction: Prediction
    :param loss_func: Loss function
    :return: MSE, PSNR and a mask. The mask indicates for which samples the PSNR is valid (not inf nor nan)
    """

    y_orig = ground_truth["orig_Y"]
    cb_orig = ground_truth["orig_U"]
    cr_orig = ground_truth["orig_V"]

    y_pred = torch.multiply(prediction_Y, ground_truth["mask_Y"])
    cb_pred = torch.multiply(prediction_U, ground_truth["mask_U"])
    cr_pred = torch.multiply(prediction_V, ground_truth["mask_V"])

    loss = [0.0] * (Colour.YCbCr + 1)
    psnr = [0.0] * (Colour.YCbCr + 1)
    mask = [0.0] * (Colour.YCbCr + 1)

    loss[Colour.Y], psnr[Colour.Y], mask[Colour.Y] = compute_sample_loss_psnr(
        y_pred, y_orig, loss_func
    )
    loss[Colour.Cb], psnr[Colour.Cb], mask[Colour.Cb] = compute_sample_loss_psnr(
        cb_pred, cb_orig, loss_func
    )
    loss[Colour.Cr], psnr[Colour.Cr], mask[Colour.Cr] = compute_sample_loss_psnr(
        cr_pred, cr_orig, loss_func
    )

    y_weight = COLOUR_WEIGHT[Colour.Y]
    cb_weight = COLOUR_WEIGHT[Colour.Cb]
    cr_weight = COLOUR_WEIGHT[Colour.Cr]

    loss[Colour.YCbCr] = (
        y_weight * loss[Colour.Y]
        + cb_weight * loss[Colour.Cb]
        + cr_weight * loss[Colour.Cr]
    )
    psnr[Colour.YCbCr] = (
        y_weight * psnr[Colour.Y]
        + cb_weight * psnr[Colour.Cb]
        + cr_weight * psnr[Colour.Cr]
    )

    loss = torch.stack(loss)
    psnr = torch.stack(psnr)

    mask[Colour.YCbCr] = mask[Colour.Y] * mask[Colour.Cb] * mask[Colour.Cr]
    mask = torch.stack(mask)

    return loss, psnr, mask


def mse_loss(orig, pred):
    return "MSE", torch.mean((orig - pred) ** 2, dim=(1, 2, 3))


def mae_loss(orig, pred):
    return "MAE", torch.mean(torch.abs(orig - pred), dim=(1, 2, 3))


LOSS_OP = {
    "mse": mse_loss,
    "mae": mae_loss,
}
