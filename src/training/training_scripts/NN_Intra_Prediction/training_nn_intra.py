"""
The copyright in this software is being made available under the BSD
License, included below. This software may be subject to other third party
and contributor rights, including patent rights, and no such rights are
granted under this license.

Copyright (c) 2010-2022, ITU/ISO/IEC
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

    Redistributions of source code must retain the above copyright notice,
    this list of conditions and the following disclaimer.
    Redistributions in binary form must reproduce the above copyright notice,
    this list of conditions and the following disclaimer in the documentation
    and/or other materials provided with the distribution.
    Neither the name of the ITU/ISO/IEC nor the names of its contributors may
    be used to endorse or promote products derived from this software without
    specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
THE POSSIBILITY OF SUCH DAMAGE.
"""

import argparse
import errno
import numpy
import onnx
import os
import re
import scipy
import shutil
import subprocess
import sys
import tensorflow as tf
import tensorflow_model_optimization
import tf2onnx
import time

from tensorflow_model_optimization.python.core.sparsity.keras.pruning_wrapper import (
    PruneLowMagnitude,
)

PATH_TO_DIRECTORY_ROOT_PROJECT = "../../../"

IS_LOSS_VISUALIZED = False

if IS_LOSS_VISUALIZED:
    import matplotlib
    try:
        matplotlib.use("Qt5Agg")
    except ImportError:
        matplotlib.use("Agg")
    import matplotlib.pyplot as plt


def create_apply_w_to_dense(nb_iters_training, frequency, are_weights_mmf_sparser):
    end_step = nb_iters_training - 600000

    def apply_w_to_dense(layer):
        if isinstance(layer, tf.keras.layers.Dense):
            if layer.trainable:

                # There is no sparsity constraint on the weights of the fully-connected layer
                # returning the unscaled log-probability for each LFNST group index.
                if layer.name == "dense_tmf":
                    raise ValueError("Error.")

                # In the fully-connected layer returning the prediction of the current block,
                # the ratio of non-zero weights is 50% at the end of the training.
                if layer.name == "dense_p":
                    fs_done = 0.5
                elif layer.name == "dense_mmf":
                    if are_weights_mmf_sparser:
                        fs_done = 0.9
                    else:
                        fs_done = 0.5
                else:
                    fs_done = 0.95
                return tensorflow_model_optimization.sparsity.keras.prune_low_magnitude(
                    layer,
                    pruning_schedule=tensorflow_model_optimization.sparsity.keras.PolynomialDecay(
                        0.0, fs_done, 0, end_step, power=4, frequency=frequency
                    ),
                )
        return layer

    return apply_w_to_dense


def getting_specialized(value_in):
    list_in = value_in.split(",")
    if not list_in[0] and not list_in[1]:
        return ()
    try:
        tuple_in = tuple(map(int, list_in))
    except ValueError:
        raise argparse.ArgumentTypeError(
            "{} does not contain two integers separated by a comma.".format(value_in)
        )
    if tuple_in[0] <= 0 or tuple_in[1] <= 0:
        raise argparse.ArgumentTypeError(
            "{} does not contain two strictly positive integers separated by a comma.".format(
                value_in
            )
        )
    else:
        return tuple_in


def get_individual_saved(value_in):
    if value_in > 8:
        return value_in // 2
    else:
        return value_in


def get_extensions_saved(value_in):
    if value_in <= 8:
        return (value_in << 1) + 4
    else:
        return value_in << 1


def collecting_inout(psingle, list_grouping, params_inline):
    for str_given_in in os.listdir(psingle):
        item = os.path.join(psingle, str_given_in)
        if os.path.isdir(item):
            collecting_inout(item, list_grouping, params_inline)
        else:
            if item.endswith(params_inline):
                list_grouping.append(item)


def save_probs_training(path_in, path_storage):
    list_grouping = []
    collecting_inout(path_in, list_grouping, "ccs_tm_saved.npy")
    ccs_saved = numpy.zeros((2, 7), dtype=numpy.int64)
    for item in list_grouping:
        ccs_saved += numpy.load(item)
    ccs_saved[numpy.equal(ccs_saved, 0)] = 1
    numpy.save(
        path_storage,
        ccs_saved.astype(numpy.float64)
        / numpy.tile(numpy.expand_dims(numpy.sum(ccs_saved, axis=1), axis=1), (1, 7)),
    )


