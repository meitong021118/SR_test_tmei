import torch
import onnx


def Convert_ONNX(model, dummy_input, store_path, opset_version=16):
    """
    Convert model from PyTorch to ONNX.
    https://learn.microsoft.com/zh-cn/windows/ai/windows-ml/tutorials/pytorch-convert-model
    """
    # set the model to inference mode
    model.eval()

    # Export the model
    torch.onnx.export(
        model,  # model being run
        dummy_input,  # model input (or a tuple for multiple inputs)
        store_path,  # where to save the model
        export_params=True,  # store the trained parameter weights inside the model file
        opset_version=opset_version,  # the ONNX version to export the model to # * grid_sample需要用onnx version 16
        do_constant_folding=True,
    )  # ,  # whether to execute constant folding for optimization
    print("Model has been converted to ONNX")


def Sim_ONNX(onnx_path, store_path):
    """
    To simplify the onnx model.
    """
    import onnxsim

    onnx_model = onnx.load(onnx_path)
    model_sim, check = onnxsim.simplify(onnx_model)
    assert check, "Wrong in model similification."
    onnx.save(model_sim, store_path)
    print("Model has been simplified")
