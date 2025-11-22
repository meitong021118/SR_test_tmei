#!/bin/bash

python3 -m venv ${HOME}/adaptive_filter
source ${HOME}/adaptive_filter/bin/activate

# Torch dependencies
pip install torch==1.12.1+cu113 torchvision==0.13.1+cu113 torchaudio==0.12.1 --extra-index-url https://download.pytorch.org/whl/cu113

pip install click==8.1.7 openpyxl

# NCTM dependencies
pip install protobuf==3.20.2 memory_profiler==0.55.0 dcase-util==0.2.10 pandas opencv-python scikit-image scikit-learn tensorflow-gpu==2.8.0

# SADL dependencies
pip install tqdm onnxoptimizer

deactivate
