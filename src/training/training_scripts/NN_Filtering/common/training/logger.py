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

from typing import Iterable, Optional, Dict, Any
import shutil
import datetime
import os


class BaseLogger:
    """A base class representing the interface for all loggers."""

    def on_train_start(self) -> None:
        pass

    def on_train_end(self) -> None:
        pass

    def on_train_epoch_start(self, epoch: int, info: str) -> None:
        pass

    def on_train_epoch_end(self, epoch: int) -> None:
        pass

    def on_train_iter_start(self, epoch: int, iteration: int) -> None:
        pass

    def on_train_iter_end(
        self, epoch: int, iteration: int, train_metrics: Dict[str, Any]
    ) -> None:
        pass

    def on_val_epoch_start(self, epoch: int) -> None:
        pass

    def on_val_epoch_end(
        self, epoch: int, val_metrics: Dict[str, Dict[str, Any]]
    ) -> None:
        pass


class LoggerList(BaseLogger):
    """A container for multiple loggers."""

    def __init__(self, loggers: Iterable[BaseLogger]):
        self.loggers = loggers

    def on_train_start(self) -> None:
        for logger in self.loggers:
            logger.on_train_start()

    def on_train_end(self) -> None:
        for logger in self.loggers:
            logger.on_train_end()

    def on_train_epoch_start(self, epoch: int, info: str) -> None:
        for logger in self.loggers:
            logger.on_train_epoch_start(epoch, info)

    def on_train_epoch_end(self, epoch: int) -> None:
        for logger in self.loggers:
            logger.on_train_epoch_end(epoch)

    def on_train_iter_start(self, epoch: int, iteration: int) -> None:
        for logger in self.loggers:
            logger.on_train_iter_start(epoch, iteration)

    def on_train_iter_end(
        self, epoch: int, iteration: int, train_metrics: Dict[str, Any]
    ) -> None:
        for logger in self.loggers:
            logger.on_train_iter_end(epoch, iteration, train_metrics)

    def on_val_epoch_start(self, epoch: int) -> None:
        for logger in self.loggers:
            logger.on_val_epoch_start(epoch)

    def on_val_epoch_end(
        self, epoch: int, val_metrics: Dict[str, Dict[str, Any]]
    ) -> None:
        for logger in self.loggers:
            logger.on_val_epoch_end(epoch, val_metrics)


class PrintLogger(BaseLogger):
    """Prints metrics to file (stdout by default)."""

    def __init__(
        self,
        log_train_interval: int = 0,
        log_val_metrics: bool = True,
        out_filename: Optional[str] = None,
    ):
        """
        Args:
            log_train_interval: log train metrics every n iterations. 0 to disable
            log_val_metrics: log validation metrics. Interval determined by trainer
            out_filename: log metrics to file (stdout if None)
        """
        self.log_train_interval = log_train_interval
        self.log_val_metrics = log_val_metrics
        if out_filename is None:
            self.out_file = None
            return
        os.makedirs(os.path.dirname(out_filename), exist_ok=True)
        out_bak = out_filename
        i = 1
        while os.path.exists(out_bak):
            out_bak = out_filename + "." + str(i)
            i = i + 1
        if i > 1:
            shutil.copy2(out_filename, out_bak)
        self.out_file = open(out_filename, "w")
        self.time = datetime.datetime.now()

    def __del__(self):
        if self.out_file is not None:
            self.out_file.close()

    @classmethod
    def format_metrics(cls, metrics: Dict[str, Any]) -> str:
        return ", ".join([f"{metric}={value:.4e}" for metric, value in metrics.items()])

    def on_train_iter_end(
        self, epoch: int, iteration: int, train_metrics: Dict[str, Any]
    ) -> None:
        if (
            self.log_train_interval > 0
            and (iteration + 1) % self.log_train_interval == 0
        ):
            print(
                f"Epoch {epoch}, iteration {iteration}: {self.format_metrics(train_metrics)} dt={datetime.datetime.now()-self.time}",
                file=self.out_file,
            )
            self.time = datetime.datetime.now()
            if self.out_file is not None:
                self.out_file.flush()

    def on_val_epoch_end(
        self, epoch: int, val_metrics: Dict[str, Dict[str, Any]]
    ) -> None:
        if self.log_val_metrics:
            print(f"Val epoch {epoch}", file=self.out_file)
            for val_tag, val_tag_metrics in val_metrics.items():
                print(
                    f"\t{val_tag}: {self.format_metrics(val_tag_metrics)}",
                    file=self.out_file,
                )
                if self.out_file is not None:
                    self.out_file.flush()


