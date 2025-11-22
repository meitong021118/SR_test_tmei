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

from typing import Union, Tuple, Optional, Type, Iterable, List, Dict

import torch
from torch import nn
from torch.nn import functional as F

from common.models import FastDCT
from common.util.file_system import read_json_file
from common.util import DEVICE


class Multiplier(nn.Module):
    """
    Multiplier layer. It is initialised with ones
    """

    def __init__(self, units=1):
        super(Multiplier, self).__init__()
        self.units = units
        self.dim1 = 0
        self.dim2 = units
        self._multiplier = torch.ones(size=(self.dim2, 1, 1), dtype=torch.float32)
        self.multiplier = torch.nn.Parameter(self._multiplier, requires_grad=True)
        self.mul_decp_config = read_json_file("models/mul_decp.json")

    def set_decp(self, DecpID):
        """Set the decomposed multiplier based on configuration"""

        if DecpID not in self.mul_decp_config.get("available_decp", []):
            raise ValueError(f"Invalid DecpID: {DecpID}")

        decp_config = self.mul_decp_config.get(DecpID, {})
        unit_config = decp_config.get(str(self.dim2), None)

        if unit_config is not None:
            dim1, dim2, rank = unit_config
            assert self.dim2 == dim1 * dim2, f"[ERROR] dimension length {self.dim2} can not be decomposed by {dim1}x{dim2}"
            self.dim1 = dim1
            self.dim2 = dim2
            self.rank = rank

        if self.dim1 > 0:
            self._multiplier = torch.ones(size=(dim1 + dim2, rank), dtype=torch.float32)
            self._multiplier[0:self.dim1, ...] = self._multiplier[0:self.dim1, ...].div(rank)
            self.multiplier = torch.nn.Parameter(self._multiplier, requires_grad=True)

    def reset(self):
        if self.dim1 != 0:
            self.dim2 = self.dim1 * self.dim2
            self.dim1 = 0

        self._multiplier = torch.ones(size=(self.dim2, 1, 1), dtype=torch.float32)
        self.multiplier = torch.nn.Parameter(self._multiplier, requires_grad=True)

    def forward(self, x):
        if self.dim1 == 0:
            return x * self.multiplier

        _multiplier1 = self.multiplier[0:self.dim1, ...]
        _multiplier2 = self.multiplier[self.dim1:, ...].transpose(1, 0)
        return x * (_multiplier1 @ _multiplier2).reshape(self.units, 1, 1)


