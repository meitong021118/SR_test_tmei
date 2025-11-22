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

import hashlib
import os
import sys
from pathlib import Path
from tempfile import NamedTemporaryFile
from typing import Dict

import numpy as np
import onnx
import torch

from common.conversion.onnx2sadl_modified import DTYPE_SADL, OPTYPE
from common.models import load_torch_model
from common.util.file_system import read_json_file, write_json_file

# used to load tensor in SADL, the max dimension of tensor is 6
MAX_DIMENSION = 6
verbose = 0


def md5file(filename):
    md5 = hashlib.md5()
    # handle content in binary form
    f = open(filename, "rb")
    while True:
        chunk = f.read(4096)
        if not chunk:
            break
        md5.update(chunk)
    return md5.hexdigest()


def load_prefix(sadl_file):
    L = int.from_bytes(sadl_file.read(4), byteorder="little")
    maxLength = 2048
    assert L > 0 and L + 1 < maxLength  # max name size
    layer_name = sadl_file.read(L).decode("utf-8")
    if verbose:
        print(f"  - name: {layer_name}")

    L = int.from_bytes(sadl_file.read(4), byteorder="little")
    assert 0 <= L < 8
    inputs_id = [
        int.from_bytes(sadl_file.read(4), byteorder="little") for _ in range(L)
    ]
    if verbose:
        print("  - inputs:", inputs_id)
    return layer_name


