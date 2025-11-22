"""
Utility functions related to decomposition operations on multiplier.
"""

from pathlib import Path
from typing import Dict, Any

from torch.utils.data import DataLoader
from v2_decomposed_parameters.util.stdout import suppress_stdout
from common.util.regex import get_regex_groups_from_org_zip_file
from trainer import Trainer
from wu_encoding import compress_one_model_and_2sadl


def determine_optimal_decp_id(
    decp_config: Dict[str, Any],
    arch: str,
    model_config: Dict[str, Any],
    lr: float,
    lr_patience: int,
    lr_gamma: float,
    weight_decay: float,
    block_size: int,
    border_size: int,
    base_nn_params: str,
    nn_params: str,
    optimiser_params: str,
    lr_scheduler_params: str,
    loss_op: Any,
    stop_patience: int,
    max_epochs: int,
    candidate_training_epochs: int,
    output_dir: Path,
    select_layer: bool,
    start_epoch: int,
    train_loader: DataLoader,
    num_param: int,
    nnr_models_dir: Path,
    onnx_models_dir: Path,
    sadl_float_dir: Path,
    sadl_int_dir: Path,
    quantizers_dir: Path,
    base_quantizers: str,
    map_orig_params_to_new: str,
    psnr_bit_ratio: float,
) -> str:
    """
    Determine index of the optimal size combintation of decomposition (decp_id) through evaluation of multiple candidates.

    :param decp_config: Configuration for available decompositions
    :param arch: Model architecture
    :param model_config: Model configuration
    :param lr: Learning rate
    :param lr_patience: Number of epochs to drop the learning rate when the loss stops improving
    :param lr_gamma: Learning rate drop factor for the scheduler
    :param weight_decay: Weight decay for regularisation
    :param block_size: Size of the luma block
    :param border_size: Size of the border to be added to the input patch (one side for chroma)
    :param base_nn_params: Abs path to NN parameters of base model
    :param nn_params: Abs path to NN parameters
    :param optimiser_params: Abs path to optimiser parameters
    :param lr_scheduler_params: Abs path to learning rate scheduler parameters
    :param loss_op: Loss operation
    :param stop_patience: Number of epochs to stop training when the metrics stops improving
    :param max_epochs: Max number of epochs
    :param candidate_training_epochs: Number of epoch used for determination process of size combination
    :param output_dir: Output directory
    :param select_layer: if select layer during the training
    :param start_epoch: Starting epoch
    :param train_loader: Training data loader
    :param num_param: number of parameters to be selected during the training
    :param nnr_models_dir: Path to nnr models
    :param onnx_models_dir: Path to onnx models
    :param sadl_float_dir: Path to SADL float models
    :param sadl_int_dir: Path to SADL integer models
    :param quantizers_dir: Path to quantizers
    :param base_quantizers: Abs path to base model quantizers
    :param map_orig_params_to_new: Abs path to file that maps original parameters to new parameters
    :param psnr_bit_ratio: Performance ratio between psnr and bit cost
    :return: Optimal decp_id
    """
    candidate_decp_gain = {}

    for candidate_id in decp_config["available_decp"]:
        with suppress_stdout():
            lr_tmp = lr * (max_epochs / candidate_training_epochs)
            trainer = Trainer(
                arch,
                model_config,
                lr_tmp,
                lr_patience,
                lr_gamma,
                weight_decay,
                block_size,
                border_size,
                base_nn_params,
                nn_params,
                optimiser_params,
                lr_scheduler_params,
                loss_op,
                stop_patience,
                candidate_training_epochs,
                output_dir,
                select_layer,
                candidate_id
            )

            trainer.train_loop(start_epoch, candidate_training_epochs, train_loader, num_param)

            compress_one_model_and_2sadl(
                arch,
                output_dir,
                base_nn_params,
                model_config,
                base_quantizers,
                map_orig_params_to_new,
                nnr_models_dir,
                onnx_models_dir,
                sadl_float_dir,
                sadl_int_dir,
                quantizers_dir,
                train_loader,
                block_size,
                border_size,
                candidate_id,
                False
            )

            output_stem = get_regex_groups_from_org_zip_file(Path(output_dir).name).group(1)
            gain, cost = trainer.validate(train_loader, Path(nnr_models_dir), output_stem)
            candidate_decp_gain[candidate_id] = (gain, cost)

        print(f"DecpID {{{candidate_id}}}: gain {gain:.5f}, cost {cost}")

    nnr_bit_cost_anchor = candidate_decp_gain["00"][1]

    decp_id = max(candidate_decp_gain.items(), key=lambda x: x[1][0] + (x[1][0] / (x[1][1] / nnr_bit_cost_anchor)) / psnr_bit_ratio)[0]

    return decp_id


def get_decp_psnr_bit_ratio(seq_name: str) -> int:
    """
    Determine ratio between PSNR and bitcost.

    The function maps different sequence types to their corresponding PSNR bit ratios:
    - A1, A2, B: 20
    - C: 12
    - D or F: 8
    - Others: 10

    :param seq_name: Name of the sequence to analyze
    :return: PSNR bit ratio value for the given sequence
    :raises: ValueError if sequence name is invalid
    """
    if not isinstance(seq_name, str) or not seq_name:
        raise ValueError("Invalid sequence name")

    if any(prefix in seq_name for prefix in ["A1_", "A2_", "B_"]):
        return 20
    elif "C_" in seq_name:
        return 12
    elif any(prefix in seq_name for prefix in ["D_", "F_"]):
        return 8
    else:
        return 10


def adjust_learning_rate_for_decp(lr: float, decp_id: str) -> float:
    """
    Adjust the learning rate based on the size of decomposition.

    Since number of parameters required to train is reduced by using decomposition, the learning rate should be increased accordingly.

    :param lr: Original learning rate
    :param decp_id: Decomposition ID
    :return: Adjusted learning rate
    """
    return lr * 2 if decp_id != "00" else lr
