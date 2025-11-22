# Very Low Operating Point model training
## Overview
VLOP model has been trained utilizing the Stage 3 LOP training and validation datasets. To retrive the Stage 3 LOP datasets, please follow LOP guidelines. 

### 1. VLOP Training stage
VLOP training follows LOP training guidelines for Stage 3.
python3 training_scripts/NN_Filtering/common/training/main.py --json_config vlop_config.json --stage 3

#### 2. Convertion and quantization of the model
The last ONNX model of is converted into float SADL format following LOP guidelines. 
Similarly to LOP, VLOP float SADL model is quantized to int16 representation using naive_quantization SADL utility and ./VLOP/quantize/assigned_quant.txt assigned quantization file. 

#### 3. Test model
Inference testing of the VLOP model follows LOP guideline. 