class Conv(nn.Module):
    def __init__(
        self,
        in_channels: int,
        out_channels: int,
        kernel_size: Union[int, Tuple[int, int]],
        stride: Union[int, Tuple[int, int]] = 1,
        padding: Optional[Union[int, Tuple[int, int]]] = None,
        is_separable: bool = False,
        is_horizontal: bool = True,
        hidden_separable_channels: Optional[int] = None,
        post_activation: Optional[Type] = nn.PReLU,
        mul: bool = False,
        **kwargs,
    ):
        """
        Args:
            in_channels: the number of input channels
            out_channels: the number of output channels
            kernel_size: the convolution's kernel size
            stride: the convolution's stride(s)
            padding: the convolution's padding
            is_separable: whether to implement convolution separably
            hidden_separable_channels: If is_separable, the number of hidden channels between convolutions. If None, use out_channels
            post_activation: activation function to use after convolution. If None, no activation after convolution
            **kwargs: additional kwargs to pass to nn.Conv2d
        """
        super().__init__()
        self.in_channels = in_channels
        self.out_channels = out_channels
        self.kernel_size = (
            (kernel_size, kernel_size) if isinstance(kernel_size, int) else kernel_size
        )
        self.stride = (stride, stride) if isinstance(stride, int) else stride
        if padding is not None:
            self.padding = (padding, padding) if isinstance(padding, int) else padding
        else:
            self.padding = tuple([k // 2 for k in self.kernel_size])
        self.is_separable = is_separable
        self.is_horizontal = is_horizontal
        self.post_activation = post_activation
        self.mul = mul

        if self.is_separable:
            self.hidden_separable_channels = hidden_separable_channels or out_channels
            if self.is_horizontal:
                self.sep_conv1 = nn.Conv2d(
                    self.in_channels,
                    self.hidden_separable_channels,
                    (self.kernel_size[0], 1),
                    (self.stride[0], 1),
                    (self.padding[0], 0),
                    groups=self.hidden_separable_channels,
                    **kwargs,
                )
            else:
                self.sep_conv1 = nn.Conv2d(
                    self.hidden_separable_channels,
                    self.out_channels,
                    (1, self.kernel_size[1]),
                    (1, self.stride[1]),
                    (0, self.padding[1]),
                    groups=self.hidden_separable_channels,
                    **kwargs,
                )
            if self.mul:
                self.sep_mul1 = Multiplier(self.hidden_separable_channels)
        else:
            self.nonsep_conv = nn.Conv2d(
                self.in_channels,
                self.out_channels,
                self.kernel_size,
                self.stride,
                self.padding,
                **kwargs,
            )
            if self.mul:
                self.nonsep_mul = Multiplier(self.out_channels)

        self.post_activation = None if post_activation is None else post_activation()

    def forward(
        self, x: torch.Tensor, activate_multiplier: torch.Tensor = None
    ) -> torch.Tensor:
        if self.is_separable:
            y = self.sep_conv1(x)
            if self.mul and activate_multiplier is not None:
                m = self.sep_mul1(y)
                y = torch.where(activate_multiplier, m, y)
        else:
            y = self.nonsep_conv(x)
            if self.mul and activate_multiplier is not None:
                m = self.nonsep_mul(y)
                y = torch.where(activate_multiplier, m, y)
        if self.post_activation is not None:
            y = self.post_activation(y)

        return y


class MultiBranchModule(nn.Module):
    """A module representing multple, parallel branches. If the input is a list, each element in the list is fed into the corresponding branch,
    otherwise the input is fed into every branch. The outputs of each branch are then merged."""

    def __init__(self, *branch_modules, merge_dimension: int = -3):
        """
        Args:
            branch_modules: modules to run in parallel
            merge_dimension: the dimension to merge outputs from each branch
        """
        super().__init__()
        self.branches = nn.ModuleList(branch_modules)
        self.merge_dimension = merge_dimension

    def forward(self, args: Union[torch.Tensor, List[torch.Tensor]]) -> torch.Tensor:
        inputs = args if isinstance(args, list) else len(self.branches) * [args]
        branch_outputs = [branch(input) for branch, input in zip(self.branches, inputs)]
        return torch.cat(branch_outputs, dim=self.merge_dimension)


class NewResBlock_separate_prelu(nn.Module):
    def __init__(self, C: int = 64, C1: int = 160, C21: int = 32, mul: bool = False):
        super().__init__()
        self.prelu = nn.PReLU()
        self.conv1_11 = Conv(C1, C, kernel_size=1, post_activation=None, mul=mul)
        self.conv2_13 = Conv(
            C,
            C,
            kernel_size=3,
            post_activation=None,
            is_separable=True,
            is_horizontal=True,
            hidden_separable_channels=C21,
            mul=mul,
        )
        self.conv3_31 = Conv(
            C,
            C,
            kernel_size=3,
            post_activation=None,
            is_separable=True,
            is_horizontal=False,
            hidden_separable_channels=C21,
            mul=mul,
        )
        self.conv4_11 = Conv(C, C1, kernel_size=1, post_activation=None, mul=mul)

    def forward(
        self, x: torch.Tensor, activate_multiplier: torch.Tensor
    ) -> torch.Tensor:
        temp = x
        x1 = self.prelu(x)
        x2 = self.conv1_11(x1, activate_multiplier)
        x3 = self.conv2_13(x2, activate_multiplier)
        x4 = self.conv3_31(x3, activate_multiplier)
        x5 = self.conv4_11(x4, activate_multiplier)
        return x5 + temp


class NewResBlock_separate_prelu_crop(nn.Sequential):
    def __init__(self, C: int = 64, C1: int = 160, C21: int = 32, mul: bool = False):
        super().__init__()
        self.prelu = nn.PReLU()
        self.conv1_11 = Conv(C1, C, kernel_size=1, post_activation=None, mul=mul)
        self.conv2_13 = Conv(
            C,
            C,
            kernel_size=3,
            padding=(0, 0),
            post_activation=None,
            is_separable=True,
            is_horizontal=True,
            hidden_separable_channels=C21,
            mul=mul,
        )
        self.conv3_31 = Conv(
            C,
            C,
            kernel_size=3,
            padding=(0, 0),
            post_activation=None,
            is_separable=True,
            is_horizontal=False,
            hidden_separable_channels=C21,
            mul=mul,
        )
        self.conv4_11 = Conv(C, C1, kernel_size=1, post_activation=None, mul=mul)

    def forward(
        self, x: torch.Tensor, activate_multiplier: torch.Tensor
    ) -> torch.Tensor:
        temp = x[:, :, 1:-1, 1:-1]
        x1 = self.prelu(x)
        x2 = self.conv1_11(x1, activate_multiplier)
        x3 = self.conv2_13(x2, activate_multiplier)
        x4 = self.conv3_31(x3, activate_multiplier)
        x5 = self.conv4_11(x4, activate_multiplier)
        return x5 + temp


class Slice_only_y(nn.Sequential):
    def __init__(self):
        super().__init__()

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return x[:, :, 1:-1, :]


class Slice_only_x(nn.Sequential):
    def __init__(self):
        super().__init__()

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return x[:, :, :, 1:-1]


class SplitLumaChromaBlocks(nn.Module):
    def __init__(
        self,
        N_Y: int = 6,
        N_UV: int = 1,
        C_Y: int = 32,
        C_UV: int = 16,
        C1_Y: int = 96,
        C1_UV: int = 32,
        C21_Y: int = 32,
        C21_UV: int = 16,
        output_channels_y: int = 4,
        output_channels_uv: int = 2,
    ):
        super().__init__()

        self.Y_upper_extra_crop = 1 - N_Y[3]
        self.Y_lower_extra_crop = 1 - N_Y[1]
        self.Y_no_upper_extra_crop = N_Y[3]
        self.Y_no_lower_extra_crop = N_Y[1]
        self.split_y_path = nn.ModuleList(
            m
            for m in [
                Conv(C_Y, C1_Y, kernel_size=1, post_activation=None, mul=True),
                *[
                    NewResBlock_separate_prelu(C_Y, C1_Y, C21_Y, mul=True)
                    for _ in range(N_Y[0])
                ],  # Start with full margin 36x36
                *[
                    NewResBlock_separate_prelu_crop(C_Y, C1_Y, C21_Y, mul=True)
                    for _ in range(N_Y[1])
                ],  # Go down once to 34x34
                *[
                    NewResBlock_separate_prelu(C_Y, C1_Y, C21_Y, mul=True)
                    for _ in range(N_Y[2])
                ],  # continue once at 34x34
                *[
                    NewResBlock_separate_prelu_crop(C_Y, C1_Y, C21_Y, mul=True)
                    for _ in range(N_Y[3])
                ],  # go down once again to 32x32
                *[
                    NewResBlock_separate_prelu(C_Y, C1_Y, C21_Y, mul=True)
                    for _ in range(N_Y[4])
                ],  # continue with 32x32 for the rest
                Conv(C1_Y, C_Y, kernel_size=1, post_activation=None, mul=True),
                # If we need extra cropping, we will do padding = (0,0) here.
                *[
                    Conv(
                        C_Y,
                        C_Y,
                        kernel_size=3,
                        padding=(0, 0),
                        is_separable=True,
                        is_horizontal=True,
                        hidden_separable_channels=C21_Y,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.Y_upper_extra_crop)
                ],
                *[
                    Conv(
                        C_Y,
                        C_Y,
                        kernel_size=3,
                        padding=(0, 0),
                        is_separable=True,
                        is_horizontal=False,
                        hidden_separable_channels=C21_Y,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.Y_upper_extra_crop)
                ],
                # Otherwise, we will do padding = (1,1) (which is implicit if not specified).
                *[
                    Conv(
                        C_Y,
                        C_Y,
                        kernel_size=3,
                        is_separable=True,
                        is_horizontal=True,
                        hidden_separable_channels=C21_Y,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.Y_no_upper_extra_crop)
                ],
                *[
                    Conv(
                        C_Y,
                        C_Y,
                        kernel_size=3,
                        is_separable=True,
                        is_horizontal=False,
                        hidden_separable_channels=C21_Y,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.Y_no_upper_extra_crop)
                ],
                Conv(C_Y, C_Y, kernel_size=1, mul=True),
                # If we need extra cropping, we will do padding = (0,0) here.
                *[
                    Conv(
                        C_Y,
                        output_channels_y,
                        kernel_size=3,
                        padding=(0, 0),
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.Y_lower_extra_crop)
                ],
                # Otherwise, we will do padding = (1,1) (which is implicit if not specified).
                *[
                    Conv(
                        C_Y,
                        output_channels_y,
                        kernel_size=3,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.Y_no_lower_extra_crop)
                ],
            ]
        )

        self.UV_upper_extra_crop = 1 - N_UV[3]
        self.UV_lower_extra_crop = 1 - N_UV[1]
        self.UV_no_upper_extra_crop = N_UV[3]
        self.UV_no_lower_extra_crop = N_UV[1]
        self.split_uv_path = nn.ModuleList(
            m
            for m in [
                Conv(C_UV, C1_UV, kernel_size=1, post_activation=None, mul=True),
                *[
                    NewResBlock_separate_prelu(C_UV, C1_UV, C21_UV, mul=True)
                    for _ in range(N_UV[0])
                ],  # Start with full margin 36x36
                *[
                    NewResBlock_separate_prelu_crop(C_UV, C1_UV, C21_UV, mul=True)
                    for _ in range(N_UV[1])
                ],  # Go down once to 34x34
                *[
                    NewResBlock_separate_prelu(C_UV, C1_UV, C21_UV, mul=True)
                    for _ in range(N_UV[2])
                ],  # continue once at 34x34
                *[
                    NewResBlock_separate_prelu_crop(C_UV, C1_UV, C21_UV, mul=True)
                    for _ in range(N_UV[3])
                ],  # go down once again to 32x32
                *[
                    NewResBlock_separate_prelu(C_UV, C1_UV, C21_UV, mul=True)
                    for _ in range(N_UV[4])
                ],  # continue with 32x32 for the rest
                Conv(C1_UV, C_UV, kernel_size=1, post_activation=None, mul=True),
                # If we need extra cropping, we will do padding = (0,0) here.
                *[
                    Conv(
                        C_UV,
                        C_UV,
                        kernel_size=3,
                        padding=(0, 0),
                        is_separable=True,
                        is_horizontal=True,
                        hidden_separable_channels=C21_UV,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.UV_upper_extra_crop)
                ],
                *[
                    Conv(
                        C_UV,
                        C_UV,
                        kernel_size=3,
                        padding=(0, 0),
                        is_separable=True,
                        is_horizontal=False,
                        hidden_separable_channels=C21_UV,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.UV_upper_extra_crop)
                ],
                # Otherwise, we will do padding = (1,1) (which is implicit if not specified).
                *[
                    Conv(
                        C_UV,
                        C_UV,
                        kernel_size=3,
                        is_separable=True,
                        is_horizontal=True,
                        hidden_separable_channels=C21_UV,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.UV_no_upper_extra_crop)
                ],
                *[
                    Conv(
                        C_UV,
                        C_UV,
                        kernel_size=3,
                        is_separable=True,
                        is_horizontal=False,
                        hidden_separable_channels=C21_UV,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.UV_no_upper_extra_crop)
                ],
                Conv(C_UV, C_UV, kernel_size=1, mul=True),
                # If we need extra cropping, we will do padding = (0,0) here.
                *[
                    Conv(
                        C_UV,
                        output_channels_uv,
                        padding=(0, 0),
                        kernel_size=3,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.UV_lower_extra_crop)
                ],
                # Otherwise, we will do padding = (1,1) (which is implicit if not specified).
                *[
                    Conv(
                        C_UV,
                        output_channels_uv,
                        kernel_size=3,
                        post_activation=None,
                        mul=True,
                    )
                    for _ in range(self.UV_no_lower_extra_crop)
                ],
            ]
        )

        self.Cy = C_Y
        self.Cuv = C_UV

    def forward(
        self, x: torch.Tensor, activate_multiplier: torch.Tensor = None
    ) -> torch.Tensor:
        split_y_input = x[:, : self.Cy, :, :]
        split_uv_input = x[:, self.Cy : self.Cy + self.Cuv, :, :]

        y_output = split_y_input
        for m in self.split_y_path:
            y_output = m(y_output, activate_multiplier)

        uv_output = split_uv_input
        for m in self.split_uv_path:
            uv_output = m(uv_output, activate_multiplier)

        return torch.cat((y_output, uv_output), dim=1)


class SADLNet(nn.Module):
    """The network used during SADL inference"""

    def __init__(
        self,
        input_channels: Iterable[int] = [3, 3, 3, 1, 1, 1],
        input_kernels: Iterable[int] = [3, 3, 1, 1, 1, 1],
        D1: int = 8,
        D2: int = 4,
        D3: int = 2,
        D4: int = 1,
        D5: int = 1,
        D6: int = 64,
        N_Y: int = 6,
        N_UV: int = 1,
        C_Y: int = 32,
        C_UV: int = 16,
        C1_Y: int = 96,
        C1_UV: int = 32,
        C21_Y: int = 32,
        C21_UV: int = 16,
        output_channels_y: int = 4,
        output_channels_uv: int = 2,
    ):
        """
        Args:
            input_channels: the number of channels expected for each input
            input_kernels: the kernel size for each input convolution
            output_channels: the number of output channels
        """
        super().__init__()
        self.input_channels = input_channels
        self.input_kernels = input_kernels
        self.input_features = [D1, D2, D3, D4, D4, D5]

        self.multi_branch = MultiBranchModule(
            *[
                Conv(c, d, kernel_size=k, post_activation=None)
                for c, d, k in zip(
                    self.input_channels, self.input_features, self.input_kernels
                )
            ]
        )

        self.conv1 = Conv(sum(self.input_features), D6, kernel_size=1)

        self.conv2 = Conv(
            D6,
            D6,
            kernel_size=3,
            stride=2,
            post_activation=None,
            is_separable=True,
            is_horizontal=True,
            hidden_separable_channels=D6,
        )
        self.conv3 = Conv(
            D6,
            D6,
            kernel_size=3,
            stride=2,
            post_activation=None,
            is_separable=True,
            is_horizontal=False,
            hidden_separable_channels=D6,
        )
        self.conv4 = Conv(D6, C_Y + C_UV, kernel_size=1)
        self.split = SplitLumaChromaBlocks(
            N_Y,
            N_UV,
            C_Y,
            C_UV,
            C1_Y,
            C1_UV,
            C21_Y,
            C21_UV,
            output_channels_y,
            output_channels_uv,
        )

    def forward(self, inputs: torch.Tensor) -> torch.Tensor:
        y = self.multi_branch(inputs[:-2])
        y = self.conv1(y)
        y = self.conv2(y)
        y = self.conv3(y)
        y = self.conv4(y)
        activate_multipliers = torch.eq(inputs[-2], inputs[-1])
        y = self.split(y, activate_multipliers)
        return y

    def get_example_inputs(
        self, patch_size: Union[int, Tuple[int, int]] = 144, batch_size: int = 1
    ):
        patch_size = (
            (patch_size, patch_size) if isinstance(patch_size, int) else patch_size
        )
        x = [
            torch.rand(
                batch_size,
                conv.in_channels,
                *patch_size,
                device=conv.nonsep_conv.weight.device,
            )
            for conv in self.multi_branch.branches
        ]
        x.append(torch.ones(1))
        x.append(torch.ones(1))
        return x

    def to_onnx(
        self,
        filename: str,
        patch_size: int = 144,
        batch_size: int = 1,
        opset: int = 10,
        **kwargs,
    ) -> None:
        mode = self.training
        self.eval()
        torch.onnx.export(
            self,
            self.get_example_inputs(patch_size, batch_size),
            filename,
            opset_version=opset,
            **kwargs,
        )
        self.train(mode)


class Net(nn.Module):
    """Wrapper for SADL model that implements input pre- and post-processing for training."""

    def __init__(
        self,
        input_channels: Iterable[Iterable[str]] = [
            ["rec_before_dbf_Y", "rec_before_dbf_U", "rec_before_dbf_V"],
            ["pred_Y", "pred_U", "pred_V"],
            ["bs_Y", "bs_U", "bs_V"],
            ["qp_base"],
            ["qp_slice"],
            ["ipb_Y"],
        ],
        input_kernels: Iterable[int] = [3, 3, 1, 1, 1, 1],
        D1: int = 8,
        D2: int = 4,
        D3: int = 2,
        D4: int = 1,
        D5: int = 1,
        D6: int = 64,
        N_Y: int = 6,
        N_UV: int = 1,
        C_Y: int = 32,
        C_UV: int = 16,
        C1_Y: int = 96,
        C1_UV: int = 32,
        C21_Y: int = 32,
        C21_UV: int = 16,
        dct_ch: int = 4,
        path: str = None,
        adaptive_path: str = None,
    ):
        super(Net, self).__init__()
        assert len(input_channels) == len(
            input_kernels
        ), "[ERROR] input size and kernels size not equal"
        self.input_channels = input_channels
        sizes = [dct_ch + dct_ch // 2, dct_ch + dct_ch // 2, 3, 1, 1, 1]
        self.SADL_model = SADLNet(
            sizes,
            input_kernels,
            D1,
            D2,
            D3,
            D4,
            D5,
            D6,
            N_Y,
            N_UV,
            C_Y,
            C_UV,
            C1_Y,
            C1_UV,
            C21_Y,
            C21_UV,
            4 * dct_ch,
            2 * dct_ch,
        )
        self.chroma_upsampler = nn.Upsample(scale_factor=2, mode="nearest")
        self.dct_ch = dct_ch
        self.dct_size = 2
        self.fast_dct = FastDCT(self.dct_size, DEVICE)

    def preprocess_args(
        self, batch: Dict[str, torch.Tensor]
    ) -> Dict[str, torch.Tensor]:
        for name, data in batch.items():
            if "U" in name or "V" in name:
                batch[name] = self.chroma_upsampler(batch[name])

        sample_dct = {}
        for name, tensor in batch.items():
            if "qp" in name:
                yy = self.fast_dct.blockSubsampleLumaEE141_ps(tensor)
            elif "ipb_Y" in name:
                yy = self.fast_dct.blockSubsampleLumaEE141_ps(tensor)
            elif "bs_Y" in name:
                yy = self.fast_dct.blockSubsampleLumaEE141_ps(tensor)
            elif "_Y" in name:
                yy = self.fast_dct.blockDCT_ps(tensor)
            elif "_U" in name or "_V" in name:
                yy = self.fast_dct.blockDCT_ps_halfsize(tensor[:, :, ::2, ::2])
            else:
                raise ValueError("Unknown input name", name, " in applyDCT2().")
            sample_dct[name] = yy
        return [
            torch.cat([sample_dct[name] for name in input_], dim=1)
            for input_ in self.input_channels
        ]

    def postprocess_outputs(
        self, batch: Dict[str, torch.Tensor], out: torch.Tensor
    ) -> Tuple[torch.Tensor, torch.Tensor]:
        Y_res, UV_res = out.split([4 * self.dct_ch, 2 * self.dct_ch], dim=1)
        Y_res, UV_res = (
            F.pixel_shuffle(Y_res, 2),
            UV_res,
        )

        Y_res = self.fast_dct.iblockDCT_ps(Y_res)
        UV_res = self.fast_dct.iblockDCT_per_chUV(UV_res)

        return (
            Y_res + batch["rec_before_dbf_Y"][..., 8:-8, 8:-8],
            UV_res
            + torch.cat((batch["rec_before_dbf_U"], batch["rec_before_dbf_V"]), dim=1)[
                ..., ::2, ::2
            ][..., 4:-4, 4:-4],
        )

    def forward(
        self,
        batch: Dict[str, torch.Tensor],
        equal_left_side: torch.Tensor,
        equal_right_side: torch.Tensor,
    ) -> Tuple[torch.Tensor, torch.Tensor]:
        args = self.preprocess_args(batch)
        args.append(equal_left_side)
        args.append(equal_right_side)
        out = self.SADL_model(args)
        return self.postprocess_outputs(batch, out)