class ProgressLogger(BaseLogger):
    """Prints progress updates to file (stdout by default)."""

    def __init__(
        self,
        log_train_epochs: bool = True,
        log_val_epochs: bool = True,
        log_train_iterations: bool = False,
        log_stage_ends: bool = False,
        out_filename: Optional[str] = None,
    ):
        """
        Args:
            log_train_epochs: log updates every training epoch
            log_val_epochs: log updates every validation epoch
            log_train_iterations: log updates every training iteration
            log_stage_ends: also log updates at completion of logged stages. If false, only log updates at start of logged stages
            out_filename: log metrics to file (stdout if None)
        """
        self.log_train_epochs = log_train_epochs
        self.log_val_epochs = log_val_epochs
        self.log_train_iterations = log_train_iterations
        self.log_stage_ends = log_stage_ends
        if out_filename is None:
            self.out_file = None
            return

        os.makedirs(os.path.dirname(out_filename), exist_ok=True)
        out_bak = out_filename
        i = 1
        while os.path.exists(out_bak):
            out_bak = out_filename + "." + str(i)
            i = i + 1
        if i > 1:
            shutil.copy2(out_filename, out_bak)
        self.out_file = open(out_filename, "w")

    def __del__(self):
        if self.out_file is not None:
            self.out_file.close()

    def on_train_start(self):
        print(f"{datetime.datetime.now()}: Training started", file=self.out_file)
        if self.out_file is not None:
            self.out_file.flush()

    def on_train_end(self):
        if self.log_stage_ends:
            print(f"{datetime.datetime.now()}: Training finished", file=self.out_file)
            if self.out_file is not None:
                self.out_file.flush()

    def on_train_epoch_start(self, epoch: int, info: str):
        if self.log_train_epochs:
            print(
                f"{datetime.datetime.now()}: Training started epoch {epoch}\n{info}",
                file=self.out_file,
            )
            if self.out_file is not None:
                self.out_file.flush()

    def on_train_epoch_end(self, epoch: int):
        if self.log_train_epochs and self.log_stage_ends:
            print(
                f"{datetime.datetime.now()}: Training finished epoch {epoch}",
                file=self.out_file,
            )
            if self.out_file is not None:
                self.out_file.flush()

    def on_train_iter_start(self, epoch: int, iteration: int):
        if self.log_train_iterations:
            print(
                f"{datetime.datetime.now()}: Training starting epoch {epoch}, iteration {iteration}",
                file=self.out_file,
            )
            if self.out_file is not None:
                self.out_file.flush()

    def on_train_iter_end(
        self, epoch: int, iteration: int, train_metrics: Dict[str, Any]
    ):
        if self.log_train_iterations and self.log_stage_ends:
            print(
                f"{datetime.datetime.now()}: Training finished epoch {epoch}, iteration {iteration}",
                file=self.out_file,
            )
            if self.out_file is not None:
                self.out_file.flush()

    def on_val_epoch_start(self, epoch: int):
        if self.log_val_epochs:
            print(
                f"{datetime.datetime.now()}: Validation starting epoch {epoch}",
                file=self.out_file,
            )
            if self.out_file is not None:
                self.out_file.flush()

    def on_val_epoch_end(self, epoch: int, val_metrics: Dict[str, Dict[str, Any]]):
        if self.log_val_epochs and self.log_stage_ends:
            print(
                f"{datetime.datetime.now()}: Validation finished epoch {epoch}",
                file=self.out_file,
            )
            if self.out_file is not None:
                self.out_file.flush()


from torch.utils.tensorboard import SummaryWriter  # noqa: E402


class TensorboardLogger(BaseLogger):
    """Log metrics to tensorboard"""

    def __init__(
        self,
        log_dir: str,
        log_train_progress: bool = True,
        log_train_interval: int = 0,
        log_val_metrics: bool = True,
    ):
        """
        Args:
            log_dir: log tensorboards to directory
            log_train_progress: log progress by epochs
            log_train_interval: log train metrics every n iterations. 0 to disable
            log_val_metrics: log validation metrics. Interval determined by trainer
        """
        self.log_train_progress = log_train_progress
        self.log_train_interval = log_train_interval
        self.log_val_metrics = log_val_metrics
        self.writer = SummaryWriter(log_dir)

        if self.log_train_interval > 0:
            self.global_iteration = 0

    def on_train_epoch_start(self, epoch: int, info: str):
        if self.log_train_progress:
            self.writer.add_scalar("epochs", epoch, global_step=epoch)

    def on_train_iter_end(
        self, epoch: int, iteration: int, train_metrics: Dict[str, Any]
    ) -> None:
        if (
            self.log_train_interval > 0
            and (iteration + 1) % self.log_train_interval == 0
        ):
            self.global_iteration += self.log_train_interval
            for metric, value in train_metrics.items():
                self.writer.add_scalar(
                    f"train/{metric}", value, global_step=self.global_iteration
                )

    def on_val_epoch_end(
        self, epoch: int, val_metrics: Dict[str, Dict[str, Any]]
    ) -> None:
        if self.log_val_metrics:
            for val_dataset_tag, val_dataset_metrics in val_metrics.items():
                for metric, value in val_dataset_metrics.items():
                    self.writer.add_scalar(
                        f"{val_dataset_tag}/{metric}", value, global_step=epoch
                    )
