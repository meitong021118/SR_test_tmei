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

from collections import OrderedDict
from typing import Dict, Tuple

import os
import numpy as np
from pathlib import Path
import torch
from torch import Tensor, nn

from common.models import load_torch_model
from common.util import DEVICE, Colour
from common.util.file_system import check_file
from common.util.logger import Logger
from common.util.metrics import LOSS_OP, compute_loss_psnr, zero_out_negative


class Trainer:
    def __init__(
        self,
        model_config: Dict,
        lr: float,
        lr_patience: int,
        lr_gamma: float,
        weight_decay: float,
        block_size: int,
        border_size: int,
        base_nn_params: str,
        nn_params: str,
        optimiser_params: str,
        scheduler_params: str,
        loss_op: str,
        stop_patience: int,
        freq_save_ckpt: int,
        output_dir: str,
        select_layer: bool,
        decp_id: str,
    ):
        torch.manual_seed(1234)
        np.random.seed(1234)

        self._select_layer = select_layer
        self._y_block_size = block_size
        self._uv_block_size = block_size // 2
        self._y_border_size = border_size
        self._uv_border_size = border_size // 2

        self._model = load_torch_model(model_config["model"]["adaptive_path"], model_config)
        self._base_model = load_torch_model(model_config["model"]["adaptive_path"], model_config)

        # PreConfig Decp
        print(f"Modified model structure into decomposed shape, Type: {decp_id}")
        for name, layer in self._model.named_modules():
            if "_mul" in name:
                layer.set_decp(decp_id)
        for name, layer in self._base_model.named_modules():
            if "_mul" in name:
                layer.set_decp(decp_id)

        self._model = nn.DataParallel(self._model).to(DEVICE)
        self._base_model = nn.DataParallel(self._base_model).to(DEVICE)

        self._logger = Logger(output_dir, stop_patience)
        self._trainable_parameter_names = self._get_trainable_parameter_names(nn_params)
        self._trainable_parameters = self._initialise_training()

        self._optimiser = torch.optim.Adam(
            self._trainable_parameters, lr=lr, weight_decay=weight_decay
        )

        self._lr_scheduler = torch.optim.lr_scheduler.ReduceLROnPlateau(
            self._optimiser, patience=lr_patience, verbose=True, factor=lr_gamma
        )
        self.freq_save_ckpt = freq_save_ckpt
        self._loss_op = LOSS_OP[loss_op]

        self._load_models(base_nn_params, nn_params, optimiser_params, scheduler_params)

    def _get_trainable_parameter_names(self, nn_params):
        param_names = []

        # try to load from txt file, stored after online selection
        if nn_params:
            param_names = self._logger.load_param_names()

        # if not store parameter names before, then param can be overfitted when multipliers are different from initialized values
        if len(param_names) == 0 and nn_params:
            check_file(nn_params)
            parameters = torch.load(nn_params)
            for name in parameters:
                if ".multiplier" in name and not (parameters[name] == 1.0).all():
                    param_names.append(name)

        # if nn_param is None or all multipliers are not overfitted, then return names of all multipliers
        if len(param_names) == 0:
            for name, _ in self._model.module.named_parameters():
                if ".multiplier" in name:
                    param_names.append(name)

        return param_names

    def _initialise_training(self):
        trainable_parameters = []
        for name, param in self._model.module.named_parameters():
            if name not in self._trainable_parameter_names:
                param.requires_grad = False
            else:
                trainable_parameters.append(param)

        for name, param in self._base_model.named_parameters():
            param.requires_grad = False
        self._base_model.eval()
        print("num of trainable terms", len(trainable_parameters))
        return trainable_parameters

    def _load_models(
        self,
        base_nn_params: str,
        nn_params: str,
        optimiser_params: str,
        scheduler_params: str,
    ) -> None:
        check_file(base_nn_params)

        src_params = torch.load(base_nn_params)
        tmp_params = OrderedDict()
        dst_params = OrderedDict()

        for name, value in self._base_model.module.state_dict().items():
            if "multiplier" not in name:
                tmp_params[name] = value

        for src_param, dst_param in zip(src_params.keys(), tmp_params.keys()):
            dst_params[dst_param] = src_params[src_param]

        self._base_model.module.load_state_dict(dst_params, strict=False)
        print(f"Base model params loaded from {base_nn_params}")

        if nn_params is None:
            self._model.module.load_state_dict(dst_params, strict=False)
            print(f"Model params loaded from {base_nn_params}")
        else:
            check_file(nn_params)
            self._model.module.load_state_dict(torch.load(nn_params))
            print(f"Model params loaded from {nn_params}")

        if optimiser_params is not None:
            check_file(optimiser_params)
            self._optimiser.load_state_dict(torch.load(optimiser_params))
            print(f"Optimiser params loaded from {optimiser_params}")

        if scheduler_params is not None:
            check_file(scheduler_params)
            self._lr_scheduler.load_state_dict(torch.load(scheduler_params))
            print(f"Scheduler params loaded from {scheduler_params}")

    def _compute_base_metrics(
        self,
        input_data: Dict,
        label_data: Dict,
        use_multiplier: Tensor,
        cond_target_value: Tensor,
        loss_op,
    ) -> Tuple[Tensor, Tensor, Tensor]:
        """
        Computes PSNR for the VTM reconstruction and the initial model
        :param input_data: 4D tensor that includes the reconstruction, QP and boundary strength
        :param label_data: Ground truth
        :param loss_op: loss function
        :return: PSNR (sample-wise [B])
        """
        reco_Y = input_data["rec_before_dbf_Y"][
            :,
            :,
            self._y_border_size : self._y_border_size + self._y_block_size,
            self._y_border_size : self._y_border_size + self._y_block_size,
        ]
        reco_U = input_data["rec_before_dbf_U"][
            :,
            :,
            self._uv_border_size : self._uv_border_size + self._uv_block_size,
            self._uv_border_size : self._uv_border_size + self._uv_block_size,
        ]
        reco_V = input_data["rec_before_dbf_V"][
            :,
            :,
            self._uv_border_size : self._uv_border_size + self._uv_block_size,
            self._uv_border_size : self._uv_border_size + self._uv_block_size,
        ]

        prediction = self._base_model(input_data, use_multiplier, cond_target_value)

        _, _, h, w = prediction[0].shape

        if w == 128 and h == 128:
            prediction_Y = prediction[0]
            prediction_U, prediction_V = prediction[1].split([1, 1], dim=1)
        else:
            prediction_Y = prediction[0][
                :,
                :,
                self._y_border_size : self._y_border_size + self._y_block_size,
                self._y_border_size : self._y_border_size + self._y_block_size,
            ]
            prediction_U, prediction_V = prediction[1][
                :,
                :,
                self._uv_border_size : self._uv_border_size + self._uv_block_size,
                self._uv_border_size : self._uv_border_size + self._uv_block_size,
            ].split([1, 1], dim=1)

        _, vtm_psnr, vtm_mask = compute_loss_psnr(
            label_data, reco_Y, reco_U, reco_V, loss_op
        )
        _, base_psnr, base_mask = compute_loss_psnr(
            label_data, prediction_Y, prediction_U, prediction_V, loss_op
        )

        return vtm_psnr, vtm_mask, base_psnr, base_mask

    def _select_parameters_to_be_overfitted(self, top_k_luma, top_k_chroma) -> None:
        """
        Selects the parameters to be over-fitted based on the l1-norm of the weight-update (normalised by the number of units
        in the tensor). The highest top_K parameters out of the variable_lists are selected.

        :param top_k: The number of parameters to be selected
        """
        energy_luma = []
        energy_chroma = []
        var_names_luma = []
        var_names_chroma = []
        for (org_name, org_param), (new_name, new_param) in zip(
            self._base_model.module.named_parameters(),
            self._model.module.named_parameters(),
        ):
            assert org_name == new_name, "The models have different variables"
            num_ele = torch.numel(org_param)
            if "y_path" in new_name:
                energy_luma.append(
                    torch.sum(torch.abs(new_param - org_param)) / num_ele
                )
                var_names_luma.append(org_name)
            elif "uv_path" in new_name:
                energy_chroma.append(
                    torch.sum(torch.abs(new_param - org_param)) / num_ele
                )
                var_names_chroma.append(org_name)

        energy_luma = torch.Tensor(energy_luma)
        _, e_idx = torch.topk(energy_luma, k=top_k_luma)
        var_names_luma = [var_names_luma[idx] for idx in e_idx]

        energy_chroma = torch.Tensor(energy_chroma)
        _, e_idx = torch.topk(energy_chroma, k=top_k_chroma)
        var_names_chroma = [var_names_chroma[idx] for idx in e_idx]

        var_names = var_names_luma + var_names_chroma

        # reset model
        self._model.module.load_state_dict(self._base_model.module.state_dict())
        self._trainable_parameters = []
        for name, param in self._model.module.named_parameters():
            # multiplier
            if name in var_names:
                self._trainable_parameters.append(param)
            else:
                param.requires_grad = False

        self._optimiser = torch.optim.Adam(
            self._trainable_parameters,
            lr=self._optimiser.param_groups[0]["lr"],
            weight_decay=self._optimiser.param_groups[0]["weight_decay"],
        )

        # store parameter names
        self._logger.save_param_names(var_names)

    def train_one_epoch(self, epoch: int, dataloader) -> None:
        avg_loss = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_psnr = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_delta_psnr_wrt_vtm = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_delta_psnr_wrt_base = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        num_elements = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_positive_delta_psnr_wrt_vtm = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        num_elements_positive_psnr = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        use_multiplier = torch.ones(1).to(DEVICE)
        cond_target_value = torch.ones(1).to(DEVICE)

        for batch_idx, (input_data, label_data) in enumerate(dataloader):
            for k, v in input_data.items():
                input_data[k] = v.to(DEVICE)
            for k, v in label_data.items():
                label_data[k] = v.to(DEVICE)

            vtm_psnr, vtm_mask, base_psnr, base_mask = self._compute_base_metrics(
                input_data, label_data, use_multiplier, cond_target_value, self._loss_op
            )

            self._optimiser.zero_grad()
            prediction = self._model(input_data, use_multiplier, cond_target_value)
            _, _, h, w = prediction[0].shape

            if w == 128 and h == 128:
                pred_Y = prediction[0]
                pred_U, pred_V = prediction[1].split([1, 1], dim=1)
            else:
                pred_Y = prediction[0][
                    :,
                    :,
                    self._y_border_size : self._y_border_size + self._y_block_size,
                    self._y_border_size : self._y_border_size + self._y_block_size,
                ]
                pred_U, pred_V = prediction[1][
                    :,
                    :,
                    self._uv_border_size : self._uv_border_size + self._uv_block_size,
                    self._uv_border_size : self._uv_border_size + self._uv_block_size,
                ].split([1, 1], dim=1)

            pred_loss, pred_psnr, pred_mask = compute_loss_psnr(
                label_data, pred_Y, pred_U, pred_V, self._loss_op
            )
            loss = torch.mean(pred_loss[Colour.YCbCr])
            loss.backward()
            self._optimiser.step()

            mask = vtm_mask * base_mask * pred_mask

            vtm_psnr *= mask
            base_psnr *= mask
            pred_psnr *= mask
            delta_psnr_wrt_vtm = pred_psnr - vtm_psnr
            delta_psnr_wrt_base = pred_psnr - base_psnr

            positive_delta_psnr_wrt_vtm = [0.0] * (Colour.YCbCr + 1)
            pp_mask = [0.0] * (Colour.YCbCr + 1)

            for color in range(Colour.YCbCr + 1):
                positive_delta_psnr_wrt_vtm[color], pp_mask[color] = zero_out_negative(
                    delta_psnr_wrt_vtm[color]
                )

            positive_delta_psnr_wrt_vtm = torch.stack(positive_delta_psnr_wrt_vtm)
            pp_mask = torch.stack(pp_mask)

            num_elements_positive_psnr += torch.sum(pp_mask, dim=1)
            num_elements += torch.sum(mask, dim=1)
            avg_loss += torch.sum(pred_loss, dim=1)
            avg_psnr += torch.sum(pred_psnr, dim=1)
            avg_delta_psnr_wrt_vtm += torch.sum(delta_psnr_wrt_vtm, dim=1)
            avg_delta_psnr_wrt_base += torch.sum(delta_psnr_wrt_base, dim=1)
            avg_positive_delta_psnr_wrt_vtm += torch.sum(
                positive_delta_psnr_wrt_vtm, dim=1
            )

        avg_loss /= len(dataloader) * dataloader.batch_size
        avg_psnr /= num_elements
        avg_delta_psnr_wrt_vtm /= num_elements
        avg_delta_psnr_wrt_base /= num_elements
        avg_positive_delta_psnr_wrt_vtm /= num_elements_positive_psnr
        portion_positive_delta_psnr = num_elements_positive_psnr / num_elements

        avg_loss = avg_loss.tolist()
        avg_psnr = avg_psnr.tolist()
        avg_delta_psnr_wrt_vtm = avg_delta_psnr_wrt_vtm.tolist()
        avg_delta_psnr_wrt_base = avg_delta_psnr_wrt_base.tolist()
        avg_positive_delta_psnr_wrt_vtm = avg_positive_delta_psnr_wrt_vtm.tolist()
        portion_positive_delta_psnr = portion_positive_delta_psnr.tolist()

        self._logger.log_metrics(
            epoch,
            0,
            avg_loss,
            avg_psnr,
            avg_delta_psnr_wrt_vtm,
            avg_delta_psnr_wrt_base,
            avg_positive_delta_psnr_wrt_vtm,
            portion_positive_delta_psnr,
        )
        return avg_loss[Colour.YCbCr]

    def train_loop(
        self,
        start_epoch: int,
        max_epochs: int,
        train_dataloader,
        num_trainable_parameters: int,
    ):
        print(f"Starting at epoch {start_epoch}...")
        self._model.train(True)

        select_epoch = max(1, int(max_epochs * 0.1)) if self._select_layer else -1

        for epoch in range(start_epoch, max_epochs):
            if self._select_layer and epoch == select_epoch:
                num_trainable_parameters_luma = max(
                    1, int(0.8 * num_trainable_parameters)
                )
                num_trainable_parameters_chroma = (
                    num_trainable_parameters - num_trainable_parameters_luma
                )
                self._select_parameters_to_be_overfitted(
                    num_trainable_parameters_luma, num_trainable_parameters_chroma
                )
                self._logger.reset()
                print(
                    f"After selection, the amount of trainable variables is : {len(self._trainable_parameters)}"
                )

            epoch_loss = self.train_one_epoch(epoch, train_dataloader)
            self._lr_scheduler.step(epoch_loss)

            stop_train = self._logger.save_model(
                epoch, epoch_loss, self._model, self._optimiser, self._lr_scheduler, self.freq_save_ckpt,
            )

            if stop_train:
                print("No improvements... Stopping the training now")
                break

            if self._optimiser.param_groups[0]["lr"] < 1e-8:
                print("Learning rate too small... Stopping the training now")
                break

        self._logger.save_training_time()

    def val_one_epoch(self, epoch: int, dataloader) -> None:
        avg_loss = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_psnr = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_delta_psnr_wrt_vtm = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_delta_psnr_wrt_base = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        num_elements = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        avg_positive_delta_psnr_wrt_vtm = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        num_elements_positive_psnr = torch.zeros(Colour.YCbCr + 1).to(DEVICE)
        use_multiplier = torch.ones(1).to(DEVICE)
        cond_target_value = torch.ones(1).to(DEVICE)

        with torch.no_grad():
            for batch_idx, (input_data, label_data) in enumerate(dataloader):
                for k, v in input_data.items():
                    input_data[k] = v.to(DEVICE)
                for k, v in label_data.items():
                    label_data[k] = v.to(DEVICE)

                vtm_psnr, vtm_mask, base_psnr, base_mask = self._compute_base_metrics(
                    input_data, label_data, use_multiplier, cond_target_value, self._loss_op
                )
                prediction = self._model(input_data, use_multiplier, cond_target_value)
                _, _, h, w = prediction[0].shape

                if w == 128 and h == 128:
                    pred_Y = prediction[0]
                    pred_U, pred_V = prediction[1].split([1, 1], dim=1)
                else:
                    pred_Y = prediction[0][
                        :,
                        :,
                        self._y_border_size : self._y_border_size + self._y_block_size,
                        self._y_border_size : self._y_border_size + self._y_block_size,
                    ]
                    pred_U, pred_V = prediction[1][
                        :,
                        :,
                        self._uv_border_size : self._uv_border_size + self._uv_block_size,
                        self._uv_border_size : self._uv_border_size + self._uv_block_size,
                    ].split([1, 1], dim=1)

                pred_loss, pred_psnr, pred_mask = compute_loss_psnr(
                    label_data, pred_Y, pred_U, pred_V, self._loss_op
                )
                mask = vtm_mask * base_mask * pred_mask

                vtm_psnr *= mask
                base_psnr *= mask
                pred_psnr *= mask
                delta_psnr_wrt_vtm = pred_psnr - vtm_psnr
                delta_psnr_wrt_base = pred_psnr - base_psnr

                positive_delta_psnr_wrt_vtm = [0.0] * (Colour.YCbCr + 1)
                pp_mask = [0.0] * (Colour.YCbCr + 1)

                for color in range(Colour.YCbCr + 1):
                    positive_delta_psnr_wrt_vtm[color], pp_mask[color] = zero_out_negative(
                        delta_psnr_wrt_vtm[color]
                    )

                positive_delta_psnr_wrt_vtm = torch.stack(positive_delta_psnr_wrt_vtm)
                pp_mask = torch.stack(pp_mask)

                num_elements_positive_psnr += torch.sum(pp_mask, dim=1)
                num_elements += torch.sum(mask, dim=1)
                avg_loss += torch.sum(pred_loss, dim=1)
                avg_psnr += torch.sum(pred_psnr, dim=1)
                avg_delta_psnr_wrt_vtm += torch.sum(delta_psnr_wrt_vtm, dim=1)
                avg_delta_psnr_wrt_base += torch.sum(delta_psnr_wrt_base, dim=1)
                avg_positive_delta_psnr_wrt_vtm += torch.sum(
                    positive_delta_psnr_wrt_vtm, dim=1
                )

        avg_loss /= len(dataloader) * dataloader.batch_size
        avg_psnr /= num_elements
        avg_delta_psnr_wrt_vtm /= num_elements
        avg_delta_psnr_wrt_base /= num_elements
        avg_positive_delta_psnr_wrt_vtm /= num_elements_positive_psnr
        portion_positive_delta_psnr = num_elements_positive_psnr / num_elements

        avg_loss = avg_loss.tolist()
        avg_psnr = avg_psnr.tolist()
        avg_delta_psnr_wrt_vtm = avg_delta_psnr_wrt_vtm.tolist()
        avg_delta_psnr_wrt_base = avg_delta_psnr_wrt_base.tolist()
        avg_positive_delta_psnr_wrt_vtm = avg_positive_delta_psnr_wrt_vtm.tolist()
        portion_positive_delta_psnr = portion_positive_delta_psnr.tolist()

        self._logger.log_metrics(
            epoch,
            0,
            avg_loss,
            avg_psnr,
            avg_delta_psnr_wrt_vtm,
            avg_delta_psnr_wrt_base,
            avg_positive_delta_psnr_wrt_vtm,
            portion_positive_delta_psnr,
        )
        return avg_delta_psnr_wrt_base[Colour.Y] + (avg_delta_psnr_wrt_base[Colour.Cb] + avg_delta_psnr_wrt_base[Colour.Cr]) / 10

    def validate(
        self,
        train_dataloader,
        nnr_models_dir: Path,
        output_stem: str,
    ):
        print("Validating...")
        quantized_overfitted_model_dir = os.path.join(nnr_models_dir, "nnr_raw_" + output_stem + ".pt")
        nnr_model_dir = os.path.join(nnr_models_dir, "nnr", output_stem + ".nnr")

        self._model.module.load_state_dict(torch.load(quantized_overfitted_model_dir))
        delta_psnr_wrt_base = self.val_one_epoch(-1, train_dataloader)
        delta_bit_wrt_base = Path(nnr_model_dir).stat().st_size * 8

        return delta_psnr_wrt_base, delta_bit_wrt_base
