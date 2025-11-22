import torch
import os
from model.network import Net
from collections import OrderedDict
import argparse

from utils import Convert_ONNX, Sim_ONNX


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--onnx_name", type=str, default="drf50k_float.onnx")
    args = parser.parse_args()

    torch.set_grad_enabled(False)

    ckp = torch.load("./model/model_RA.pt", map_location=torch.device("cpu"))
    if "Model" in ckp:
        ckp = ckp["Model"]

    # load checkpoint
    new_ckp = OrderedDict()
    for k, v in ckp.items():
        k = k.replace("module.", "")
        new_ckp[k] = v

    net = Net()
    net.load_state_dict(new_ckp, strict=True)
    net.eval()

    # store onnx
    base_dir = os.path.dirname(__file__)
    dummy_input = (
        torch.ones((1, 3, 256, 256)),
        torch.ones((1, 3, 256, 256)),
        torch.ones(1, 1, 16, 16),
    )
    dummy_input[0].requires_grad = False
    dummy_input[1].requires_grad = False
    dummy_input[2].requires_grad = False
    net_path = os.path.join(base_dir, "onnx", args.onnx_name)
    Convert_ONNX(net, dummy_input, net_path)
    net_sim_path = os.path.join(base_dir, "onnx", args.onnx_name)
    Sim_ONNX(net_path, net_sim_path)
