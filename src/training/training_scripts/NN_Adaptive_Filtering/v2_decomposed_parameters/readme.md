# NN DecpAdaptive Filtering 

## Overview
Content-adaptive loop filter with a dimension-wise decomposed representation of multipliers.

### Size combination of decomposition
Four combinations of size of decomposition are configured in `models/mul_decp.json`, details are as follows:
| decp_id     | MulDim=8    | MulDim=16   | MulDim=32   | MulDim=128  | MulDim=144  | MulDim=176  |
| ----------- | ----------- | ----------- | ----------- | ----------- | ----------- | ----------- |
| "00"        | 8 -> 8      | 16 -> 16    | 32 -> 32    | 128 -> 128  | 144 -> 144  | 176 -> 176  |
| "01"        | 8 -> 8      | 16 -> 16    | 32 -> 4x8   | 128 -> 2x64 | 144 -> 2x72 | 176 -> 2x88 |
| "02"        | 8 -> 8      | 16 -> 16    | 32 -> 4x8   | 128 -> 128  | 144 -> 144  | 176 -> 176  |
| "03"        | 8 -> 8      | 16 -> 16    | 32 -> 2x16  | 128 -> 128  | 144 -> 144  | 176 -> 176  |

Users can modify the configuration in `models/mul_decp.json` to adjust (1) number of size combinations being used (i.e. how many `decp_id` being used) and (2) specific values of sizes ​​(i.e. which lengths of multipliers to be decomposed and what size of sub-dimension size to be decomposed into).

### Determination of size combination
Specific examples of size combination for each encoding case are provided in `resources/config_decp.json`. This information will be loaded before starting each overfitting pipeline.
```
decp_id = config_decp[seq_name]["QP"+str(qp)]["part"+str(part)]
```

The provided size combinations are obtained as followed:

1. For each size, the NN filter will overfit in a very small number of epochs (e.g., epoch=5).
2. The overfitted multipliers contained in the NN filter are compressed to generate the corresponding NNR bitstream.
3. The updated NN filter is validated to see how much gain being obtained.
4. The optimal size of decomposition is determined based on the ratio of PSNR improvement to the bitrate cost of the NNR bitstream.

Once `resources/config_decp.json` does not exist, an online determination process of size combination is invoked, involving the above process.


## Instructions

This document explains how to conduct the training and generate the models for inference.
The steps are:

0. Requirements
1. Set up
2. Data Preparation
3. Convert base models from SADL to Torch
4. Overfitting pipeline
5. Inference

## 0. Requirements

Working directory: `/src/training/training_scripts/NN_Adaptive_Filtering/v2_decomposed_parameters`.

Add the following 3 directories to the `PYTHONPATH`:

```shell
export PYTHONPATH=${PYTHONPATH}:${PWD}:${PWD}/..:${PWD}/../common
```

