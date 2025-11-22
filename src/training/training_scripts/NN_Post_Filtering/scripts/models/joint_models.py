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

from typing import Dict, List, Tuple

import tensorflow as tf

from models.base_model import BaseModel
from util import Colour
from util.image_ops import add_zeros_to_image
from util.metrics import compute_loss, compute_psnr_gain


class JointModels(BaseModel):
    def __init__(
        self,
        base_model_dirs: List[str],
        epochs: int,
        lr: float,
        batch_size: int,
        block_size: int,
        pad_size: int,
        output_dir: str,
    ) -> None:
        super().__init__(
            "fine-tuning",
            base_model_dirs,
            epochs,
            lr,
            batch_size,
            block_size,
            pad_size,
            output_dir,
        )

    @tf.function
    def step(
        self, input_data: tf.Tensor, label_data: tf.Tensor, train: bool
    ) -> Tuple[
        Dict[int, Dict[int, tf.Tensor]],
        Dict[int, Dict[int, tf.Tensor]],
        Dict[int, Dict[int, tf.Tensor]],
        Dict[int, Dict[int, tf.Tensor]],
    ]:
        input_data = add_zeros_to_image(input_data)

        vtm_psnrs = {}
        base_psnrs = {}

        for model_idx in self._base_models:
            vtm_psnrs[model_idx], base_psnrs[model_idx] = self.compute_base_metrics(
                self._base_models[model_idx], input_data, label_data
            )

        if train:
            variables = []
            for model_idx in self._models:
                variables.append(self._models[model_idx].variables)

            with tf.GradientTape(persistent=True) as tape:
                tape.watch(variables)
                predictions = {}
                pred_mses = {}
                pred_psnrs = {}
                delta_psnrs_wrt_vtm = {}
                delta_psnrs_wrt_base = {}
                losses = {}
                losses_exp = []

                for model_idx in self._models:
                    predictions[model_idx] = self._models[model_idx](input_data)
                    pred_mses[model_idx], pred_psnrs[model_idx] = compute_loss(
                        label_data, predictions[model_idx]
                    )
                    delta_psnrs_wrt_vtm[model_idx] = compute_psnr_gain(
                        pred_psnrs[model_idx], vtm_psnrs[model_idx]
                    )
                    delta_psnrs_wrt_base[model_idx] = compute_psnr_gain(
                        pred_psnrs[model_idx], base_psnrs[model_idx]
                    )
                    losses_exp.append(tf.math.exp(-pred_mses[model_idx][Colour.YCbCr]))
                loss_exp_all = tf.math.add_n(losses_exp)

                # loss weights
                for model_idx, loss_exp in enumerate(losses_exp):
                    alpha = tf.math.divide(loss_exp, loss_exp_all)
                    losses[model_idx] = tf.nn.compute_average_loss(
                        tf.math.multiply(alpha, pred_mses[model_idx][Colour.YCbCr]),
                        global_batch_size=self._batch_size,
                    )

            # update gradients
            for model_idx in losses:
                gradients = tape.gradient(losses[model_idx], variables[model_idx])
                self._optimiser.apply_gradients(zip(gradients, variables[model_idx]))

            del tape
        else:
            predictions = {}
            pred_mses = {}
            pred_psnrs = {}
            delta_psnrs_wrt_vtm = {}
            delta_psnrs_wrt_base = {}

            for model_idx in self._models:
                predictions[model_idx] = self._models[model_idx](input_data)
                pred_mses[model_idx], pred_psnrs[model_idx] = compute_loss(
                    label_data, predictions[model_idx]
                )
                delta_psnrs_wrt_vtm[model_idx] = compute_psnr_gain(
                    pred_psnrs[model_idx], vtm_psnrs[model_idx]
                )
                delta_psnrs_wrt_base[model_idx] = compute_psnr_gain(
                    pred_psnrs[model_idx], base_psnrs[model_idx]
                )

        return pred_mses, pred_psnrs, delta_psnrs_wrt_vtm, delta_psnrs_wrt_base
