"""
/* The copyright in this software is being made available under the BSD
* License, included below. This software may be subject to other third party
* and contributor rights, including patent rights, and no such rights are
* granted under this license.
*
* Copyright (c) 2010-2022, ITU/ISO/IEC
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

import os
import json
from typing import Dict, Any
import random
import numpy as np
import torch
from torch import nn
from torch.utils.data import ConcatDataset, DataLoader
import dataset
import logger

import importlib.util
from fastDCT import FastDCT


class Trainer:
    """Training procedure."""

    def __init__(self, config: Dict[str, Any], stage: int):
        """
        Args:
            config: config hyperparameters stored in dictionary. See cfg/base_desc.txt for more details.
        """
        self.config = config
        self.config_stage = config[f"stage{stage}"]
        self.config_training = self.config_stage["training"]
        self.current_epoch = 0
        self.current_iteration = 0
        self.device = self.config_training["device"] or (
            torch.device("cuda") if torch.cuda.is_available() else torch.device("cpu")
        )
        print(
            f"[INFO] tf32 {torch.backends.cuda.matmul.allow_tf32} {torch.backends.cudnn.allow_tf32}"
        )
        self.base_dir = self.config_training["path"]
        self.save_dir = os.path.join(self.base_dir, self.config_training["ckpt_dir"])
        os.makedirs(self.save_dir, exist_ok=True)
        print(f"[INFO] All outputs will be saved in '{self.save_dir}'")

        with open(f"{self.base_dir}/training_config.json", "w") as f:
            json.dump(self.config, f, indent=4)

        # training set
        DataSetCls = getattr(
            dataset, self.config_training["dataset_config"].pop("class")
        )
        train_args = []
        if "dataset_files" in self.config_stage["dataset"]:
            for name, value in self.config_stage["dataset"]["dataset_files"].items():
                arg = {}
                arg["desc_file"] = os.path.join(
                    self.config_stage["dataset"]["path"], value["dataset_file"]
                )
                arg["norm_value"] = self.config_training["dataset_config"]["quantizer"]
                arg["augs"] = value["augs"]
                arg["aug_prob"] = value["aug_prob"]
                arg["nb_worker"] = self.config_training["dataloader"]["num_workers"]
                train_args.append(arg)
        else:  # old way for stage1
            arg = {}
            arg["desc_file"] = os.path.join(
                self.config_stage["dataset"]["path"],
                self.config_stage["dataset"]["dataset_file"],
            )
            arg["norm_value"] = self.config_training["dataset_config"]["quantizer"]
            arg["augs"] = []
            arg["aug_prob"] = 0.2
            arg["nb_worker"] = self.config_training["dataloader"]["num_workers"]
            train_args.append(arg)
        train_dataset = ConcatDataset([DataSetCls(**args) for args in train_args])
        print(f"[INFO] total number of samples {train_dataset.__len__()}")
        self.train_dataloader = DataLoader(
            train_dataset, **self.config_training["dataloader"]
        )

        # validation set
        valid_args = []
        if "dataset_files" in self.config_stage["dataset_valid"]:
            for name, value in self.config_stage["dataset_valid"][
                "dataset_files"
            ].items():
                arg = {}
                arg["desc_file"] = os.path.join(
                    self.config_stage["dataset_valid"]["path"], value["dataset_file"]
                )
                arg["norm_value"] = self.config_training["dataset_config"]["quantizer"]
                arg["augs"] = value["augs"]
                arg["aug_prob"] = value["aug_prob"]
                arg["nb_worker"] = self.config_training["dataloader"]["num_workers"]
                valid_args.append(arg)
            val_dataset = ConcatDataset([DataSetCls(**args) for args in valid_args])
        else:  # old way for stage1
            arg = {}
            arg["desc_file"] = os.path.join(
                self.config_stage["dataset_valid"]["path"],
                self.config_stage["dataset_valid"]["dataset_file"],
            )
            arg["norm_value"] = self.config_training["dataset_config"]["quantizer"]
            arg["augs"] = []
            arg["aug_prob"] = 0.2
            arg["nb_worker"] = self.config_training["dataloader"]["num_workers"]
            valid_args.append(arg)
        val_dataset = ConcatDataset([DataSetCls(**args) for args in valid_args])
        print(f"[INFO] total number of validation samples {val_dataset.__len__()}")
        self.val_dataloaders = {
            "val_dataset": DataLoader(val_dataset, **self.config_training["dataloader"])
        }

        # Model
        if "model" in self.config_stage:  # use particular model for this stage
            json_model = self.config_stage["model"]
        else:
            json_model = self.config["model"]
        spec_model = importlib.util.spec_from_file_location("model", json_model["path"])
        model = importlib.util.module_from_spec(spec_model)
        spec_model.loader.exec_module(model)
        self.model = self.instantiate_from_dict(model, json_model)
        if self.config["verbose"] > 2:
            print(f"[INFO] model: {json_model}")
        self.model.to(self.device)

        # Optimisation
        self.optimizer = self.instantiate_from_dict(
            torch.optim, self.config_training["optimizer"], self.model.parameters()
        )
        self.lr_scheduler = self.instantiate_from_dict(
            torch.optim.lr_scheduler,
            self.config_training["lr_scheduler"],
            self.optimizer,
        )

        # reload
        last_ckpt = os.path.join(self.save_dir, self.config_training["ckpt_reload"])
        if os.path.isfile(last_ckpt):
            print(f"[INFO] reload checkpoint {last_ckpt}")
            self.load_checkpoint(last_ckpt)
        else:
            print(f"[WARNING] checkpoint {last_ckpt} not found, training from scratch")

        # Logging
        # put path relative to path
        for name, logitem in self.config_training["loggers"].items():
            if self.config["verbose"] > 1:
                print(f"[INFO] logger {name}: {logitem}")
            if "out_filename" in logitem and logitem["out_filename"] is not None:
                logitem["out_filename"] = os.path.join(
                    self.base_dir, logitem["out_filename"]
                )
            elif "log_dir" in logitem and logitem["log_dir"] is not None:
                logitem["log_dir"] = os.path.join(self.base_dir, logitem["log_dir"])

        self.loggers = logger.LoggerList(
            [
                getattr(logger, LoggerCls)(**kwargs)
                for LoggerCls, kwargs in self.config_training["loggers"].items()
            ]
        )

        self.loss_function = nn.L1Loss()
        if "dct_size" in self.config_training or "dct_ch" in self.config['model']:
            if "dct_size" not in self.config_training:
                raise KeyError('Training config missing dct_size')
            if "dct_ch" not in self.config['model']:
                raise KeyError('Model config missing dct_ch')
            self.dct_size = self.config_training["dct_size"]
            self.fast_dct = FastDCT(self.dct_size, self.device)
            model_dct_ch = self.config['model']['dct_ch']
            print(f"[INFO] DCT transformed inputs used, size {self.dct_size}")
            assert model_dct_ch == self.dct_size * self.dct_size, 'Unequal DCT size in training config and model config.'
        else:
            print("[INFO] DCT transformed inputs not used")

    @staticmethod
    def instantiate_from_dict(
        namespace, dict: Dict[str, Any], *args: Any, **kwargs: Dict[str, Any]
    ) -> Any:
        """Instatiate instance from config dict. Value of 'class' in dict should be a class available in namespace.
        Args:
            namespace: load class definition from this namespace
            dict: dict containing kwargs for instantiation
            *args: args for instantiation
            **kwargs: additional kwargs for instantiation
        """
        return getattr(namespace, dict.pop("class"))(*args, **dict, **kwargs)

    def save_checkpoint(self, filename: str):
        torch.save(
            {
                "epoch": self.current_epoch,
                "model": self.model.state_dict(),
                "optimizer": self.optimizer.state_dict(),
                "lr_scheduler": self.lr_scheduler.state_dict(),
            },
            filename,
        )

    def load_checkpoint(self, filename: str):
        checkpoint = torch.load(filename, map_location=self.device)
        self.current_epoch = checkpoint["epoch"] + 1
        self.model.load_state_dict(checkpoint["model"])
        self.optimizer.load_state_dict(checkpoint["optimizer"])
        if (
            "override_scheduler" in self.config_training
            and self.config_training["override_scheduler"]
        ):
            # hack lr scheduler
            self.lr_scheduler._step_count = self.current_epoch + 1
            self.lr_scheduler.last_epoch = self.current_epoch
            self.lr_scheduler._last_lr = checkpoint["optimizer"]["param_groups"][0][
                "lr"
            ]
            print("[INFO] scheduler parameters from new file")
        else:
            self.lr_scheduler.load_state_dict(checkpoint["lr_scheduler"])
            print("[INFO] scheduler parameters from checkpoint")
        print(
            f"[INFO] resume at epoch {self.current_epoch} with lr={self.lr_scheduler._last_lr}"
        )

    def loss_merger(self, Y_loss: torch.Tensor, UV_loss: torch.Tensor) -> torch.Tensor:
        return (
            self.config_training["component_loss_weightings"][0] * Y_loss
            + self.config_training["component_loss_weightings"][1] * UV_loss
        ) / sum(self.config_training["component_loss_weightings"])

    def seed_everything(self):
        if self.config_training["seed"] is not None:
            random.seed(self.config_training["seed"])
            np.random.seed(self.config_training["seed"])
            torch.manual_seed(self.config_training["seed"])
            torch.cuda.manual_seed_all(self.config_training["seed"])

    def train(self):
        self.seed_everything()
        self.loggers.on_train_start()
        for epoch in range(self.current_epoch, self.config_training["max_epochs"]):
            self.current_epoch = epoch
            print("")
            info = ""
            if epoch >= self.config_training["mse_epoch"]:
                info += f"[INFO] epoch {epoch} L2 loss, lr={self.lr_scheduler.get_last_lr()} {self.optimizer.param_groups[0]['lr']}\n"
                self.loss_function = nn.MSELoss()
            else:
                info += f"[INFO] epoch {epoch} L1 loss, lr={self.lr_scheduler.get_last_lr()} {self.optimizer.param_groups[0]['lr']}\n"
            info += "[INFO] optimizer: "
            for p in self.optimizer.param_groups[0]:
                if p != "params":
                    info += f"{p}={self.optimizer.param_groups[0][p]} "
            info += f"\n[INFO] scheduler: {self.lr_scheduler.state_dict()}"
            print(info)
            self.loggers.on_train_epoch_start(self.current_epoch, info)
            self.train_epoch()
            self.loggers.on_train_epoch_end(self.current_epoch)

            if (epoch + 1) % self.config_training["validation_interval"] == 0:
                self.loggers.on_val_epoch_start(self.current_epoch)
                val_metrics = self.val_epoch()
                self.loggers.on_val_epoch_end(self.current_epoch, val_metrics)

            self.lr_scheduler.step()
            if (
                self.config_training["model_ckpt"]["every_n_epochs"] is not None
                and (epoch + 1) % self.config_training["model_ckpt"]["every_n_epochs"]
                == 0
            ):
                self.save_checkpoint(f"{self.save_dir}/epoch_{epoch}.ckpt")
            if self.config_training["model_ckpt"]["save_last"]:
                self.save_checkpoint(f"{self.save_dir}/last.ckpt")
            if self.config_training["model_ckpt"]["export_last"]:
                self.model.SADL_model.to_onnx(f"{self.save_dir}/last.onnx")

        self.loggers.on_train_end()

    def train_epoch(self):
        for i, sample in enumerate(self.train_dataloader):
            self.current_iteration = i
            self.loggers.on_train_iter_start(self.current_epoch, self.current_iteration)
            train_metrics = self.train_iteration(sample)
            self.loggers.on_train_iter_end(
                self.current_epoch, self.current_iteration, train_metrics
            )

    def train_iteration(self, sample):
        lossY, lossUV = self.iteration(sample)
        lossYUV = self.loss_merger(lossY, lossUV)

        self.optimizer.zero_grad()
        lossYUV.backward()
        self.optimizer.step()

        return {"lossY": lossY, "lossUV": lossUV, "lossYUV": lossYUV}

    def iteration(self, sample):
        cropped_size = False
        if "dct_size" in self.config_training and self.dct_size >= 2:
            sample_dct = self.applyDCT2(sample)
            Ycoeff_res, UVcoeff_res = self.model(
                {name: tensor.to(self.device) for name, tensor in sample_dct.items()}
            )
            Y_res, UV_res = self.applyIDCT2(Ycoeff_res, UVcoeff_res)
            if (Y_res.size()[3] == 128):
                cropped_size = True

            if cropped_size:
                Y = sample["rec_before_dbf_Y"][..., 8:-8, 8:-8].to(self.device) + Y_res
                UV = UV_res + torch.cat((sample["rec_before_dbf_U"], sample["rec_before_dbf_V"]), dim=1)[
                    ..., ::2, ::2
                ][..., 4:-4, 4:-4].to(self.device)
            else:
                Y = sample["rec_before_dbf_Y"].to(self.device) + Y_res
                UV = UV_res + torch.cat((sample["rec_before_dbf_U"], sample["rec_before_dbf_V"]), dim=1)[
                    ..., ::2, ::2
                ].to(self.device)
        else:
            Y, UV = self.model(
                {name: tensor.to(self.device) for name, tensor in sample.items()}
            )

        target_Y = sample["org_Y"][..., 8:-8, 8:-8].to(self.device)
        target_UV = torch.cat((sample["org_U"], sample["org_V"]), dim=1)[
            ..., 8:-8:2, 8:-8:2
        ].to(self.device)

        if cropped_size:
            lossY = self.loss_function(Y, target_Y)
            lossUV = self.loss_function(UV, target_UV)
        else:
            lossY = self.loss_function(Y[..., 8:-8, 8:-8], target_Y)
            lossUV = self.loss_function(UV[..., 4:-4, 4:-4], target_UV)

        return lossY, lossUV

    def val_epoch(self):
        with torch.no_grad():
            val_metrics = {}
            for tag, dataloader in self.val_dataloaders.items():
                Y_loss_sum = 0
                UV_loss_sum = 0
                for sample in dataloader:
                    lossY, lossUV = self.iteration(sample)
                    Y_loss_sum += lossY
                    UV_loss_sum += lossUV
                val_metric = {
                    "lossY": Y_loss_sum / len(dataloader),
                    "lossUV": UV_loss_sum / len(dataloader),
                }
                val_metric["lossYUV"] = self.loss_merger(
                    val_metric["lossY"], val_metric["lossUV"]
                )
                val_metrics[tag] = val_metric
        return val_metrics

    def applyDCT2(self, sample):
        sample_dct = {}
        for name, tensor in sample.items():
            if 'qp' in name:
                yy = self.fast_dct.blockSubsampleLumaEE141_ps(tensor.to(self.device))
            elif 'ipb_Y' in name:
                yy = self.fast_dct.blockSubsampleLumaEE141_ps(tensor.to(self.device))
            elif 'bs_Y' in name:
                yy = self.fast_dct.blockSubsampleLumaEE141_ps(tensor.to(self.device))
            elif '_Y' in name:
                yy = self.fast_dct.blockDCT_ps(tensor.to(self.device))
            elif '_U' in name or '_V' in name:
                tensor = tensor.to(self.device)
                yy = self.fast_dct.blockDCT_ps_halfsize(tensor[:, :, ::2, ::2])
            else:
                raise ValueError('Unknown input name', name, ' in applyDCT2().')
            sample_dct[name] = yy
        return sample_dct

    def applyIDCT2(self, YCoeff, UVCoeff):
        y = self.fast_dct.iblockDCT_ps(YCoeff)
        uv = self.fast_dct.iblockDCT_per_chUV(UVCoeff)
        return y, uv