* Torch 1.12.1
* [MPEG NCTM repository](https://git.mpeg.expert/MPEG/Video/NNCoding/NCTM). This is used to code the weight-updates that result from the overfitting process.
* Executable file ```naive_quantization```. This is used to convert float SADL model to int SADL model.

**Note:** The executable file ```naive_quantization``` can be obtained by building SADL project. Then copy it to this workspace.

To get access to the NCTM repository, please follow these steps:

1. Request an account in [https://git.mpeg.expert/](https://git.mpeg.expert/)
2. Inform the AG/WG Convenor to request the account approval
3. Once the account has been approved, request to join the NCTM project to Werner Bailer (werner.bailer@joanneum.at)

The environment can be created with venv or anaconda:

### venv setup
`create_env.sh` can be used to create the virtual environment, called `adaptive_filter`

Start using with:

```shell
source ${HOME}/adaptive_filter/bin/activate
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${HOME}/adaptive_filter/lib
```

### anaconda setup

```shell
conda env create -f environment.yml
conda activate adaptive_filter
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${HOME}/anaconda3/envs/adaptive_filter/lib
```

Clone NCTM repository and apply the patch provided

```shell
git clone https://git.mpeg.expert/MPEG/Video/NNCoding/NCTM.git
cd NCTM
git checkout v1-v2-harmonization
```

Then, install NCTM as library on top of the active environment

```shell
python setup.py build
python setup.py install
```

The NCTM directory can be removed now.

## 1. Set up

All the parameters for training are taken from the [../resources/config.json](../resources/config.json) config file.
Mandatory updates based on your system:

* `orig_path`: abs path to original data (will be created)
* `deco_path`: abs path to decoded data (will be created)
* `output_path`: abs path to save the output files from the overfitting (will be created)

The overfitting data is organised in a specific way. Create the directory structure with the following command:

```shell
python common/create_dataset_dirs.py
```

As a result, the original data file structure will look as shown below. There is one directory for each video
sequence the names can be seen in [resources/datasets/jvet_labels.json](resources/datasets/jvet_labels.json)

```shell
orig
├── A1_CampfireParty
└── ...
```

The decoded data file structure will look like this:

```shell
deco
├── A1_CampfireParty
│   ├── 22
│   ├── 27
│   ├── 32
│   ├── 37
│   └── 42
└── ...
```

## 2. Data preparation

The video data is in yuv420p and yuv420p10le formats.

The following scripts saves to a json file the slice QP for each slice in a video sequence.

```shell
python common/data_preparation.py
```

### 2.1. Original data 

Copy the JVET RA NNVC CTC mandatory sequences into the corresponding directory under `orig_path`.

### 2.2. Video encoding and decoding

* For LOP2, use [NNVC-8.0rc3](https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM/-/tree/NNVC-8.0rc3/) and enable both the NN intra tool and the NN LOP2 loop-filter.
* For LOP3, use [NNVC-9.1rc](https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM/-/blob/NNVC-9.1rc/) and enable both the NN intra tool and the NN LOP3 loop-filter
* For VLOP, use [NNVC-9.1rc](https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM/-/blob/NNVC-9.1rc/) and enable both the NN intra tool and the NN VLOP loop-filter

**NOTE**: The decoded data should follow the file structure shown earlier. The output files can be re-organised
after the decoding process takes place. 

Save the following files:
  * Decoder log 
  * Reconstruction before the deblocking filter
  * Boundary strength
  * Prediction
  * Block Prediction Mode

These files will have the same name with different sequences as prefix across different QPs.
Check the file names in [../resources/config.json](../resources/config.json) under `nnvc`.

## 3. SADL model to Torch model

The torch model for training is generated from the original NN loop-filter in Int16 SADL format.
The same command will also create two JSON files: one with the model quantisers and one that maps the parameters of
the original NN loop-filter model to the model that contains the multiplier parameters.

### 3.1. LOP2 model

Run the command:

```shell
python conversion/sadl2torch.py lop2
```

The three output files will be located under the `resources` directory as follows:


```shell
resources
├── nnlf_lop2_model.pt
├── nnlf_lop2_quantizers.json
└── nnlf_lop2_params_to_new_model.json
```

### 3.2. LOP3 model

Run the command:

```shell
python conversion/sadl2torch.py lop3
```

The three output files will be located under the `resources` directory as follows:


```shell
resources
├── nnlf_lop3_model.pt
├── nnlf_lop3_quantizers.json
└── nnlf_lop3_params_to_new_model.json
```

### 3.3. VLOP model

Run the command:

```shell
python conversion/sadl2torch.py vlop
```


The three output files will be located under the `resources` directory as follows:

```shell
resources
├── nnlf_vlop_model.pt
├── nnlf_vlop_quantizers.json
└── nnlf_vlop_params_to_new_model.json
```

## 4. Overfitting pipeline

Overfitting pipeline includes following steps:

1. Trainings
2. Weight-update compression 
3. Conversion from Torch model to SADL model
4. Quantization of SADL float model

### 4.1 Overfitting
For each video sequence, the overfitting is done per intra-period and the overfitting is done by using layer-wise optimisation.

### 4.2 Weight-update compression
Here the weight-update is computed and compressed, generating an NNR/NNC bitstream. The reconstructed Torch model is saved as well.

### 4.3 Convert Torch models to SADL
The Torch model will be converted into ONNX first, converted into SADL float32 model and then quantised.

The sample script below launches in a single python process the overfitting pipeline for lop2 in the same class
(replace `<model_arch>` with lop2, lop3 or vlop):

```shell
CUDA_VISIBLE_DEVICES=2 python launch_pipeline.py --arch <model_arch> -vs A1_CampfireParty A1_FoodMarket A1_Tango--qps 22 27 32 37 42
CUDA_VISIBLE_DEVICES=3 python launch_pipeline.py --arch <model_arch> -vs A2_CatRobot A2_DaylightRoad A2_ParkRunning --qps 22 27 32 37 42
CUDA_VISIBLE_DEVICES=4 python launch_pipeline.py --arch <model_arch> -vs B_BasketBallDrive B_BQTerrace B_Cactus B_MarketPlace B_RitualDance --qps 22 27 32 37 42
CUDA_VISIBLE_DEVICES=0 python launch_pipeline.py --arch <model_arch> -vs C_BasketballDrill C_PartyScene C_BQMall C_RaceHorses_big --qps 22 27 32 37 42
CUDA_VISIBLE_DEVICES=1 python launch_pipeline.py --arch <model_arch> -vs D_BasketBallPass D_BQSquare D_BlowingBubbles D_RaceHorses_s --qps 22 27 32 37 42
CUDA_VISIBLE_DEVICES=5 python launch_pipeline.py --arch <model_arch> -vs F_ArenaOfValor F_BBDrillText F_SlideEditing F_SlideShow --qps 22 27 32 37 42
```

The overfitting results will be in `<output_path>/overfittings`.
The Weight-update compression results will be in `<output_path>/nnr_models`
The float SADL models will be in `<output_path>/sadl_float_models`
The int SADL models will be in `<output_path>/sadl_int_models`

The directory structure will look as shown below (class_seqQP_partPartIdx):

```shell
<output_path>
├── overfittings
│   ├── D_BlowingBubbles_42_part0
│   ├── D_BlowingBubbles_42_part1
│   ├── D_BlowingBubbles_42_part2
│   └── ...
├── nnr_models
│   ├── nnr
│   │   ├── A1_Tango_22_part0.nnr
│   │   └── ...
│   ├── nnr_A1_Tango_22_part0.pt
│   └── ...
├── sadl_float_models
│   ├── nnr_A1_Tango_22_part0.sadl
│   └── ...
├── quantizers
│   ├── Q_nnr_A1_Tango_22_part0.log
│   └── ...
└── sadl_int_models
    ├── nnr_A1_Tango_22_part0.sadl
    └── ...
```

## 5. Inference

The content-adaptive LOP2 is run only on the RA config, and **each intra period is encoded separately**. Then the separate
bitstreams are merged and the resulting bitstream is decoded.

The NNR bitstream is signaled within a Neural Network Filter Update (NNFU) APS. One APS is signalled within the first
B-Frame of an intra-period.

The following example shows the NNFU encoder parameters for sequence D_BlowingBubbles, QP 22 and intra period 0.

```shell
NnfuEnabled                  : 1
NumNnfus                     : 1
NnfuPayloadFileName0         : nnr/D_BlowingBubbles_22_part0.nnr
NnfuModelFileName0           : overfitted_models/nnr_D_BlowingBubbles_22_part0.sadl
```

### 5.1. Encoder
Use the default `encoder_randomacess_nnvc.cfg` as well as NNFU APS parameters.

The first intra period of D_BlowingBubbles QP 22 can be encoded like:

```shell
./EncoderAppStatic -c encoder_randomacess_nnvc.cfg --IntraPeriod=64 --FramesToBeEncoded=65 --NnfuEnabled=1 --NumNnfus=1 --NnfuPayloadFileName0=nnr/D_BlowingBubbles_22_part0.nnr --NnfuModelFileName0=overfitted_models/nnr_D_BlowingBubbles_22_part0.sadl
```

The final bitstream is obtained by merging the best RA segment bitstreams. For that, the script
`segment_on_off.py` is used. This script takes the first pass (data generation with original lop2 model) 
and second pass encoding (overfitted model) results and creates 
scripts to (1) merge the final segment bitstreams and (2) call the decoder.
The script is tailored for the proponents environment, but it can be tuned to work with others.

Sample script:
* `<model_path>` and `<model_arch>` refer to the path to the SADL int16 model of the model architecture (lop2, lop3 or vlop):

```shell
python3  segment_on_off.py \
-vs D_BasketBallPass D_BQSquare D_BlowingBubbles D_RaceHorses_s \
--qps 22 27 32 37 42 \
--pass1 /pass1_results \
--pass2 /pass2_results \
--output_dir /segment_on_off \
--intra_models_dir /src/models/intra \
--model_path <model_path> \
--model_arch <model_arch>
--parcat_bin /src/bin/parcatStatic \
--decoder_bin /src/bin/DecoderAppStatic
```

### 5.1. Decoder

The reconstruction of the overfitted SADL model is done within the NNVC decoder, which calls `wu_decoding.py` 
script when an NNFU APS is decoded. The parameter `NnfuOutputFileStem` is required, and it is used as stem for
the NNR bitstream file names and the reconstructed overfitted SADL models.

The following setup is required to run the decoder correctly:

1. Create environment variable that points to this directory (where the `wu_decoding.py` script is located) 
and added it too to the python path:

```shell
export WU_CODE=$PWD
export PYTHONPATH=${PYTHONPATH}:${PWD}:${PWD}/..:${PWD}/../common
```

2. Activate python environment with

```shell
source ${HOME}/adaptive_filter/bin/activate
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${HOME}/adaptive_filter/lib

```

or

```shell
conda activate adaptive_filter
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${HOME}/anaconda3/envs/adaptive_filter/lib
```

3. Disable python warnings:

```shell
export TF_CPP_MIN_LOG_LEVEL=2
export PYTHONWARNINGS="ignore"
```

4. Build sadl sample and copy the `naive_quantization` binary to the `$WU_CODE` directory

Sample decoder script using overfitted LOP4:

```shell
./DecoderAppStatic -b D_BlowingBubbles_22.bin --NnlfArch=lop4 --NnfuOutputFileStem=D_BlowingBubbles_22
```
