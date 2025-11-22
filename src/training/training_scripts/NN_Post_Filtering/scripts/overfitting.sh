#!/usr/bin/bash

SEQ_NAME=$1
SEQ_QP=$2
BASE_MODEL_NAME=$3

conda activate nn-post-filter

################################################### Setup ###################################################

DATASET=${BASE}/post_filter_dataset/valid_data
PROPS=${BASE}/scripts/resources/properties/valid_data_properties.json

ROOT_OUTPUT_DIR=${BASE}/overfitting
mkdir -p "${ROOT_OUTPUT_DIR}"

SADL_DIR=${ROOT_OUTPUT_DIR}/sadl
mkdir -p "${SADL_DIR}"

NNR_DIR=${ROOT_OUTPUT_DIR}/nnr
mkdir -p "${NNR_DIR}"

OVER_FITTING_DIR=${ROOT_OUTPUT_DIR}/${SEQ_NAME}_${SEQ_QP}
mkdir -p "${OVER_FITTING_DIR}"

BASE_MODEL=$BASE/finetuning/base_models/${BASE_MODEL_NAME}

############################################### Over-fitting ################################################

cd ${BASE}/scripts || exit

python training.py --stage over-fitting --epochs 200 \
--train_dir ${DATASET} --train_prop_file ${PROPS} --train_seq_qp "${SEQ_QP}" --seq_name "${SEQ_NAME}" \
--base_model_dir "${BASE_MODEL}" --output_dir "${OVER_FITTING_DIR}" --cache_dataset

############################################## NNC/NNR encoding ##############################################

cd ${BASE}/NCTM || exit

python run/encode_multipliers.py --seq_name "${SEQ_NAME}" --seq_qp "${SEQ_QP}" \
--base_model_dir "${BASE_MODEL}" \
--overfitted_model_dir "${OVER_FITTING_DIR}"/overfitted_"${BASE_MODEL_NAME}"/OutputModel \
--dataset_dir "${DATASET}" --properties_file "${PROPS}" \
--output_dir "${NNR_DIR}" --cache_dataset

#################################### NNC/NNR decoding and model quantisation ###################################
#
# Int16 model

cd ${BASE}/NCTM || exit

NNR_BITSTREAM_INT16=${NNR_DIR}/${SEQ_NAME}_${SEQ_QP}_int16.nnr

python run/decode_multipliers.py --quantise \
--base_model_dir "${BASE_MODEL}" --nnr_bitstream "${NNR_BITSTREAM_INT16}" \
--output_file "${SADL_DIR}/${SEQ_NAME}_${SEQ_QP}_int16.sadl"

# Float model

cd ${BASE}/NCTM || exit

NNR_BITSTREAM_FLOAT=${SADL_DIR}/${SEQ_NAME}_${SEQ_QP}_float.nnr

python run/decode_multipliers.py \
--base_model_dir "${BASE_MODEL}" --nnr_bitstream "${NNR_BITSTREAM_FLOAT}" \
--output_file "${SADL_DIR}/${SEQ_NAME}_${SEQ_QP}_float.sadl"
