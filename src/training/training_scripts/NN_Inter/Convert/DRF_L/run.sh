
# source activate env
RED='\e[31m'
RESET='\e[0m'

cd ./torch/drf_inference
# # generate ONNX
mkdir -p onnx
python -W ignore pytorch2onnx.py --onnx_name="drf_large_model_float32.onnx" > /dev/null
# convert ONNX to SADL
mkdir -p sadl
python ../../../../../../../sadl/converter/main.py  --force_transpose_constant_tensor_dim4 --input_onnx="./onnx/drf_large_model_float32.onnx" --output="./sadl/drf_large_model_float32.sadl" --verbose > /dev/null

cd ../../quant
# ! quantization DRF SADL models
echo -e "${RED}[INFO] Quantization DRF SADL models${RESET}"

# build sadl tools
cd ../../../../../../sadl/sample
mkdir -p sample_test
cd sample_test
cmake -DCMAKE_BUILD_TYPE=Release ..
make -j
cd ..

# quant model
cd ../../training/training_scripts/NN_Inter/Convert/DRF_L/quant

chmod +x auto_quantize_shell.sh
./auto_quantize_shell.sh

echo -e "${RED}[INFO] Quantization DRF Finished${RESET}"