def parse_example_df(serialized_e, batch_size, nb_lines_above, nb_lines_left, size_ctx_height, size_ctx_width, height_target, width_target, are_csts_mapgsym, is_dis_nn):
    features = {
        "data_written_0": tf.io.FixedLenFeature([], tf.string),
        "data_written_1": tf.io.FixedLenFeature([], tf.string),
        "data_written_2": tf.io.FixedLenFeature([], tf.string),
        "data_written_3": tf.io.FixedLenFeature([], tf.string),
        "data_written_4": tf.io.FixedLenFeature([], tf.string),
        "data_written_5": tf.io.FixedLenFeature([], tf.string),
        "data_written_7": tf.io.FixedLenFeature([], tf.string),
        "data_written_8": tf.io.FixedLenFeature([], tf.string)
    }
    if are_csts_mapgsym:
        features["data_written_6"] = tf.io.FixedLenFeature([], tf.string)
    dict_features = tf.io.parse_example(tf.ensure_shape(serialized_e, [batch_size]), features)
    dict_extra = {
        "ind_best": tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_7"], tf.uint8), [batch_size, 6]),
        "dis_best": tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_8"], tf.int64), [batch_size, 7] if is_dis_nn else [batch_size, 6])
    }
    if are_csts_mapgsym:
        dict_extra["csts_mapg"] = tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_6"], tf.float32), [batch_size, 14])
    return (
        tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_0"], tf.int16), [batch_size, nb_lines_above * (nb_lines_left + size_ctx_width)]),
        tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_1"], tf.int16), [batch_size, nb_lines_left * size_ctx_height]),
        tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_2"], tf.uint16), [batch_size, height_target * width_target]),
        tf.squeeze(tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_3"], tf.int16), [batch_size, 1]), axis=1),
        tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_4"], tf.uint16), [batch_size, 2 * width_target + 1]),
        tf.ensure_shape(tf.io.decode_raw(dict_features["data_written_5"], tf.uint16), [batch_size, 2 * height_target]),
        dict_extra
    )


def create_map_range_statically(
    batch_size, nb_lines_above, nb_lines_left, size_ctx_height, size_ctx_width, model
):
    @tf.function(
        input_signature=(
            tf.TensorSpec(
                [batch_size, nb_lines_above * (nb_lines_left + size_ctx_width)],
                dtype=tf.int16,
            ),
            tf.TensorSpec(
                [batch_size, size_ctx_height * nb_lines_left], dtype=tf.int16
            ),
            tf.TensorSpec([], dtype=tf.bool),
        )
    )
    def map_range_statically(pa_flattened, pl_flattened, is_t_bool):
        return model(
            (
                tf.concat(
                    (
                        tf.reshape(
                            tf.transpose(
                                tf.reshape(
                                    tf.cast(pa_flattened, tf.float32) / 4.0,
                                    (
                                        pa_flattened.shape[0],
                                        nb_lines_above,
                                        nb_lines_left + size_ctx_width,
                                        1,
                                    ),
                                ),
                                perm=[0, 2, 1, 3],
                            ),
                            (
                                pa_flattened.shape[0],
                                nb_lines_above * (nb_lines_left + size_ctx_width),
                            ),
                        ),
                        tf.cast(pl_flattened, tf.float32) / 4.0,
                    ),
                    1,
                ),
            ),
            training=is_t_bool,
        )

    return map_range_statically


def glob_at_last(tensor_in, tensor_out):
    return tf.reshape(
        tf.gather_nd(
            tf.reshape(tensor_in, (-1, tensor_in.shape[-1])),
            tf.concat(
                (
                    tf.expand_dims(
                        tf.range(
                            0,
                            numpy.prod(tensor_out.shape).item(),
                            dtype=tensor_out.dtype,
                        ),
                        1,
                    ),
                    tf.reshape(tensor_out, (numpy.prod(tensor_out.shape).item(), 1)),
                ),
                1,
            ),
        ),
        tensor_out.shape,
    )


def create_compute_component_tm_statically(batch_size, updown_single):
    @tf.function(
        input_signature=(
            tf.TensorSpec([batch_size, 2, 7], dtype=tf.float32),
            tf.TensorSpec([batch_size, 14], dtype=tf.float32),
        )
    )
    def compute_component_tm_statically(ulogs, trgts_prov):
        intermediate_0 = tf.reshape(trgts_prov, ulogs.shape)
        intermediate_1 = tf.argmin(intermediate_0, axis=2)
        return tf.reduce_sum(
            tf.reduce_mean(
                glob_at_last(
                    tf.tile(tf.expand_dims(updown_single, 0), (ulogs.shape[0], 1, 1)),
                    intermediate_1,
                )
                * (
                    tf.nn.sparse_softmax_cross_entropy_with_logits(
                        labels=intermediate_1, logits=ulogs
                    )
                    + tf.reduce_sum(
                        tf.nn.softmax(ulogs)
                        * (
                            intermediate_0
                            / tf.tile(
                                tf.reduce_min(intermediate_0, axis=2, keepdims=True),
                                (1, 1, intermediate_0.shape[2]),
                            )
                            - 1.0
                        ),
                        axis=2,
                    )
                ),
                axis=0,
            )
        )

    return compute_component_tm_statically


def create_compute_components_mm_statically(
    batch_size, height_target, width_target, model, is_obj_changed
):
    @tf.function(
        input_signature=(
            tf.TensorSpec(
                [batch_size, height_target, width_target, 1], dtype=tf.float32
            ),
            tf.TensorSpec([batch_size, height_target * width_target], dtype=tf.uint16),
            tf.TensorSpec([batch_size], dtype=tf.int16),
            tf.TensorSpec([batch_size, 67], dtype=tf.float32),
            tf.TensorSpec([batch_size], dtype=tf.int32),
            tf.TensorSpec([67], dtype=tf.float32),
        )
    )
    def compute_components_mm_statically(
        pds, trgts_prov, ms_p, ulogs, trgts_alv, wghts_alv
    ):
        intermediate = tf.squeeze(
            (
                4.0 * pds
                + tf.reshape(
                    tf.cast(ms_p, tf.float32),
                    tuple([ms_p.shape[0]] + (len(pds.shape) - 1) * [1]),
                )
            )
            - tf.cast(tf.reshape(trgts_prov, pds.shape), tf.float32),
            axis=3,
        )
        if intermediate.dtype == tf.float64:
            dtype_numpy = numpy.float64
        elif intermediate.dtype == tf.float32:
            dtype_numpy = numpy.float32
        elif intermediate.dtype == tf.int64:
            dtype_numpy = numpy.int64
        elif intermediate.dtype == tf.int32:
            dtype_numpy = numpy.int32
        cumul = tf.zeros((), dtype=tf.float32)
        for layer in model.layers:
            if layer.trainable_weights:
                cumul += tf.reduce_sum(tf.abs(layer.trainable_weights[0]))
        coeffs_transf = tf.matmul(
            tf.matmul(
                tf.constant(
                    numpy.tile(
                        numpy.reshape(
                            scipy.linalg.hadamard(
                                intermediate.shape[-2],
                                dtype=dtype_numpy,
                            ),
                            tuple(
                                [1] * (len(intermediate.shape) - 2)
                                + [
                                    intermediate.shape[-2],
                                    intermediate.shape[-2],
                                ]
                            ),
                        ),
                        tuple(intermediate.shape[0:-2] + [1, 1]),
                    )
                ),
                intermediate,
            ),
            tf.constant(
                numpy.tile(
                    numpy.reshape(
                        scipy.linalg.hadamard(
                            intermediate.shape[-1], dtype=dtype_numpy
                        ),
                        tuple(
                            [1] * (len(intermediate.shape) - 2)
                            + [
                                intermediate.shape[-1],
                                intermediate.shape[-1],
                            ]
                        ),
                    ),
                    tuple(intermediate.shape[0:-2] + [1, 1]),
                )
            ),
        )
        satds_c = tf.reduce_sum(
            tf.abs(coeffs_transf),
            axis=(len(intermediate.shape) - 2, len(intermediate.shape) - 1),
        )
        if is_obj_changed:
            sads_c = tf.reduce_sum(
                tf.abs(intermediate),
                axis=(len(intermediate.shape) - 2, len(intermediate.shape) - 1),
            )
            comp_pred_indv = satds_c - 0.75 * tf.abs(coeffs_transf[..., 0, 0]) + sads_c
        else:
            comp_pred_indv = satds_c
        return (
            tf.reduce_mean(comp_pred_indv),
            5.0e-4
            * tf.reduce_mean(
                glob_at_last(
                    tf.tile(tf.expand_dims(wghts_alv, 0), (pds.shape[0], 1)), trgts_alv
                )
                * tf.nn.sparse_softmax_cross_entropy_with_logits(
                    labels=trgts_alv, logits=ulogs
                )
            ),
            5.0e-5 * cumul,
        )

    return compute_components_mm_statically


def create_compute_grads_tm_statically(
    batch_size,
    nb_lines_above,
    nb_lines_left,
    size_ctx_height,
    size_ctx_width,
    model,
    map_range_statically,
    compute_component_tm_statically,
):
    @tf.function(
        input_signature=(
            tf.TensorSpec(
                [batch_size, nb_lines_above * (nb_lines_left + size_ctx_width)],
                dtype=tf.int16,
            ),
            tf.TensorSpec(
                [batch_size, size_ctx_height * nb_lines_left], dtype=tf.int16
            ),
            tf.TensorSpec([batch_size, 14], dtype=tf.float32),
        )
    )
    def compute_grads_tm_statically(pa_flattened, pl_flattened, trgts_prov):
        with tf.GradientTape() as tape:
            comp_isolated = compute_component_tm_statically(
                map_range_statically(pa_flattened, pl_flattened, tf.constant(True))[2],
                trgts_prov,
            )
        return (tape.gradient(comp_isolated, model.trainable_weights), comp_isolated)

    return compute_grads_tm_statically


def create_compute_grads_mm_statically(
    batch_size,
    nb_lines_above,
    nb_lines_left,
    size_ctx_height,
    size_ctx_width,
    height_target,
    width_target,
    model,
    map_range_statically,
    compute_components_mm_statically,
):
    @tf.function(
        input_signature=(
            tf.TensorSpec(
                [batch_size, nb_lines_above * (nb_lines_left + size_ctx_width)],
                dtype=tf.int16,
            ),
            tf.TensorSpec(
                [batch_size, size_ctx_height * nb_lines_left], dtype=tf.int16
            ),
            tf.TensorSpec([batch_size, height_target * width_target], dtype=tf.uint16),
            tf.TensorSpec([batch_size], dtype=tf.int16),
            tf.TensorSpec([batch_size], dtype=tf.int32),
            tf.TensorSpec([67], dtype=tf.float32),
        )
    )
    def compute_grads_mm_statically(
        pa_flattened, pl_flattened, trgts_prov, ms_p, trgts_alv, wghts_alv
    ):
        with tf.GradientTape() as tape:
            (pds, ulogs, _) = map_range_statically(
                pa_flattened, pl_flattened, tf.constant(True)
            )
            comp_isolated = tf.reduce_sum(
                tf.stack(
                    compute_components_mm_statically(
                        pds, trgts_prov, ms_p, ulogs, trgts_alv, wghts_alv
                    )
                )
            )
        return (tape.gradient(comp_isolated, model.trainable_weights), comp_isolated)

    return compute_grads_mm_statically


def update_mem_in(mem_in, reference_in, i_init):
    mem_in[i_init, :] = numpy.bincount(reference_in, minlength=mem_in.shape[1])


def compute_derived_once(mem_in):
    intermediate_0 = numpy.sum(mem_in, axis=0).astype(numpy.float32)
    intermediate_1 = intermediate_0 / numpy.sum(intermediate_0)
    intermediate_1[intermediate_1 < 1.0e-3] = 1.0e-3
    return 1.0 / intermediate_1


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Trains a neural network for intra prediction."
    )
    parser.add_argument(
        "path_to_directory_sets_training",
        help="path to the directory containing the different training sets",
    )
    parser.add_argument(
        "tuple_height_width_target",
        help="height of the target patch and its width",
        type=getting_specialized,
    )
    parser.add_argument(
        "tag_training_set", help="tag characterizing the current training set"
    )
    parser.add_argument(
        "tag_sparsity",
        help="tag characterizing the sparsity constraints on the weights",
    )
    parser.add_argument(
        "nb_files_expected_training",
        help="expected number of files \".tfrecord\" collected from the directory at `args.path_to_directory_sets_training`",
        type=int,
    )
    parser.add_argument(
        "--is_training_resumed_from_last_checkpoint",
        help="is the training resumed from the last checkpoint?",
        action="store_true",
        default=False,
    )
    parser.add_argument(
        "--nb_iters_snapshot",
        help="number of training iterations between two successive snapshots of the parameters of the neural network",
        type=int,
        default=400000,
        metavar="",
    )
    parser.add_argument(
        "--is_last_cycle",
        help="is it the last training cycle? If true, the final graph is stored in the directory at \"../../models_intra_prediction\" for the final rate-distortion tests",
        action="store_true",
        default=False,
    )
    parser.add_argument(
        "--is_dry_run",
        help="if given, \"dry-run\" is activated. \"dry-run\" enables to run quickly the entire training of the neural network-based intra prediction mode on very little data, for the purpose of forecasting grid issues",
        action="store_true",
        default=False,
    )
    parser.add_argument(
        "--is_partial",
        help="if given, the partial re-training of the neural network-based intra prediction mode from the training cycle of index 2 is done",
        action="store_true",
        default=False,
    )
    args = parser.parse_args()
    if args.is_dry_run and args.is_partial:
        raise ValueError("`args.is_dry_run` is True and `args.is_partial` is True.")
    if args.is_dry_run and args.nb_iters_snapshot > 200:
        raise ValueError("If dry-run is activated, `args.nb_iters_snapshot` must be smaller than 200. This enables to save at least one neural network model before reaching 400 training iterations.")
    is_tm_used = args.tag_training_set.endswith("_ttm")
    if args.tag_sparsity == "sparsity_0":
        is_sparsity_applied = False
    elif args.tag_sparsity == "sparsity_1":
        is_sparsity_applied = not is_tm_used
    else:
        raise ValueError(
            "`args.tag_sparsity` is equal to neither \"sparsity_0\" nor \"sparsity_1\"."
        )
    tag_shape_target = "target_{0}_{1}".format(
        args.tuple_height_width_target[0], args.tuple_height_width_target[1]
    )
    path_to_directory_top_tfrecords_training = os.path.join(
        args.path_to_directory_sets_training, tag_shape_target, args.tag_training_set
    )
    path_to_directory_saving = os.path.join(
        "results/training_pnn/",
        tag_shape_target,
        args.tag_training_set,
        args.tag_sparsity,
    )
    sre_match = re.search(
        r"(?<={0})\s*[0-9]+\s*(?={1})".format("partitioning_", "_reconstruction"),
        args.tag_training_set,
    )
    if sre_match is None:
        raise RuntimeError("Error.")
    index_cycle = int(sre_match.group(0))
    if args.is_partial and (index_cycle != 2 or args.tag_sparsity != "sparsity_0"):
        raise ValueError("`args.is_partial` is True and `index_cycle` is not equal to 2 or `args.tag_sparsity` is not equal to \"sparsity_0\".")
    if sys.version_info[0] < 3:
        try:
            os.makedirs(path_to_directory_saving)
        except OSError as err:
            if err.errno != errno.EEXIST:
                raise
    else:
        os.makedirs(path_to_directory_saving, exist_ok=True)
    if args.is_training_resumed_from_last_checkpoint:
        path_to_directory_loading = path_to_directory_saving
        if is_tm_used:
            path_to_pb_repres = os.path.join(
                path_to_directory_top_tfrecords_training, "pb_repres.npy"
            )
            if not os.path.isfile(path_to_pb_repres):
                save_probs_training(
                    path_to_directory_top_tfrecords_training, path_to_pb_repres
                )
    else:
        if is_sparsity_applied:
            path_to_directory_loading = os.path.join(
                "results/training_pnn/",
                tag_shape_target,
                args.tag_training_set,
                "sparsity_0",
            )
        else:
            if index_cycle and not args.is_partial:
                if is_tm_used:
                    path_to_pb_repres = os.path.join(
                        path_to_directory_top_tfrecords_training, "pb_repres.npy"
                    )
                    if not os.path.isfile(path_to_pb_repres):
                        save_probs_training(
                            path_to_directory_top_tfrecords_training, path_to_pb_repres
                        )
                    string_0 = "_ttm"
                else:
                    string_0 = ""
                sre_match = re.search(
                    "(?<={0})[a-zA-Z0-9_]+(?={1})".format(
                        "partitioning_{}_".format(index_cycle), string_0
                    ),
                    args.tag_training_set,
                )
                del string_0
                if sre_match is None:
                    raise RuntimeError("Error.")
                path_to_directory_loading = os.path.join(
                    "results/training_pnn/",
                    tag_shape_target,
                    "partitioning_{0}_{1}".format(index_cycle - 1, sre_match.group(0)),
                    args.tag_sparsity,
                )
            else:
                path_to_directory_loading = ""
    if (
        args.tuple_height_width_target[0] <= 8 or args.tuple_height_width_target[1] <= 8
    ) and args.tuple_height_width_target[0] * args.tuple_height_width_target[1] < 256:
        nb_lines_above = min(
            args.tuple_height_width_target[0], args.tuple_height_width_target[1]
        )
        nb_lines_left = nb_lines_above
    else:
        nb_lines_above = get_individual_saved(args.tuple_height_width_target[0])
        nb_lines_left = get_individual_saved(args.tuple_height_width_target[1])
    size_ctx_height = get_extensions_saved(args.tuple_height_width_target[0])
    size_ctx_width = get_extensions_saved(args.tuple_height_width_target[1])
    if args.tuple_height_width_target[0] <= 8 or args.tuple_height_width_target[1] <= 8:
        nb_layers_tfc = 2
    else:
        nb_layers_tfc = 3
    node_ip = tf.keras.Input(
        shape=(
            nb_lines_above * (nb_lines_left + size_ctx_width)
            + nb_lines_left * size_ctx_height,
        ),
        name="node_flattened_contexts",
        dtype=tf.float32,
    )
    node_rp = node_ip
    for i in range(nb_layers_tfc):
        if i == 0:
            stddev = 0.01
        else:
            stddev = 1.0 / numpy.sqrt(node_rp.shape[1]).item()
        if i == nb_layers_tfc - 1:
            nb_neurons = 1216
        else:

            # For the three neural networks predicting blocks of sizes 4x4,
            # 8x4, and 16x16 respectively, each hidden layer excluding the
            # last one owns 640 neurons instead of 1216.
            if args.tuple_height_width_target[0] == 4 and args.tuple_height_width_target[1] == 4 or args.tuple_height_width_target[0] == 4 and args.tuple_height_width_target[1] == 8 or args.tuple_height_width_target[0] == 8 and args.tuple_height_width_target[1] == 4 or args.tuple_height_width_target[0] >= 16 and args.tuple_height_width_target[1] >= 16:
                nb_neurons = 640
            else:
                nb_neurons = 1216
        node_rp = tf.keras.layers.Dense(
            nb_neurons,
            activation=tf.keras.layers.LeakyReLU(alpha=0.0625, name="leaky_relu"),
            use_bias=False,
            kernel_initializer=tf.keras.initializers.RandomNormal(stddev=stddev),
            name="dense_{}".format(i)
        )(node_rp)
        del stddev
    del nb_layers_tfc

    # Names of the three layers of the fully-connected neural network returning the three outputs:
    #     "dense_p": fully-connected layer returning the prediction of the current block
    #     "dense_mmf": fully-connected layer returning the unscaled log-probability for each of the 67 VVC intra prediction modes
    #     "dense_tmf": fully-connected layer returning the unscaled log-probability for each LFNST group index.
    model = tf.keras.Model(
        inputs=node_ip,
        outputs=(
            tf.keras.layers.Reshape(
                (
                    args.tuple_height_width_target[0],
                    args.tuple_height_width_target[1],
                    1,
                ),
                name="reshape_p",
            )(
                tf.keras.layers.Dense(
                    args.tuple_height_width_target[0]
                    * args.tuple_height_width_target[1],
                    activation=None,
                    use_bias=False,
                    kernel_initializer=tf.keras.initializers.RandomNormal(stddev=0.01),
                    name="dense_p",
                )(node_rp)
            ),
            tf.keras.layers.Dense(
                67,
                activation=None,
                kernel_initializer=tf.keras.initializers.RandomNormal(stddev=2.0e-3),
                name="dense_mmf",
            )(node_rp),
            tf.keras.layers.Reshape((2, 7), name="reshape_tmf")(
                tf.keras.layers.Dense(
                    14,
                    activation=None,
                    kernel_initializer=tf.keras.initializers.RandomNormal(
                        stddev=3.0e-3
                    ),
                    name="dense_tmf",
                )(node_rp)
            ),
        ),
        name="prediction_neural_network",
    )
    if is_tm_used:
        for layer in model.layers:
            if layer.name != "dense_tmf":
                layer.trainable = False
    else:
        model.get_layer(name="dense_tmf").trainable = False
    if is_tm_used:
        nb_iters_training = 800000
        optimizer = tf.optimizers.Adam(
            learning_rate=tf.optimizers.schedules.PiecewiseConstantDecay(
                [
                    nb_iters_training - 400000,
                    nb_iters_training - 200000,
                    nb_iters_training - 100000,
                ],
                [2.0e-4, 2.0e-5, 2.0e-6, 2.0e-7],
            )
        )
    else:
        if is_sparsity_applied:
            nb_iters_training = 6400000
            optimizer = tf.optimizers.Adam(
                learning_rate=tf.optimizers.schedules.PiecewiseConstantDecay(
                    [
                        nb_iters_training - 1800000,
                        nb_iters_training - 400000,
                        nb_iters_training - 200000,
                        nb_iters_training - 100000,
                    ],
                    [1.0e-4, 5.0e-5, 5.0e-6, 5.0e-7, 5.0e-8],
                )
            )
        else:
            if index_cycle == 0 or args.is_partial:
                nb_iters_training = 3200000
                optimizer = tf.optimizers.Adam(
                    learning_rate=tf.optimizers.schedules.PiecewiseConstantDecay(
                        [
                            nb_iters_training - 1800000,
                            nb_iters_training - 400000,
                            nb_iters_training - 200000,
                            nb_iters_training - 100000,
                        ],
                        [1.0e-4, 5.0e-5, 5.0e-6, 5.0e-7, 5.0e-8],
                    )
                )
            else:
                nb_iters_training = 800000
                optimizer = tf.optimizers.Adam(
                    learning_rate=tf.optimizers.schedules.PiecewiseConstantDecay(
                        [
                            nb_iters_training - 500000,
                            nb_iters_training - 200000,
                            nb_iters_training - 100000,
                            nb_iters_training - 50000,
                        ],
                        [1.0e-4, 5.0e-5, 5.0e-6, 5.0e-7, 5.0e-8],
                    )
                )
    node_mem_ccs = tf.Variable(tf.zeros((200, 67), dtype=tf.uint64), trainable=False)
    if is_sparsity_applied and args.is_training_resumed_from_last_checkpoint:
        model = tf.keras.models.clone_model(
            model, clone_function=create_apply_w_to_dense(nb_iters_training, 250, args.tuple_height_width_target[0] == 4 and args.tuple_height_width_target[1] == 4)
        )
    checkpoint = tf.train.Checkpoint(
        model=model, step=optimizer.iterations, mem_ccs_saved=node_mem_ccs
    )
    if path_to_directory_loading:
        path_to_latest_checkpoint = tf.train.latest_checkpoint(
            path_to_directory_loading
        )
        checkpoint.restore(path_to_latest_checkpoint).assert_consumed()
        print(
            "Initializing the model from the file at {}.".format(
                path_to_latest_checkpoint
            )
        )
    else:
        print("Initializing the model randomly.")
    if not args.is_training_resumed_from_last_checkpoint:
        if optimizer.iterations.numpy().item() == 0:
            print("Iteration of the optimizer already at 0.")
        else:
            optimizer.iterations.assign(0)
            print("Iteration of the optimizer reset to 0.")
    if is_sparsity_applied and not args.is_training_resumed_from_last_checkpoint:
        model = tf.keras.models.clone_model(
            model, clone_function=create_apply_w_to_dense(nb_iters_training, 250, args.tuple_height_width_target[0] == 4 and args.tuple_height_width_target[1] == 4)
        )
        checkpoint.model = model
    list_grouping = []
    collecting_inout(
        path_to_directory_top_tfrecords_training, list_grouping, ".tfrecord"
    )
    if len(list_grouping) != args.nb_files_expected_training:
        raise OSError(
            "{0} files have been collected whereas {1} files are expected.".format(
                len(list_grouping), args.nb_files_expected_training
            )
        )
    bs_fixed = 4096
    if len(list_grouping) == 1:
        [upstream] = list_grouping
    else:
        upstream = tf.data.Dataset.from_tensor_slices(list_grouping).shuffle(len(list_grouping), reshuffle_each_iteration=True)
    td_all = (
        tf.data.TFRecordDataset(upstream, num_parallel_reads=1)
        .repeat()
        .shuffle(64 * bs_fixed, reshuffle_each_iteration=True)
        .batch(bs_fixed, num_parallel_calls=tf.data.AUTOTUNE, deterministic=False)
        .map(
            lambda serialized_e : parse_example_df(serialized_e, bs_fixed, nb_lines_above, nb_lines_left, size_ctx_height, size_ctx_width, args.tuple_height_width_target[0], args.tuple_height_width_target[1], is_tm_used, index_cycle != 0),
            num_parallel_calls=tf.data.AUTOTUNE,
            deterministic=False
        )
        .prefetch(8)
    )
    del list_grouping
    i_td_all = iter(td_all)
    nb_iters_init = optimizer.iterations.numpy().item()
    if nb_iters_init > nb_iters_training:
        raise ValueError("`nb_iters_init` is not smaller than `nb_iters_training`.")
    nb_iters_remaining = nb_iters_training - nb_iters_init
    if not is_tm_used:
        mem_ccs = node_mem_ccs.numpy()
    map_range_statically = create_map_range_statically(
        bs_fixed, nb_lines_above, nb_lines_left, size_ctx_height, size_ctx_width, model
    )
    if is_tm_used:
        compute_component_tm_statically = create_compute_component_tm_statically(
            bs_fixed, tf.constant(1.0 / numpy.load(path_to_pb_repres), dtype=tf.float32)
        )
        compute_grads_tm_statically = create_compute_grads_tm_statically(
            bs_fixed,
            nb_lines_above,
            nb_lines_left,
            size_ctx_height,
            size_ctx_width,
            model,
            map_range_statically,
            compute_component_tm_statically,
        )
    else:
        compute_components_mm_statically = create_compute_components_mm_statically(
            bs_fixed,
            args.tuple_height_width_target[0],
            args.tuple_height_width_target[1],
            model,
            index_cycle >= 2
        )
        compute_grads_mm_statically = create_compute_grads_mm_statically(
            bs_fixed,
            nb_lines_above,
            nb_lines_left,
            size_ctx_height,
            size_ctx_width,
            args.tuple_height_width_target[0],
            args.tuple_height_width_target[1],
            model,
            map_range_statically,
            compute_components_mm_statically,
        )
    if is_sparsity_applied:
        callback_ws = tensorflow_model_optimization.sparsity.keras.UpdatePruningStep()
        callback_ws.set_model(model)
        callback_ws.on_train_begin()
    if IS_LOSS_VISUALIZED:
        list_iters = []
        list_losses = []
    t_start = time.time()
    for i in range(nb_iters_remaining):
        if args.is_dry_run and i == 400:
            print("As dry-run is activated, the training stops at 400 training iterations.")
            break
        (
            node_pa_flattened,
            node_pl_flattened,
            node_trgts_prov,
            node_ms_p,
            _,
            _,
            dict_nodes_extra,
        ) = next(i_td_all)
        if is_tm_used:
            (gradients_used, comp_isolated) = compute_grads_tm_statically(
                node_pa_flattened,
                node_pl_flattened,
                dict_nodes_extra["csts_mapg"],
            )
            optimizer.apply_gradients(zip(gradients_used, model.trainable_weights))
        else:
            trgts_alv = dict_nodes_extra["ind_best"][:, 0].numpy().astype(numpy.int32)
            update_mem_in(mem_ccs, trgts_alv, i % 200)
            if i == 0 or i % 200 == 0:
                wghts_alv = compute_derived_once(mem_ccs)
            (gradients_used, comp_isolated) = compute_grads_mm_statically(
                node_pa_flattened,
                node_pl_flattened,
                node_trgts_prov,
                node_ms_p,
                tf.constant(trgts_alv),
                tf.constant(wghts_alv),
            )
            optimizer.apply_gradients(zip(gradients_used, model.trainable_weights))
        if IS_LOSS_VISUALIZED:
            list_iters.append(optimizer.iterations.numpy().item())
            list_losses.append(comp_isolated.numpy().item())
        if (
            optimizer.iterations.numpy().item() % args.nb_iters_snapshot == 0
            or optimizer.iterations.numpy().item() == nb_iters_training
        ):
            if not is_tm_used:
                node_mem_ccs.assign(mem_ccs)
            checkpoint.save(os.path.join(path_to_directory_saving, "parameters"))
            print(
                "Learning rate at {0} training steps: {1}".format(
                    optimizer.iterations.numpy().item(),
                    round(optimizer.lr(optimizer.iterations).numpy().item(), 8),
                )
            )
        if optimizer.iterations.numpy().item() % 1000 == 0:
            if optimizer.iterations.numpy().item() != i + nb_iters_init + 1:
                raise AssertionError(
                    "The optimizer iteration is not equal to `i` + `nb_iters_init` + 1."
                )
            if is_sparsity_applied:
                for layer in model.layers:
                    if isinstance(layer, PruneLowMagnitude):
                        tf.debugging.assert_equal(
                            layer.pruning_step, optimizer.iterations, message="Error."
                        )
    if is_sparsity_applied:
        callback_ws.on_epoch_end(-1)
        model = tensorflow_model_optimization.sparsity.keras.strip_pruning(model)
        checkpoint.model = model
        checkpoint.save(os.path.join(path_to_directory_saving, "parameters"))
    t_stop = time.time()
    nb_hours = int((t_stop - t_start) / 3600)
    nb_minutes = int((t_stop - t_start) / 60)
    print(
        "\nThe training completed after {0} hours and {1} minutes.".format(
            nb_hours, nb_minutes - 60 * nb_hours
        )
    )
    path_to_directory_frozen = os.path.join(
        "results/freezing_graph_pnn/",
        tag_shape_target,
        args.tag_training_set,
        args.tag_sparsity,
        "float",
    )
    if sys.version_info[0] < 3:
        try:
            os.makedirs(path_to_directory_frozen)
        except OSError as err:
            if err.errno != errno.EEXIST:
                raise
    else:
        os.makedirs(path_to_directory_frozen, exist_ok=True)
    path_to_frozen_graph_onnx = os.path.join(
        path_to_directory_frozen, "graph_output.onnx"
    )
    path_to_frozen_graph_sadl = os.path.join(
        path_to_directory_frozen, "graph_output.pb"
    )
    onnx.save(
        tf2onnx.convert.from_keras(
            model,
            input_signature=(
                tf.TensorSpec(
                    [
                        1,
                        nb_lines_above * (nb_lines_left + size_ctx_width)
                        + nb_lines_left * size_ctx_height,
                    ],
                    dtype=tf.float32,
                ),
            ),
            opset=13,
        )[0],
        path_to_frozen_graph_onnx,
    )
    subprocess.check_call(
        [
            sys.executable,
            os.path.join(PATH_TO_DIRECTORY_ROOT_PROJECT, "sadl/converter/main.py"),
            "--input_onnx={}".format(path_to_frozen_graph_onnx),
            "--output={}".format(path_to_frozen_graph_sadl),
        ],
        shell=False,
    )
    if args.is_last_cycle:
        path_to_directory_test = "models_intra_prediction/target_{0}_{1}/float".format(
            args.tuple_height_width_target[0], args.tuple_height_width_target[1]
        )
        if not os.path.isdir(path_to_directory_test):
            os.makedirs(path_to_directory_test)
        shutil.copy(
            path_to_frozen_graph_sadl,
            os.path.join(path_to_directory_test, "graph_output.pb"),
        )
    print("The writing of the neural network graph in SADL format succeeded.")
    if IS_LOSS_VISUALIZED:
        path_to_directory_loss = os.path.join("visualization", tag_shape_target, args.tag_training_set, args.tag_sparsity)
        if not os.path.isdir(path_to_directory_loss):
            os.makedirs(path_to_directory_loss)
        iters_int32 = numpy.array(list_iters, dtype=numpy.int32)
        losses_collected_float64 = numpy.array(list_losses, dtype=numpy.float64)
        plt.plot(iters_int32, losses_collected_float64)[0]
        plt.title("Training loss over iterations")
        plt.xlabel("iteration")
        plt.ylabel("loss")
        plt.savefig(os.path.join(path_to_directory_loss, "loss.png"))
        plt.clf()
