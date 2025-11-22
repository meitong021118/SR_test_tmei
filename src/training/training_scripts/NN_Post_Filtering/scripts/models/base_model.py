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
import sys
import time
from abc import ABC, abstractmethod
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Tuple, Union

import tensorflow as tf

from models.filter_with_multipliers import FilterWithMultipliers, Multiplier
from util import Colour, Metric
from util.logging import log_epoch_metrics, save_time, TIME_FORMAT
from util.metrics import compute_loss, compute_epoch_metrics


class BaseModel(ABC):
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
        """
        Constructor
        :param stage: training stage, i.e. fine-tuning or over-fitting
        :param base_model_dirs: List of base model directories
        :param epochs: Epochs
        :param lr: Learning rate
        :param batch_size: Batch size
        :param block_size: Block size (without padding)
        :param pad_size: Padding size
        :param output_dir: Output directory for the log files and trained model
        """
        self._is_fine_tuning = stage == "fine-tuning"

        self._num_models = len(base_model_dirs)
        self._models = {}
        self._base_models = {}
        base_model_names = [""] * self._num_models

        for model_idx in range(self._num_models):
            base_model_dir = base_model_dirs[model_idx]
            self._base_models[model_idx] = tf.saved_model.load(base_model_dir)
            base_model_names[model_idx] = Path(base_model_dir).name

            if self._is_fine_tuning:
                self._models[model_idx] = tf.saved_model.load(base_model_dir)
            else:
                self._models[model_idx] = tf.keras.models.load_model(
                    base_model_dir,
                    custom_objects={
                        "FilterWithMultipliers": FilterWithMultipliers,
                        "Multiplier": Multiplier,
                    },
                )

        self._epochs = epochs
        self._lr = lr
        self._optimiser = tf.optimizers.Adam(self._lr)
        self._batch_size = batch_size

        self._block_size = block_size
        self._pad_size = pad_size

        self._output_dir = output_dir
        os.makedirs(self._output_dir, exist_ok=True)

        self._model_output_dirs = {}
        self._log_dirs = {}
        self._log_files = {}
        self._model_dirs = {}

        self._train_summary = {}
        self._valid_summary = {}

        self._define_output_files(base_model_names)
        self._initialise_metrics()

    def _define_output_files(self, base_model_names: List[str]) -> None:
        """
        Defines the output directories and files: training output directory, summary directories,
        output SavedModel directory and training time file
        :param base_model_names:
        """
        self._time_file = os.path.join(self._output_dir, "train_time.csv")

        model_type = "finetuned" if self._is_fine_tuning else "overfitted"

        log_dirs = {}

        for idx, base_model_name in enumerate(base_model_names):
            self._model_output_dirs[idx] = os.path.join(
                self._output_dir, f"{model_type}_{base_model_name}"
            )
            log_dirs[idx] = os.path.join(
                self._model_output_dirs[idx],
                f"{base_model_name}_{self._lr}_{self._batch_size}",
            )
            self._log_files[idx] = os.path.join(
                self._model_output_dirs[idx], "training.csv"
            )
            self._model_dirs[idx] = os.path.join(
                self._model_output_dirs[idx], "OutputModel"
            )

            self._train_summary[idx] = tf.summary.create_file_writer(
                log_dirs[idx] + "_train"
            )

            if self._is_fine_tuning:
                self._valid_summary[idx] = tf.summary.create_file_writer(
                    log_dirs[idx] + "_valid"
                )

    def _initialise_metrics(self) -> None:
        """
        Initialises the training and validation metrics batch- and epoch-wise
        """
        self._train_batch_metrics = {}
        self._train_epoch_metrics = {}

        if self._is_fine_tuning:
            self._valid_batch_metrics = {}
            self._valid_epoch_metrics = {}

        for model_idx in range(self._num_models):
            self._train_batch_metrics[model_idx] = {}
            self._train_epoch_metrics[model_idx] = {}

            if self._is_fine_tuning:
                self._valid_batch_metrics[model_idx] = {}
                self._valid_epoch_metrics[model_idx] = {}

            for colour in range(Colour.NUM_COLOURS):
                self._train_batch_metrics[model_idx][colour] = {}
                self._train_epoch_metrics[model_idx][colour] = {}

                if self._is_fine_tuning:
                    self._valid_batch_metrics[model_idx][colour] = {}
                    self._valid_epoch_metrics[model_idx][colour] = {}

                for metric in range(Metric.NUM_METRICS):
                    self._train_batch_metrics[model_idx][colour][
                        metric
                    ] = tf.metrics.Mean()
                    self._train_epoch_metrics[model_idx][colour][metric] = 0

                    if self._is_fine_tuning:
                        self._valid_batch_metrics[model_idx][colour][
                            metric
                        ] = tf.metrics.Mean()
                        self._valid_epoch_metrics[model_idx][colour][metric] = 0

    def compute_base_metrics(
        self, base_model: tf.keras.Model, input_data: tf.Tensor, label_data: tf.Tensor
    ) -> Tuple[Dict[int, tf.Tensor], Dict[int, tf.Tensor]]:
        """
        Computes PSNR for the VTM reconstruction and the initial model
        :param base_model: Base model (before any fine-tuning or over-fitting takes place)
        :param input_data: 4D tensor that includes the reconstruction, QP and boundary strength
        :param label_data: Ground truth
        :return: VTM PSNR and base model PSNR (sample-wise [B])
        """
        _, vtm_psnr = compute_loss(
            label_data,
            input_data[
                :,
                self._pad_size // 2 : self._pad_size // 2 + self._block_size,
                self._pad_size // 2 : self._pad_size // 2 + self._block_size,
                :6,
            ],
        )

        base_prediction = base_model(input_data)
        _, base_psnr = compute_loss(label_data, base_prediction)
        return vtm_psnr, base_psnr

    @abstractmethod
    def step(
        self, input_data: tf.Tensor, label_data: tf.Tensor, train: bool
    ) -> Tuple[
        Union[Dict[int, tf.Tensor], List[tf.Tensor]],
        Union[Dict[int, tf.Tensor], List[tf.Tensor]],
        Union[Dict[int, tf.Tensor], List[tf.Tensor]],
        Union[Dict[int, tf.Tensor], List[tf.Tensor]],
    ]:
        """
        Step (training and evaluation)
        :param input_data: Input data
        :param label_data: Ground-truth data
        :param train: Is this a training step?
        :return: MSE, PSNR, delta PSNR wrt VTM, delta PSNR wrt base model
        """
        raise NotImplementedError("Please Implement this method")

    def _update_batch_metrics(
        self,
        batch_metrics: Dict[int, Dict[int, tf.metrics.Mean]],
        mse: Dict[int, tf.Tensor],
        psnr: Dict[int, tf.Tensor],
        delta_psnr_wrt_vtm: Dict[int, tf.Tensor],
        delta_psnr_wrt_to_base: Dict[int, tf.Tensor],
    ) -> None:
        """
        Updates the batch metrics
        :param mse: MSE
        :param psnr: PSNR
        :param delta_psnr_wrt_vtm: PSNR NN reconstruction - PSNR VTM reconstruction
        :param delta_psnr_wrt_to_base: PSNR NN reconstruction - PSNR base NN reconstruction
        """
        for colour in range(Colour.NUM_COLOURS):
            # check if psnr is not inf
            is_psnr_not_inf = tf.math.logical_not(tf.math.is_inf(psnr[colour]))

            batch_metrics[colour][Metric.LOSS].update_state(
                tf.nn.compute_average_loss(
                    mse[colour], global_batch_size=self._batch_size
                )
            )
            batch_metrics[colour][Metric.PSNR].update_state(
                tf.reduce_mean(tf.ragged.boolean_mask(psnr[colour], is_psnr_not_inf))
            )
            batch_metrics[colour][Metric.DELTA_PSNR_WRT_VTM].update_state(
                tf.nn.compute_average_loss(
                    delta_psnr_wrt_vtm[colour], global_batch_size=self._batch_size
                )
            )
            batch_metrics[colour][Metric.DELTA_PSNR_WRT_BASE].update_state(
                tf.nn.compute_average_loss(
                    delta_psnr_wrt_to_base[colour], global_batch_size=self._batch_size
                )
            )

    def train_loop(
        self, train_dataset: tf.data.Dataset, valid_dataset: tf.data.Dataset = None
    ) -> None:
        """
        Train loop. The input data is already batched in the form (input_data, label_data)
        :param train_dataset: Training data
        :param valid_dataset: Validation data
        """
        best_epoch_metric = [sys.float_info.max] * self._num_models
        curr_epoch_metric = [0] * self._num_models
        num_no_improvements = [0] * self._num_models
        limit_epochs_no_improvements = int(self._epochs * 0.5)

        start_time = time.strftime(TIME_FORMAT)
        last_time = start_time

        for epoch in range(self._epochs):
            for input_data, label_data in train_dataset:
                mses, psnrs, delta_psnrs_wrt_vtm, delta_psnrs_wrt_base = self.step(
                    input_data, label_data, True
                )
                for model_idx in range(self._num_models):
                    self._update_batch_metrics(
                        self._train_batch_metrics[model_idx],
                        mses[model_idx],
                        psnrs[model_idx],
                        delta_psnrs_wrt_vtm[model_idx],
                        delta_psnrs_wrt_base[model_idx],
                    )

            for model_idx in range(self._num_models):
                compute_epoch_metrics(
                    self._train_batch_metrics[model_idx],
                    self._train_epoch_metrics[model_idx],
                )
                log_epoch_metrics(
                    self._train_summary[model_idx],
                    self._train_epoch_metrics[model_idx],
                    epoch,
                )
                curr_epoch_metric[model_idx] = self._train_epoch_metrics[model_idx][
                    Colour.YCbCr
                ][Metric.LOSS]

            if valid_dataset is not None:
                for input_data, label_data in valid_dataset:
                    mses, psnrs, delta_psnrs_wrt_vtm, delta_psnrs_wrt_base = self.step(
                        input_data, label_data, False
                    )
                    for model_idx in range(self._num_models):
                        self._update_batch_metrics(
                            self._valid_batch_metrics[model_idx],
                            mses[model_idx],
                            psnrs[model_idx],
                            delta_psnrs_wrt_vtm[model_idx],
                            delta_psnrs_wrt_base[model_idx],
                        )

                for model_idx in range(self._num_models):
                    compute_epoch_metrics(
                        self._valid_batch_metrics[model_idx],
                        self._valid_epoch_metrics[model_idx],
                    )
                    log_epoch_metrics(
                        self._valid_summary[model_idx],
                        self._valid_epoch_metrics[model_idx],
                        epoch,
                    )

                    curr_epoch_metric[model_idx] = self._valid_epoch_metrics[model_idx][
                        Colour.YCbCr
                    ][Metric.LOSS]

            end_training = True
            for model_idx in range(self._num_models):
                if curr_epoch_metric[model_idx] < best_epoch_metric[model_idx]:
                    tf.saved_model.save(
                        self._models[model_idx], self._model_dirs[model_idx]
                    )
                    best_epoch_metric[model_idx] = curr_epoch_metric[model_idx]
                    num_no_improvements[model_idx] = 0
                else:
                    num_no_improvements[model_idx] += 1

                end_training = end_training and (
                    num_no_improvements[model_idx] == limit_epochs_no_improvements
                )

            curr_time = time.strftime(TIME_FORMAT)
            epoch_duration = datetime.strptime(
                curr_time, TIME_FORMAT
            ) - datetime.strptime(last_time, TIME_FORMAT)
            last_time = curr_time
            print(
                f'Epoch: {epoch}; Performance: {", ".join([str(v.numpy()) for v in curr_epoch_metric])}; Time: {epoch_duration}'
            )

            if end_training:
                print("Training ended earlier!")
                break

        end_time = time.strftime(TIME_FORMAT)
        save_time(self._time_file, start_time, end_time)
