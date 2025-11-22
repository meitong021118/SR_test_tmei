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


class SingleModel(BaseModel):
    def __init__(
        self,
        stage: str,
        base_model_dirs: List[str],
        epochs: int,
        lr: float,
        batch_size: int,
        block_size: int,
        pad_size: int,
        output_dir: str,
    ) -> None:
        super().__init__(
            stage,
            base_model_dirs,
            epochs,
            lr,
            batch_size,
            block_size,
            pad_size,
            output_dir,
        )

    def step(
        self, input_data: tf.Tensor, label_data: tf.Tensor, train: bool
    ) -> Tuple[
        List[Dict[int, tf.Tensor]],
        List[Dict[int, tf.Tensor]],
        List[Dict[int, tf.Tensor]],
        List[Dict[int, tf.Tensor]],
    ]:
        input_data = add_zeros_to_image(input_data)

        vtm_psnr, base_psnr = self.compute_base_metrics(
            self._base_models[0], input_data, label_data
        )

        if train:
            with tf.GradientTape() as tape:
                prediction = self._models[0](input_data)
                pred_mse, pred_psnr = compute_loss(label_data, prediction)

                delta_psnr_wrt_vtm = compute_psnr_gain(pred_psnr, vtm_psnr)
                delta_psnr_wrt_base = compute_psnr_gain(pred_psnr, base_psnr)

                loss = tf.nn.compute_average_loss(
                    pred_mse[Colour.YCbCr], global_batch_size=self._batch_size
                )

                if self._is_fine_tuning:
                    variables = tape.watched_variables()
                else:
                    variables = [
                        v for v in tape.watched_variables() if "multiplier" in v.name
                    ]

            gradients = tape.gradient(loss, variables)
            self._optimiser.apply_gradients(zip(gradients, variables))
            del tape
        else:
            prediction = self._models[0](input_data)
            pred_mse, pred_psnr = compute_loss(label_data, prediction)

            delta_psnr_wrt_vtm = compute_psnr_gain(pred_psnr, vtm_psnr)
            delta_psnr_wrt_base = compute_psnr_gain(pred_psnr, base_psnr)

        return [pred_mse], [pred_psnr], [delta_psnr_wrt_vtm], [delta_psnr_wrt_base]