def load_internal_const(sadl_file):
    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    d = [0] * x
    for k in range(len(d)):
        d[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - tensor: {d}")

    num_elements = np.prod(d)
    ele_type = int.from_bytes(sadl_file.read(4), byteorder="little")

    if ele_type == DTYPE_SADL.FLOAT:
        ele_dtype = np.float32
        quantizer = 0
    elif ele_type == DTYPE_SADL.INT16:
        ele_dtype = np.int16
        quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")
    elif ele_type == DTYPE_SADL.INT32:
        ele_dtype = np.int32
        quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")
    else:
        if verbose:
            print("[ERROR] unknown internal type")

    element_size = np.dtype(ele_dtype).itemsize
    b_data = sadl_file.read(element_size * num_elements)
    data = np.frombuffer(b_data, ele_dtype)
    # dequantize data
    data = data / float(2**quantizer)

    if verbose:
        print("  - data:", end=" ")
    for k in range(4 if len(data) >= 4 else len(data)):
        if verbose:
            print(data[k], end=" ")
    if verbose:
        print("...")
    return d, data.copy(), quantizer


def load_internal_conv2d(sadl_file):
    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    strides = [0] * x
    for k in range(len(strides)):
        strides[k] = int.from_bytes(sadl_file.read(4), byteorder="little")

    if len(strides) == 2:
        strides = [1, strides[0], strides[1], 1]

    if len(strides) != 4:
        quit(f"[ERROR] invalid strides: {len(strides)}")

    if strides[0] != 1:
        quit(f"[ERROR] invalid strides[0]: {strides[0]}")

    if strides[3] != 1:
        quit(f"[ERROR] invalid strides[3]: {strides[3]}")

    if strides[1] != 1 and strides[1] != 2:
        quit(f"[ERROR] not 1 or 2: to check {strides}")

    if strides[2] != 1 and strides[2] != 2:
        quit(f"[ERROR] not 1 or 2: to check {strides}")

    if verbose:
        print(f"  - strides: {strides}")

    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    pads = [0] * x
    for k in range(len(pads)):
        pads[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - pads: {pads}")

    groups = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - groups: {groups}")

    quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - q: {quantizer}")


def load_internal_conv2dTranspose(sadl_file):
    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:  # Dimensions.MaxDim
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    strides = [0] * x
    for k in range(len(strides)):
        strides[k] = int.from_bytes(sadl_file.read(4), byteorder="little")

    if len(strides) == 2:
        strides = [1, strides[0], strides[1], 1]

    if len(strides) != 4:
        quit(f"[ERROR] invalid strides: {len(strides)}")

    if strides[0] != 1:
        quit(f"[ERROR] invalid strides[0]: {strides[0]}")

    if strides[3] != 1:
        quit(f"[ERROR] invalid strides[3]: {strides[3]}")

    if strides[1] != 2 or strides[2] != 2:
        quit(f"[ERROR] stride not 2: to check {strides}")

    if verbose:
        print(f"  - strides: {strides}")

    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:  # Dimensions.MaxDim
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    pads = [0] * x
    for k in range(len(pads)):
        pads[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
        if pads[k] != 1 and pads[k] != 2:
            quit(f"[ERROR] pads values not supported: {pads[k]}")

    if verbose:
        print(f"  - pads: {pads}")

    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    out_pads = [0] * x
    for k in range(len(out_pads)):
        out_pads[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
        if out_pads[k] != 1:
            quit(f"[ERROR] output pads !=1 {out_pads[k]}")

    if verbose:
        print(f"  - out_pads: {out_pads}")

    quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - q: {quantizer}")


def load_internal_flatten(sadl_file):
    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:  # Dimensions.MaxDim
        quit(f"[ERROR] invalid axis: {x}")

    m_axis = x
    if verbose:
        print(f"  - start axis: {m_axis}")


def load_internal_matmul(sadl_file):
    quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - q: {quantizer}")


def load_internal_maxpool(sadl_file):
    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions strides: {x}")

    strides = [0] * x
    for k in range(len(strides)):
        strides[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - strides: {strides}")

    if len(strides) != 4:
        quit(f"[ERROR] invalid strides: {len(strides)}")

    if strides[0] != 1:
        quit(f"[ERROR] invalid strides[0]: {strides[0]}")

    if strides[3] != 1:
        quit(f"[ERROR] invalid strides[3]: {strides[3]}")

    if strides[1] != strides[2]:
        quit(f"[ERROR] invalid stride H Vs: {strides}")

    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions kernel: {x}")

    kernel = [0] * x
    for k in range(len(kernel)):
        kernel[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - kernel: {kernel}")

    if len(kernel) != 4:
        quit(f"[ERROR] invalid kernel: {len(kernel)}")

    if kernel[0] != 1:
        quit(f"[ERROR] invalid kernel[0]: {kernel[0]}")

    if kernel[3] != 1:
        quit(f"[ERROR] invalid kernel[3]: {kernel[3]}")

    if kernel[1] != kernel[2]:
        quit(f"[ERROR] invalid kernel H V: {kernel}")

    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    pads = [0] * x
    for k in range(len(pads)):
        pads[k] = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - pads: {pads}")


def load_internal_mul(sadl_file):
    quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - q: {quantizer}")


def load_internal_placeholder(sadl_file):
    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    if x <= 0 or x > MAX_DIMENSION:  # Dimensions.MaxDim
        quit(f"[ERROR] invalid nb of dimensions: {x}")

    dims = [int.from_bytes(sadl_file.read(4), byteorder="little") for _ in range(x)]
    if len(dims) == 1:
        dims = [1] + dims

    quantizer = int.from_bytes(sadl_file.read(4), byteorder="little")

    if verbose:
        print(f"  - dim: {dims}")
    if verbose:
        print(f"  - q: {quantizer}")

    return quantizer


def load_internal_slice(sadl_file):
    start_h = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - start_h: {start_h}")

    end_h = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - end_h: {end_h}")

    start_w = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - start_w: {start_w}")

    end_w = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - end_w: {end_w}")

    start_c = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - start_c: {start_c}")

    end_c = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"  - end_c: {end_c}")


MAP_OPERATION_TO_LOAD_FUNC = {
    OPTYPE.Const: load_internal_const,
    OPTYPE.Conv2D: load_internal_conv2d,
    OPTYPE.Conv2DTranspose: load_internal_conv2dTranspose,
    OPTYPE.Flatten: load_internal_flatten,
    OPTYPE.MatMul: load_internal_matmul,
    OPTYPE.MaxPool: load_internal_maxpool,
    OPTYPE.Mul: load_internal_mul,
    OPTYPE.Placeholder: load_internal_placeholder,
    OPTYPE.Slice: load_internal_slice,
}


def load_internal(sadl_file, operation):
    try:
        op_func = MAP_OPERATION_TO_LOAD_FUNC[operation]
        out = op_func(sadl_file)
    except Exception:
        # No need to load internal for current layer
        return

    return out


def read_sadl_file(sadl_model_path):
    base_model_quantizers = {}
    sadl_file = open(sadl_model_path, "rb")
    magic = sadl_file.read(8).decode()
    if verbose:
        print(f"[INFO] read magic {magic}")

    x = int.from_bytes(sadl_file.read(4), byteorder="little")
    model_type = DTYPE_SADL(x).name
    if verbose:
        print(f"[INFO] Model type: {model_type}")

    nb_layers = int.from_bytes(sadl_file.read(4), byteorder="little")
    if verbose:
        print(f"[INFO] Num layers: {nb_layers}")

    # get input and output id
    nb = int.from_bytes(sadl_file.read(4), byteorder="little")
    ids_input = list(
        int.from_bytes(sadl_file.read(4), byteorder="little") for _ in range(nb)
    )
    nb = int.from_bytes(sadl_file.read(4), byteorder="little")
    ids_output = list(
        int.from_bytes(sadl_file.read(4), byteorder="little") for _ in range(nb)
    )
    if verbose:
        print("[INFO] input id:", ids_input)
    if verbose:
        print("[INFO] output id:", ids_output)

    # load layers
    const_layers = {}
    for k in range(nb_layers):
        layer_id = int.from_bytes(sadl_file.read(4), byteorder="little")
        layer_op = int.from_bytes(sadl_file.read(4), byteorder="little")
        if not (0 < layer_op < OPTYPE.Count):
            quit(f"[ERROR] Pb reading model: layer op {layer_op}")

        if verbose:
            print(f"[INFO] id: {layer_id} op {OPTYPE(layer_op).name}")
        layer_name = load_prefix(sadl_file)
        out = load_internal(sadl_file, OPTYPE(layer_op))
        if OPTYPE(layer_op) == OPTYPE.Placeholder:
            base_model_quantizers[layer_name] = out
        if OPTYPE(layer_op) == OPTYPE.Const:
            if (
                ".weight" in layer_name
                or ".bias" in layer_name
                or "PRelu" in layer_name
                or layer_name.isnumeric()
                and out[-1] != 0
            ):
                const_layers[layer_name] = {}
                const_layers[layer_name]["dimension"] = out[0]
                const_layers[layer_name]["data"] = out[1]
                base_model_quantizers[layer_name] = out[2]

    if verbose:
        print("[INFO] == end model loading ==\n")

    return const_layers, base_model_quantizers


def map_sadl_param_name_to_torch(layer_data: Dict, arch: str):
    # only names of PRelu need to be modified
    param_names = list(layer_data.keys())
    for i, k in enumerate(param_names):
        if "PRelu" in k:
            tokens = param_names[i - 1].split(".")
            if len(tokens) == 3 or "lop4" != arch:
                name_of_current_param = (
                    ".".join(tokens[:-2]) + "." + str(int(tokens[-2]) + 1) + ".weight"
                )
            else:
                tokens = param_names[i + 1].split(".")
                if "conv" in tokens[-3]:
                    name_of_current_param = ".".join(tokens[:-3]) + ".prelu" + ".weight"
                else:
                    tokens = param_names[i - 1].split(".")
                    name_of_current_param = (
                        ".".join(tokens[:-2]) + f".{int(tokens[-2]) + 1}" + ".weight"
                    )
            layer_data[name_of_current_param] = layer_data[k]
            layer_data.pop(k, None)


def create_model(orig_sadl_model, orig_model_config: Dict, arch: str):
    layer_data, base_model_quantizers = read_sadl_file(orig_sadl_model)
    map_sadl_param_name_to_torch(layer_data, arch)

    torch_model = load_torch_model(orig_model_config["model"]["path"], orig_model_config)

    if arch in ["lop2", "vlop", "lop4"]:
        for name in torch_model.SADL_model.state_dict().keys():
            dimension = layer_data[name]["dimension"]
            weights = torch.Tensor(layer_data[name]["data"])
            # in SADL, dim format of conv weights is WHC_inC_out, convert to C_outC_intWH here
            if len(dimension) == 4:
                weights = weights.reshape(dimension)
                weights = weights.permute(3, 2, 0, 1)
            torch_model.SADL_model.state_dict()[name][:] = weights
        return torch_model, base_model_quantizers

    if arch in ["lop3"]:
        for layer_param, torch_param in zip(
            layer_data, torch_model.SADL_model.state_dict().keys()
        ):
            dimension = layer_data[layer_param]["dimension"]
            weights = torch.Tensor(layer_data[layer_param]["data"])
            # in SADL, dim format of conv weights is WHC_inC_out, convert to C_outC_intWH here
            if len(dimension) == 4:
                weights = weights.reshape(dimension)
                weights = weights.permute(3, 2, 0, 1)
            torch_model.SADL_model.state_dict()[torch_param][:] = weights
            if layer_param.isnumeric():
                base_model_quantizers[
                    f"onnx::PRelu_{layer_param}"
                ] = base_model_quantizers[layer_param]
        return torch_model, base_model_quantizers


def map_params(orig_model_config, base_model_file) -> Dict[str, str]:
    orig_model = load_torch_model(orig_model_config["model"]["path"], orig_model_config)
    new_model = load_torch_model(orig_model_config["model"]["adaptive_path"], orig_model_config)

    orig_model.load_state_dict(torch.load(base_model_file))
    orig_params = orig_model.SADL_model.state_dict()
    new_params = new_model.SADL_model.state_dict()

    param_map = {}

    tmp_params = list()

    for new_param in new_params:
        if "multiplier" not in new_param:
            tmp_params.append(new_param)

    for orig_param, new_param in zip(orig_params.keys(), tmp_params):
        param_map[new_param] = orig_param

    # update PReLU value, otherwise, only 1 PReLU layer in onnx model
    for name in new_model.SADL_model.state_dict().keys():
        if "post_activation" in name or "prelu" in name:
            orig_name = param_map[name]
            weights = orig_model.SADL_model.state_dict()[orig_name]
            new_model.SADL_model.state_dict()[name][:] = weights

    # map name of PReLU
    with NamedTemporaryFile() as tmp_base_onnx, NamedTemporaryFile() as tmp_new_onnx:
        orig_model.SADL_model.to_onnx(tmp_base_onnx.name)
        new_model.SADL_model.to_onnx(tmp_new_onnx.name)
        map_prelu_name_from_onnx(tmp_base_onnx.name, tmp_new_onnx.name, param_map)

    return param_map


def get_prelu_names(onnx_file):
    onnx_model = onnx.load(onnx_file)
    names = []
    for node in onnx_model.graph.initializer:
        if "PRelu" in node.name:
            names.append(node.name)
    return names


def map_prelu_name_from_onnx(base_onnx_file, new_onnx_file, param_map):
    prelu_names_orig = get_prelu_names(base_onnx_file)
    prelu_names_new = get_prelu_names(new_onnx_file)

    for orig_name, new_name in zip(prelu_names_orig, prelu_names_new):
        param_map[new_name] = orig_name


if __name__ == "__main__":
    config = read_json_file("../common/resources/config.json")
    arch = sys.argv[1]

    if arch not in config["architecture"]:
        print(f"{arch} not supported")
        sys.exit(-1)

    model_config = read_json_file("models/models.json")[arch]
    config = config[arch]
    orig_sadl_model_i = config["sadl2torch"]["base_model_sadl_i"]
    torch_model_path = config["sadl2torch"]["base_model_torch"]

    verbose = 0

    # dequantized model
    torch_model_dq, base_quantizers = create_model(
        orig_sadl_model_i, model_config, arch
    )
    torch.save(torch_model_dq.state_dict(), torch_model_path)

    # save quantizers of base model
    base_quantizers_file = config["sadl2torch"]["base_model_quantizers"]
    write_json_file(base_quantizers, base_quantizers_file)

    org_to_new_params = map_params(model_config, torch_model_path)
    write_json_file(
        org_to_new_params, Path(config["sadl2torch"]["base_model_params_to_new"])
    )

    # NOTE: current scripts can be used to convert SADL0004 version to Torch
    if verbose:
        with NamedTemporaryFile() as tmp_onnx, NamedTemporaryFile() as tmp_sadl_f, NamedTemporaryFile() as tmp_sadl_i, NamedTemporaryFile() as tmp_quantizers:
            torch_model_dq.SADL_model.to_onnx(tmp_onnx.name)

            exit_code = os.system(
                f"python ../common/conversion/onnx2sadl_modified.py --input_onnx {tmp_onnx.name} --output {tmp_sadl_f.name} --out_quant {tmp_quantizers.name} --base_quantizers {base_quantizers_file}"
            )
            if exit_code:
                print("Conversion onnx to sadl failed")
                sys.exit(-1)

            exit_code = os.system(
                f"tail -n 1 {tmp_quantizers.name} | ./naive_quantization {tmp_sadl_f.name} {tmp_sadl_i.name}"
            )
            if exit_code:
                print("Quantisation failed")
                sys.exit(-1)

            # check equivalence of base int model and requantized dequantized base model
            src_md5 = md5file(orig_sadl_model_i)
            dst_md5 = md5file(tmp_sadl_i.name)

            if src_md5 != dst_md5:
                print(
                    "checksums of base model and re-quantised model are different, param names or sadl version might be different\n"
                    "check with sadl debug_model further"
                )
