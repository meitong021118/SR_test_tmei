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

import copy
import logging
from collections import OrderedDict
from pathlib import Path
from typing import Dict, Tuple, Union

import nnc_core
import torch

import config
from common.models import load_torch_model
from common.util import Colour
from common.util.metrics import compute_loss_psnr, mse_loss

LOGGER = logging.getLogger()


def shorten_multiplier_name(in_var: str) -> str:
    out_var = in_var.replace("SADL_model.", "")
    out_var = out_var.replace(".branches.", "")
    out_var = out_var.replace("split.", "")
    out_var = out_var.replace("split_", "")
    out_var = out_var.replace("_path", "")
    out_var = out_var.replace("conv", "")
    out_var = out_var.replace("nonsep_mul", "")
    out_var = out_var.replace("sep_mul", "")
    out_var = out_var.replace("..", ".")
    out_var = out_var.replace(".multiplier", "")
    return out_var


class PytorchModel(nnc_core.nnr_model.NNRModel):
    def __init__(
        self,
        model_config: Union[Path, Dict],
        block_size: int,
        border_size: int,
        decp_id: str,
    ) -> None:
        self.model = load_torch_model(model_config["model"]["adaptive_path"], model_config)
        self.__model_info = None
        self.__model_parameters = None
        self.dataset = None

        self.y_block_size = block_size
        self.uv_block_size = block_size // 2
        self.y_border_size = border_size
        self.uv_border_size = border_size // 2

        self.device = None
        self.dataloader = None

        self.decp_id = decp_id

    def load_model(
        self,
        model_path,
        is_ovef_model: bool,
    ):
        # Defining device and device's map location
        self.device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
        model_file = torch.load(model_path, map_location=self.device)

        # Modified model structure
        # info = "Modified model structure into decomposed shape"
        for name, layer in self.model.named_modules():
            if "_mul" in name:
                layer.set_decp(self.decp_id)

        if is_ovef_model:
            self.model.load_state_dict(model_file, strict=True)
        else:
            tmp_params = OrderedDict()
            dst_params = OrderedDict()

            for name, value in self.model.state_dict().items():
                if "multiplier" not in name:
                    tmp_params[name] = value

            for src_param, dst_param in zip(model_file.keys(), tmp_params.keys()):
                dst_params[dst_param] = model_file[src_param]

            self.model.load_state_dict(dst_params, strict=False)
        self.disable_all_grads()
        org_model, self.__model_info = self.pytorch_to_nctm(self.model.state_dict())
        return org_model["parameters"]

    def set_dataset(self, dataloader):
        self.dataloader = dataloader

    @property
    def model_info(self):
        return self.__model_info

    def disable_all_grads(self):
        for param in self.model.parameters():
            param.requires_grad = False

    def eval_model(
        self, parameters, bn_folding=False, verbose=False
    ) -> Tuple[float, float, float]:
        # torch.set_num_threads(1)
        if len(parameters) == 0:
            return -100.0, -100.0, 100.0

        Model = copy.deepcopy(self.model)
        base_model_arch = Model.state_dict()
        model_dict = OrderedDict()
        for module_name in base_model_arch:
            var_name = module_name
            if ".multiplier" in var_name:
                var_name = shorten_multiplier_name(var_name)

            if module_name in parameters or var_name in parameters:
                model_dict[module_name] = (
                    parameters[var_name]
                    if torch.is_tensor(parameters[var_name])
                    else torch.tensor(parameters[var_name])
                )
            elif (
                config.PUT_SYNTAX()
            ):  # loading unchanged weights from the feature extractor
                model_dict[module_name] = base_model_arch[module_name]

        Model.load_state_dict(model_dict)
        Model = Model.to(self.device)

        avg_loss = 0.0
        avg_psnr = 0.0
        avg_psnr_gain = 0.0
        num_elements = 0

        use_multiplier = torch.ones(1).to(self.device)
        cond_target_value = torch.ones(1).to(self.device)

        for input_data, label_data in self.dataloader:
            for k, v in input_data.items():
                input_data[k] = v.to(self.device)
            for k, v in label_data.items():
                label_data[k] = v.to(self.device)

            reco_Y = input_data["rec_before_dbf_Y"][
                :,
                :,
                self.y_border_size : self.y_border_size + self.y_block_size,
                self.y_border_size : self.y_border_size + self.y_block_size,
            ]
            reco_U = input_data["rec_before_dbf_U"][
                :,
                :,
                self.uv_border_size : self.uv_border_size + self.uv_block_size,
                self.uv_border_size : self.uv_border_size + self.uv_block_size,
            ]
            reco_V = input_data["rec_before_dbf_V"][
                :,
                :,
                self.uv_border_size : self.uv_border_size + self.uv_block_size,
                self.uv_border_size : self.uv_border_size + self.uv_block_size,
            ]

            prediction = Model(input_data, use_multiplier, cond_target_value)
            _, _, h, w = prediction[0].shape

            if w == 128 and h == 128:
                prediction_Y = prediction[0]
                prediction_U, prediction_V = prediction[1].split([1, 1], dim=1)
            else:
                prediction_Y = prediction[0][
                    :,
                    :,
                    self.y_border_size : self.y_border_size + self.y_block_size,
                    self.y_border_size : self.y_border_size + self.y_block_size,
                ]
                prediction_U, prediction_V = prediction[1][
                    :,
                    :,
                    self.uv_border_size : self.uv_border_size + self.uv_block_size,
                    self.uv_border_size : self.uv_border_size + self.uv_block_size,
                ].split([1, 1], dim=1)

            _, vtm_psnr, vtm_mask = compute_loss_psnr(
                label_data, reco_Y, reco_U, reco_V, mse_loss
            )
            pred_loss, pred_psnr, pred_mask = compute_loss_psnr(
                label_data, prediction_Y, prediction_U, prediction_V, mse_loss
            )

            mask = vtm_mask * pred_mask
            vtm_psnr *= mask
            pred_psnr *= mask
            delta_psnr_wrt_vtm = pred_psnr - vtm_psnr

            num_elements += torch.sum(mask[Colour.YCbCr])
            avg_loss += torch.sum(pred_loss[Colour.YCbCr])
            avg_psnr += torch.sum(pred_psnr[Colour.YCbCr])
            avg_psnr_gain += torch.sum(delta_psnr_wrt_vtm[Colour.YCbCr])

        avg_loss /= len(self.dataloader) * self.dataloader.batch_size
        avg_psnr /= num_elements
        avg_psnr_gain /= num_elements

        del Model

        return avg_psnr_gain, avg_psnr, avg_loss

    def pytorch_to_nctm(self, model_file):
        model_dict = model_file
        model_data = {"parameters": {}, "reduction_method": "uniform"}
        model_info = {
            "parameter_type": {},
            "parameter_dimensions": {},
            "parameter_index": {},
            "block_identifier": {},
            "topology_storage_format": nnc_core.nnr_model.TopologyStorageFormat.NNR_TPL_TEF,
            "topology_compression_format": nnc_core.nnr_model.TopologyCompressionFormat.NNR_PT_RAW,
        }

        for i, module_name in enumerate(model_dict):
            var_data = model_dict[module_name].data
            var_name = module_name
            # shorten parameter names for multipliers
            if ".multiplier" in module_name:
                var_name = shorten_multiplier_name(var_name)

            model_data["parameters"][var_name] = var_data.cpu().detach().numpy()
            model_info["parameter_dimensions"][var_name] = model_data["parameters"][
                var_name
            ].shape
            model_info["parameter_index"][var_name] = i

            if ".weight" in module_name:
                model_info["parameter_type"][var_name] = "conv.weight"
            else:
                model_info["parameter_type"][var_name] = "conv.bias"

        return model_data, model_info

    def save_state_dict(self, path, model_data):
        pass

    def train_model(
        self,
        parameters,
    ):
        pass

    def restore_and_save(self, parameters: Dict, output_path: str) -> None:
        model_dict = OrderedDict()
        Model = copy.deepcopy(self.model)

        for module_name in Model.state_dict():
            var_name = module_name
            # shorten parameter names for multipliers
            if ".multiplier" in module_name:
                var_name = shorten_multiplier_name(var_name)

            var_data = torch.tensor(parameters[var_name])

            model_dict[module_name] = var_data

        Model.load_state_dict(model_dict)
        torch.save(Model.state_dict(), output_path)
        del Model
