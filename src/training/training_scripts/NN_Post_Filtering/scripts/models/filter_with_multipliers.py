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

import tensorflow as tf
from tensorflow.keras import Model
from tensorflow.keras.layers import Add, Conv2D, InputLayer, Lambda, Layer, LeakyReLU


class Multiplier(Layer):
    """
    Multiplier layer. It is initialised with ones
    """

    def __init__(self, units=1, **kwargs):
        super(Multiplier, self).__init__(**kwargs)
        self.units = units
        self._multiplier = None

    def build(self, input_shape):
        self._multiplier = tf.Variable(
            initial_value=tf.ones_initializer()(shape=(self.units,), dtype="float32"),
            trainable=True,
        )

    def call(self, inputs, **kwargs):
        return inputs * self._multiplier

    def get_config(self):
        config = super(Multiplier, self).get_config()
        config.update({"units": self.units})
        return config


class FilterWithMultipliers(Model):
    """
    Qualcomm's NN filter with multiplier layers.
    Let W be the conv kernel, b the bias terms and c the multipliers. The layer is applied in the following order:
    (w * x + b) * c
    """

    def __init__(self, **kwargs):
        super(FilterWithMultipliers, self).__init__()
        self.built = True

        self._input = InputLayer(input_shape=[72, 72, 10])

        self._conv1 = Conv2D(
            filters=72,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier1 = Multiplier(units=72)
        self._leaky1 = LeakyReLU(alpha=0.2)

        self._conv2 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier2 = Multiplier(units=72)
        self._leaky2 = LeakyReLU(alpha=0.2)

        self._conv3 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier3 = Multiplier(units=24)

        self._conv4 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier4 = Multiplier(units=24)

        self._conv5 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier5 = Multiplier(units=72)
        self._leaky3 = LeakyReLU(alpha=0.2)

        self._conv6 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier6 = Multiplier(units=24)

        self._conv7 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier7 = Multiplier(units=24)

        self._conv8 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier8 = Multiplier(units=72)
        self._leaky4 = LeakyReLU(alpha=0.2)

        self._conv9 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier9 = Multiplier(units=24)

        self._conv10 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier10 = Multiplier(units=24)

        self._conv11 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier11 = Multiplier(units=72)
        self._leaky5 = LeakyReLU(alpha=0.2)

        self._conv12 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier12 = Multiplier(units=24)

        self._conv13 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier13 = Multiplier(units=24)

        self._conv14 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier14 = Multiplier(units=72)
        self._leaky6 = LeakyReLU(alpha=0.2)

        self._conv15 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier15 = Multiplier(units=24)

        self._conv16 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier16 = Multiplier(units=24)

        self._conv17 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier17 = Multiplier(units=72)
        self._leaky7 = LeakyReLU(alpha=0.2)

        self._conv18 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier18 = Multiplier(units=24)

        self._conv19 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier19 = Multiplier(units=24)

        self._conv20 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier20 = Multiplier(units=72)
        self._leaky8 = LeakyReLU(alpha=0.2)

        self._conv21 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier21 = Multiplier(units=24)

        self._conv22 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier22 = Multiplier(units=24)

        self._conv23 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier23 = Multiplier(units=72)
        self._leaky9 = LeakyReLU(alpha=0.2)

        self._conv24 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier24 = Multiplier(units=24)

        self._conv25 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier25 = Multiplier(units=24)

        self._conv26 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier26 = Multiplier(units=72)
        self._leaky10 = LeakyReLU(alpha=0.2)

        self._conv27 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier27 = Multiplier(units=24)

        self._conv28 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier28 = Multiplier(units=24)

        self._conv29 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier29 = Multiplier(units=72)
        self._leaky11 = LeakyReLU(alpha=0.2)

        self._conv30 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier30 = Multiplier(units=24)

        self._conv31 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier31 = Multiplier(units=24)

        self._conv32 = Conv2D(
            filters=72,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier32 = Multiplier(units=72)
        self._leaky12 = LeakyReLU(alpha=0.2)

        self._conv33 = Conv2D(
            filters=24,
            kernel_size=(1, 1),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier33 = Multiplier(units=24)

        self._conv34 = Conv2D(
            filters=24,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier34 = Multiplier(units=24)

        self._conv35 = Conv2D(
            filters=6,
            kernel_size=(3, 3),
            strides=(1, 1),
            padding="same",
            dilation_rate=(1, 1),
        )
        self._multiplier35 = Multiplier(units=6)

        self._slice1 = Lambda(lambda x: x[:, 4:68, 4:68, :6])
        self._slice2 = Lambda(lambda x: x[:, 4:68, 4:68, :])
        self._add = Add()

        self.build([None, 72, 72, 10])

    def load_pretrained_weights(self, base_model_dir: str) -> None:
        """
        Loads weights from the pretrained model
        :param base_model_dir: Absolute path to the base model
        """
        base_model = tf.keras.models.load_model(base_model_dir)
        for src_var in base_model.variables:
            var_name = src_var.name

            for dst_var in self.variables:
                if var_name == dst_var.name:
                    dst_var.assign(src_var.numpy())
                    break

    def call(self, input_1):
        """
        Applies CNN
        :param input_1: Patches of size 72x72x10
        :return: filtered patches
        """
        x = self._input(input_1)

        y = self._conv1(x)
        y = self._multiplier1(y)
        y = self._leaky1(y)

        y = self._conv2(y)
        y = self._multiplier2(y)
        y = self._leaky2(y)

        y = self._conv3(y)
        y = self._multiplier3(y)

        y = self._conv4(y)
        y = self._multiplier4(y)

        y = self._conv5(y)
        y = self._multiplier5(y)
        y = self._leaky3(y)

        y = self._conv6(y)
        y = self._multiplier6(y)

        y = self._conv7(y)
        y = self._multiplier7(y)

        y = self._conv8(y)
        y = self._multiplier8(y)
        y = self._leaky4(y)

        y = self._conv9(y)
        y = self._multiplier9(y)

        y = self._conv10(y)
        y = self._multiplier10(y)

        y = self._conv11(y)
        y = self._multiplier11(y)
        y = self._leaky5(y)

        y = self._conv12(y)
        y = self._multiplier12(y)

        y = self._conv13(y)
        y = self._multiplier13(y)

        y = self._conv14(y)
        y = self._multiplier14(y)
        y = self._leaky6(y)

        y = self._conv15(y)
        y = self._multiplier15(y)

        y = self._conv16(y)
        y = self._multiplier16(y)

        y = self._conv17(y)
        y = self._multiplier17(y)
        y = self._leaky7(y)

        y = self._conv18(y)
        y = self._multiplier18(y)

        y = self._conv19(y)
        y = self._multiplier19(y)

        y = self._conv20(y)
        y = self._multiplier20(y)
        y = self._leaky8(y)

        y = self._conv21(y)
        y = self._multiplier21(y)

        y = self._conv22(y)
        y = self._multiplier22(y)

        y = self._conv23(y)
        y = self._multiplier23(y)
        y = self._leaky9(y)

        y = self._conv24(y)
        y = self._multiplier24(y)

        y = self._conv25(y)
        y = self._multiplier25(y)

        y = self._conv26(y)
        y = self._multiplier26(y)
        y = self._leaky10(y)

        y = self._conv27(y)
        y = self._multiplier27(y)

        y = self._conv28(y)
        y = self._multiplier28(y)

        y = self._conv29(y)
        y = self._multiplier29(y)
        y = self._leaky11(y)

        y = self._conv30(y)
        y = self._multiplier30(y)

        y = self._conv31(y)
        y = self._multiplier31(y)

        y = self._conv32(y)
        y = self._multiplier32(y)
        y = self._leaky12(y)

        y = self._conv33(y)
        y = self._multiplier33(y)

        y = self._conv34(y)
        y = self._multiplier34(y)

        y = self._conv35(y)
        y = self._multiplier35(y)

        x = self._slice1(x)
        y = self._slice2(y)
        y = self._add([x, y])
        return y

    def get_config(self):
        config = super(FilterWithMultipliers, self).get_config()
        config.update({"name": self.name})
        return config

    @classmethod
    def from_config(cls, config, custom_objects=None):
        return cls(**config)
