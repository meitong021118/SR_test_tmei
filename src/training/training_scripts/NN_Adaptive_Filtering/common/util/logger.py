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

import sys
import time
from datetime import datetime, timedelta
from pathlib import Path
from typing import List, Tuple

import numpy as np
import torch
from torch.utils.tensorboard import SummaryWriter

from common.util import COLOUR_LABEL, TIME_FORMAT, Colour


def compute_elapsed_time(start_time: str) -> Tuple[str, timedelta]:
    end_time = time.strftime(TIME_FORMAT)
    elapsed_time = datetime.strptime(end_time, TIME_FORMAT) - datetime.strptime(
        start_time, TIME_FORMAT
    )
    return end_time, elapsed_time


class Logger:
    def __init__(self, log_dir: str, stop_patience: int):
        log_dir = Path(log_dir)
        log_dir.mkdir(exist_ok=True, parents=True)

        self._models_dir = log_dir / "models"
        self._models_dir.mkdir(exist_ok=True, parents=True)
        self._checkpoint_dir = self._models_dir / "checkpoints"
        self._checkpoint_dir.mkdir(exist_ok=True, parents=True)

        self._time_file = log_dir / "time.csv"
        self._write_idx = 0
        self._train_writer = SummaryWriter(str(log_dir / "train"))

        self._start_time = time.strftime(TIME_FORMAT)
        self._last_time = self._start_time

        self._best_loss = sys.float_info.max
        self._num_no_improvements = 0
        self._stop_patience = stop_patience

    def log_metrics(
        self,
        epoch: int,
        batch: int,
        loss: np.ndarray,
        psnr: np.ndarray,
        delta_psnr_wrt_vtm: np.ndarray,
        delta_psnr_wrt_base: np.ndarray,
        positive_delta_psnr_wrt_base: np.ndarray,
        portion_positive_delta_psnr: np.ndarray,
    ) -> None:
        _, elapsed_time = compute_elapsed_time(self._last_time)

        metrics_str = ""
        for c in range(Colour.YCbCr + 1):
            label = COLOUR_LABEL[c]

            if loss is not None:
                self._train_writer.add_scalar(f"Loss_{label}", loss[c], epoch)
                metrics_str += "Loss_{}: {:.6f}; ".format(label, loss[c])
            if psnr is not None:
                self._train_writer.add_scalar(f"PSNR_{label}", psnr[c], epoch)
                metrics_str += "PSNR_{}: {:.6f}; ".format(label, psnr[c])
            if delta_psnr_wrt_vtm is not None:
                self._train_writer.add_scalar(
                    f"dPSNR_{label}_wrt_vtm", delta_psnr_wrt_vtm[c], epoch
                )
                metrics_str += "dPSNR_{}_wrt_vtm: {:.6f}; ".format(
                    label, delta_psnr_wrt_vtm[c]
                )
            if delta_psnr_wrt_base is not None:
                self._train_writer.add_scalar(
                    f"dPSNR_{label}_wrt_base", delta_psnr_wrt_base[c], epoch
                )
                metrics_str += "dPSNR_{}_wrt_base: {:.6f}; ".format(
                    label, delta_psnr_wrt_base[c]
                )
            if positive_delta_psnr_wrt_base is not None:
                self._train_writer.add_scalar(
                    f"dPSNR_positive_{label}", positive_delta_psnr_wrt_base[c], epoch
                )
                metrics_str += "dPSNR_positive_{}: {:.6f}; ".format(
                    label, positive_delta_psnr_wrt_base[c]
                )
            if portion_positive_delta_psnr is not None:
                self._train_writer.add_scalar(
                    f"percentage_positive_dpsnr_{label}",
                    portion_positive_delta_psnr[c],
                    epoch,
                )
                metrics_str += "percentage_positive_dpsnr_{}: {:.6f}; ".format(
                    label, portion_positive_delta_psnr[c]
                )

        # print(
        #     "Epoch: {:03d}; Batch: {:06d}; {}Time: {}".format(
        #         epoch, batch, metrics_str, elapsed_time
        #     )
        # )
        self._last_time = time.strftime(TIME_FORMAT)

    def save_model(
        self,
        epoch: int,
        loss: float,
        model: torch.nn.Module,
        optimiser: torch.optim.Optimizer,
        lr_scheduler,
        save_interval: int = 1,
    ) -> bool:
        # x == x to check nan
        if loss == loss and loss < self._best_loss:
            self._best_loss = loss
            self._num_no_improvements = 0
            print(f"Saving the best model at epoch {epoch}...")
            torch.save(
                model.module.state_dict(), str(self._models_dir / "best_model.pt")
            )
        else:
            self._num_no_improvements += 1

        stop_train = self._num_no_improvements > self._stop_patience

        if (epoch + 1) % save_interval != 0:
            return stop_train

        print(f"Saving checkpoint at epoch {epoch}...")
        torch.save(
            model.module.state_dict(),
            str(self._checkpoint_dir / "model_{:03d}.pt".format(epoch)),
        )
        torch.save(
            optimiser.state_dict(),
            str(self._checkpoint_dir / "model_{:03d}_optimiser.pt".format(epoch)),
        )
        torch.save(
            lr_scheduler.state_dict(),
            str(self._checkpoint_dir / "model_{:03d}_lr_scheduler.pt".format(epoch)),
        )

        return stop_train

    def reset(self) -> None:
        self._best_loss = sys.float_info.max
        self._num_no_improvements = 0

    def save_training_time(self) -> None:
        end_time, elapsed_time = compute_elapsed_time(self._start_time)
        with open(self._time_file, "w") as stream:
            stream.writelines("start,end,duration\n")
            stream.writelines(f"{self._start_time},{end_time},{elapsed_time}\n")

    def save_param_names(self, param_names: List[str]) -> None:
        with open(self._checkpoint_dir / "param_names.txt", "w") as file:
            names_to_write = "\n".join(param_names)
            file.write(names_to_write)

    def load_param_names(self) -> List[str]:
        param_names = []
        try:
            with open(self._checkpoint_dir / "param_names.txt", "r") as file:
                param_names = file.read().splitlines()
        except Exception:
            print("No files with names of trainable parameters")

        return param_names
