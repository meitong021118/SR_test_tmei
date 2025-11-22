#!/bin/bash

EXE_PYTHON="python"

${EXE_PYTHON} -m venv venv_reproducing_training
source venv_reproducing_training/bin/activate
${EXE_PYTHON} -m pip install --upgrade pip
${EXE_PYTHON} -m pip install tensorflow==2.6.2
${EXE_PYTHON} -m pip install Pillow
${EXE_PYTHON} -m pip install onnx==1.10.0
${EXE_PYTHON} -m pip install scipy
${EXE_PYTHON} -m pip install tensorflow-model-optimization
${EXE_PYTHON} -m pip install tf2onnx
${EXE_PYTHON} -m pip install packaging
${EXE_PYTHON} -m pip install matplotlib
