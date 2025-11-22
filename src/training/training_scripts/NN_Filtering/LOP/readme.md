# Low Operating Point model training
## Overview

### Notes
The following training stages should be performed using specified NNVC version in order to reproduce current models. Note that some options or performance results might differ when using the latest NNVC version.

### Preparation of the directory
At minima, paths should first be set. The file ``training/training_scripts/NN_Filtering/LOP/paths.json`` should be copy and edited to match your environment.
All keys with the name ``path`` should be edited to fit your particular environement.
Additionally, you should also edit the variable ``vtm_xx`` to point to the VTM binaries and configuration files, the ``sadl_path`` to point to the sadl repository.

Assuming that all data are on the same storage, then the following directory structure can be used:
```
 - src [ contains the NNVC repository]
 - DIV2K [ contains the original div2k dataset]
 - bviorg [ contains the original BVI dataset ]
 - tvdorg [ contains the original TVD dataset ]
 
 - stage1 [ will be created by the scripts]
 - stage2 [ will be created by the scripts]
 - stage3 [ will be created by the scripts] 
```

To create ``src`` the following commands can be used:
```sh
git clone https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM.git src;
cd src;
git checkout VTM-11.0_nnvc
git submodule init
git submodule update
mkdir build
cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
make -j
cd ../..
```

To create the DIV2K directory:
```sh
mkdir DIV2K;
cd DIV2K;
wget http://data.vision.ee.ethz.ch/cvl/DIV2K/DIV2K_train_HR.zip
unzip DIV2K_train_HR.zip
wget http://data.vision.ee.ethz.ch/cvl/DIV2K/DIV2K_valid_HR.zip
unzip DIV2K_valid_HR.zip
cd ..
```

To create the bviorg directory:
```sh
mkdir bviorg;
cd bviorg;
wget https://data.bris.ac.uk/datasets/tar/3h0hduxrq4awq2ffvhabjzbzi1.zip
unzip 3h0hduxrq4awq2ffvhabjzbzi1.zip
cd ..
```

To create the tvdorg directory:
```sh
mkdir tvdorg;
# download TVD dataset from https://multimedia.tencent.com/resources/tvd
```


With this file structure, the ``paths.json`` is simply edited by just replacing ``/path/to`` by the absolute path of the root directory of the experiment.
If your datasets are on different storages, just edit the relevant lines in ``paths.json``.

### Creation of the consolidated configuration file
The main configuration file is ``common/common_config.json``.
The LOP specific parameters are in ``LOP/lop_config.json``.
The variables specific to your environment is ``LOP/paths.json``.
The model is in ``LOP/model/model.json``. 
A unique configuration is create by merging all the different files using the following command:
```sh
cp src/training_scripts/NN_Filtering/LOP/paths.json .
# edit paths.json
python3 src/training/tools/create_config.py src/training/training_scripts/NN_Filtering/common/common_config.json src/training/training_scripts/NN_Filtering/LOP/lop_config.json src/training/training_scripts/NN_Filtering/LOP/model/model.json paths.json > my_config.json
```

Then this file will be used in command line below, you should be able to run the process just by copy/pasting all lines of shell below.

Other keys should not be edited except for testing reasons.

### Advanced customization
The folllowing keys can be edited to adapt to your needs without affecting the results:
```
/verbose
/stageX/training/dataloader/num_workers
/stageX/training/loggers/*
```


## I- Model Stage I
Total size required for stage1 (without deleting intermediate data) is about 3312GB.

### A- Data extraction for intra from vanilla VTM
#### 1. Dataset preparation - div2k conversion

Convert div2k  (4:4:4 RGB -> YUV420 10 bits):

```sh
python3 tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/div2k_train --augmentation --output_location stage1/yuv
python3 tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/div2k_valid  --output_location stage1/yuv_valid
```
dataset files are placed in the target directory (as set in the config.json ["stage1"]["yuv"]["path"]), a json file named ["stage1"]["yuv"]["dataset_filename"] is updated with the new data.

**Note:** After conversion, the dataset size is about 21GB.

#### 2. Prepare scripts for encoding/decoding of the dataset
Please note that a VTM without NN tools is used. NNVC-4.0 to NNVC-6.0 tags can be used to generate the binaries and cfg file. The configuration file is the vanilla VTM one (see config.json).
The macro for data dump should be:
```
// which data are used for inference/dump
#define NNVC_USE_REC_BEFORE_DBF         1 // reconstruction before DBF
#define NNVC_USE_PRED                   1 // prediction
#define NNVC_USE_BS                     1 // BS of DBF
#define NNVC_USE_QP                     1 // QP slice
#define JVET_AC0089_NNVC_USE_BPM_INFO   1 // JVET-AC0089: dump Block Prediction Mode
```
Other macros can be set to 0.
    
Extract cfg files and encoding/decoding script:
```sh
 python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage1/yuv --output_location stage1/encdec
 python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage1/yuv_valid --output_location stage1/encdec_valid
```
It will generate the cfg files for the dataset and a shell script to encode and decode all sequences in the dataset in the directory ["stage1"]["encdec"]["path"].

#### 3. Encode/decode the sequences

Loop on all sequences to encode:
```sh
cd stage1/encdec;
N1=32000;
for((i=0;i<N1;i++)); do
  ./encode_decode_dataset.sh $i;
done
N2=1000;
for((i=0;i<N2;i++)); do
  ./encode_decode_dataset_valid.sh $i;
done
```
or you can use the script to encode on your cluster. N is the number of sequences (run ./encode_decode_dataset.sh to get the value N).
The script will perform the following step for each sequence:

1. encodes the yuv and produces an encoding log
2. decodes the bitstream, produces a decoding log and dump the data in ["stage1"]["encdec"]["path"]/["dump_dir"]

**Note:** The size requirement is: about 815GB for the training set and about 32GB for the validation set.

#### 4. Create a consolidated dataset

```sh
python3 tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage1/encdec  --output_json stage1/encdec
python3 tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage1/encdec_valid  --output_json stage1/encdec_valid
```
It will generate a unique dataset in ["stage1"]["encdec"]["path"] from all individual datasets in ["stage1"]["encdec"]["path"]/["dump_dir"] and encoder logs in ["stage1"]["encdec"]["enc_dir"].


#### 5a. Create an offline dataset with all batches

```sh
python3 tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage1/encdec   \
  --components org_Y,org_U,org_V,pred_Y,pred_U,pred_V,rec_before_dbf_Y,rec_before_dbf_U,rec_before_dbf_V,bs_Y,bs_U,bs_V,qp_base,qp_slice,ipb_Y \
  --output_location stage1/dataset
python3 tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage1/encdec_valid   \
  --components org_Y,org_U,org_V,pred_Y,pred_U,pred_V,rec_before_dbf_Y,rec_before_dbf_U,rec_before_dbf_V,bs_Y,bs_U,bs_V,qp_base,qp_slice,ipb_Y \
  --output_location stage1/dataset_valid
```
It will generate a unique dataset of patches ready for training in ["stage1"]["dataset"]["path"] from the dataset in ["stage1"]["encdec"]["path"].

**Note:** the directories in encdec can now be deleted if there is no need to regenerate an offline dataset.

The dataset can be visualize using
```sh
python3 tools/example/display_patches_dataset.py stage1/dataset/dataset.json
```

Finally, the checksums of the resulting datasets should be
- DIV2K training: "1862a271133e3fabdf78e19d0d2c608f"
- DIV2K validation: "4628ca9fdb9c5846fbe65f1b50594bd6".

**Note:** The size requirement is: about 2300GB for the training set and about 91GB for the validation set.


#### 5b. Create a dataset for on-the-fly batch extraction
TODO

### B- Training stage
#### 1. Train LOP model on intra frames
If you need to adapt the settings of your device for training, please edit the file ``my_config.json`` (default parameters). You can also change the loggers verbosity in these files.
When ready, simply run:

```sh
python3 training_scripts/NN_Filtering/common/training/main.py --json_config my_config.json --stage 1
```
**Note:** The training is expected to be about 7h per epoch on a A100.

#### 2. Convert model to SADL
The last ONNX model is converted into float SADL format.
```sh
python3 training_scripts/NN_Filtering/common/convert/to_sadl.py \
      --json_config my_config.json \
      --input_model stage1/training --output_model stage1/conversion/full_path_filename
```

The converter will use:
  * the json config file used for training 
  * the file model_onnx_filename of the training as input (usually last.onnx)
  * output the file model_filename of the conversion section

**Note:** the directory in dataset can now be deleted if there is no need to retrain.


#### 3. Test model
To test the float model, the type should be set as float in ``TypeDef.h``:
```
#if NN_LF_UNIFIED
using TypeSadlLFUnified=float;
#endif
```
and the correct data macros should be set:
```
// which data are used for inference/dump
#define NNVC_USE_REC_BEFORE_DBF         1 // reconstruction before DBF
#define NNVC_USE_PRED                   1 // prediction
#define NNVC_USE_BS                     1 // BS of DBF
#define NNVC_USE_QP                     1 // QP slice
#define JVET_AC0089_NNVC_USE_BPM_INFO   1 // JVET-AC0089: dump Block Prediction Mode
```

##### 3.1 Test on intra only
The model is tested with NNVC-6.0 using the following parameters:
```
--NnlfOption=4 --NnlfModelName=stage1/train/model_float.sadl --NnlfDebugOption=1
```
The configuration file is ``encoder_xxx_vtm.cfg`` and the anchor VTM-11.0\_NNVC.

##### 3.2 Test with forced usage
The model is tested with NNVC-6.0 using the following parameters:
```
--NnlfOption=4 --NnlfModelName=stage1/train/model_float.sadl --NnlfDebugOption=2
```
The configuration file is ``encoder_xxx_vtm.cfg`` and the anchor VTM-11.0\_NNVC.
The flag ``NnlfDebugOption`` is also needed at decoder since it forces the usage of the model on inter slice using the intra "part" of the model.










## II- Model Stage 2
Total size required for stage2 (without deleting intermediate data) is about 5TB.

### A- Data extraction

#### 1. Dataset preparation - BVI-DVC/TVD conversion
An official model at the end of stage I is available in the directory ``models`` in order to train directly from stage II (in order to skip stage I).
To do so, the model ``LOP_float.I.sadl`` is used to generate the dataset for stage II. Please replace the model path by the one of ``LOP_float.I.sadl``
in your ``my_config.json`` in order to use the official model.

Convert BVI-DVC 64 frames sequence into 65 frames sequence, and create the TVD dataset file (YUV are still taken from source).

```sh
   python3 tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/bvi  --output_location stage2/yuv_bvi --extend 65
   python3 tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/bvi_valid --output_location stage2/yuv_bvi_valid --extend 65
   python3 tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/tvd   --output_location stage2/yuv_tvd
   python3 tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/tvd_valid   --output_location stage2/yuv_tvd_valid
```
dataset files are placed in the target directory (as set in the config.json ["stage2"]["yuv"]["path"]), a json file named ["stage2"]["yuv"]["dataset_filename"] is updated with the new data.

**Note:**  The size requirement is: about 130 GB for the extended BVI dataset.

#### 2. Prepare scripts for encoding/decoding of the dataset
Please note that a VTM with the model of stage 1 is used. NNVC-5.1 is used to generate the binaries and cfg file. The configuration file is the vanilla VTM one (see config.json), the input model is added automatically.
The macro for data dump should be:
```
// which data are used for inference/dump
#define NNVC_USE_REC_BEFORE_DBF         1 // reconstruction before DBF
#define NNVC_USE_PRED                   1 // prediction
#define NNVC_USE_BS                     1 // BS of DBF
#define NNVC_USE_QP                     1 // QP slice
#define JVET_AC0089_NNVC_USE_BPM_INFO   1 // JVET-AC0089: dump Block Prediction Mode
```
Other macros can be set to 0.

Extract cfg files and encoding/decoding script:
```sh
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_tvd --output_location stage2/encdec_tvd
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_tvd_valid --output_location stage2/encdec_tvd_valid
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_bvi --output_location stage2/encdec_bvi
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_bvi_valid --output_location stage2/encdec_bvi_valid
```
It will generate the cfg files for the dataset and a shell script to encode and decode all sequences in the dataset in the directory ["stage2"]["encdec"]["path"].

#### 3. Encode/decode the sequences

Loop on all sequences to encode, for example:
```sh
cd stage2/encdec;
for((i=0;i<90;i++)); do
  ./encode_decode_dataset_tvd.sh $i;
done
for((i=0;i<10;i++)); do
  ./encode_decode_dataset_tvd_valid.sh $i;
done
for((i=0;i<3025;i++)); do
  ./encode_decode_dataset_bvi.sh $i;
done
for((i=0;i<75;i++)); do
  ./encode_decode_dataset_bvi_valid.sh $i;
done
```
or you can use the script to encode on your cluster. N is the number of sequences (run ./encode_decode_dataset.sh to get the value N).

**Note:** The size requirement is: about 3.3TB for the dumped data.

#### 4. Create consolidated datasets

```sh
LIST="bvi bvi_valid tvd tvd_valid";
for DS in $LIST; do
 python3 tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage2/encdec_${DS}  --input_dir_dataset_json stage2/yuv_${DS}  --output_json stage2/encdec_${DS}
done
```
It will generate a unique dataset for each dataset in ["stage2"]["encdec"]["path"] from all individual datasets in ["stage2"]["encdec_xxx"]["path"]/["dump_dir"] and encoder logs in ["stage2"]["encdec_xxx"]["enc_dir"].

**Note:** The size requirement is: about 1.6TB for the datasets.

#### 5a. Create offline datasets with all batches

```sh
LIST="bvi tvd";
for DS in $LIST; do
  python3 tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage2/encdec_${DS}   \
  --components org_Y,org_U,org_V,pred_Y,pred_U,pred_V,rec_before_dbf_Y,rec_before_dbf_U,rec_before_dbf_V,bs_Y,bs_U,bs_V,qp_base,qp_slice,ipb_Y \
  --output_location stage2/dataset/dataset_files/${DS}

  python3 tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage2/encdec_${DS}_valid   \
  --components org_Y,org_U,org_V,pred_Y,pred_U,pred_V,rec_before_dbf_Y,rec_before_dbf_U,rec_before_dbf_V,bs_Y,bs_U,bs_V,qp_base,qp_slice,ipb_Y \
  --output_location stage2/dataset_valid/dataset_files/${DS}
done
```

The div2k dataset is also reused. The json files are copied into the stage2/dataset directory:
```
cp stage1/dataset/*.json  stage2/dataset/;
```

**Note:** the directories in encdec can now be deleted if there is no need to regenerate an offline dataset.

#### 5b. create a dataset for on-the-fly batch extraction
TODO

### B- Training stage
#### 1. Train LOP model
If you need to adapt the settings of your device for training, please edit the file ``my_config.json``. You can also change the loggers verbosity in these files.
When ready, simply run:

```sh
python3 training_scripts/NN_Filtering/common/training/main.py  --json_config my_config.json --stage 2
```

#### 2. Convert model
The last ONNX model is converted into float SADL format.
```sh
python3 training_scripts/NN_Filtering/common/convert/to_sadl.py  --json_config  my_config.json \
   --input_model stage2/training --output_model stage2/conversion/full_path_filename
```

**Note:** the directory in dataset can now be deleted if there is no need to retrain.

#### 3. Integerize model
The float model is integerized into int16 SADL format using a naive quantization (all quantizers to 2^11).
First the ``naive_quantization`` software should be build. Please refer to SADL documentation to build the software.
```sh
python3 training_scripts/NN_Filtering/LOP/quantize/quantize.py --json_config my_config.json --input_model stage2/conversion/full_path_filename --output_model stage2/quantize/full_path_filename 
```
Please note that the command should be run in the directory 

#### 4. Test model
To test the int16 model, the type should be set as int16 in ``TypeDef.h``:
```
#if NN_LF_UNIFIED
using TypeSadlLFUnified=int16_t;
#endif
```
and the correct data macros should be set:
```
// which data are used for inference/dump
#define NNVC_USE_REC_BEFORE_DBF         1 // reconstruction before DBF
#define NNVC_USE_PRED                   1 // prediction
#define NNVC_USE_BS                     1 // BS of DBF
#define NNVC_USE_QP                     1 // QP slice
#define JVET_AC0089_NNVC_USE_BPM_INFO   1 // JVET-AC0089: dump Block Prediction Mode
```

The model is tested with NNVC-5.1 using the following parameters:
```
--NnlfOption=4 --NnlfModelName=stage2/train/model_int16.sadl
```
The configuration file is ``encoder_xxx_nnvc.cfg``  and the anchor VTM-11.0\_NNVC v5.1.








## III- Model Stage 3

### A- Data extraction

#### 1. Dataset preparation
An official model at the end of stage II is available in the directory ``models`` in order to train directly from stage III.
To do so, the model ``LOP_int16.II.sadl`` is used to generate the dataset for stage III. Please replace the model path by the one of ``LOP_int16.II.sadl`` in your ``my_config.json`` in order to use the official model.
For an exact match of the dataset the following versions are needed.
- NNVC 6.0: 25f4ae9458c859a6e8e4e3ce31c1066188db362d
- SADL: 6cce76e37cda77504d9d7fd978e0c0840b2db5ef
- configuration file: ``encoder_randomaccess_vtm.cfg``
- encoder options ``--NnlfOption=4 --NnlfHop=1 --NnlfHopModelName=model_stage2_int16.sadl``
- model_stage2_int16.sadl: 0d9fee2139d2292c55f4741bbfd94f4d

Using the above setups, according to JVET-AF0043, the checksums of the resulting datasets should be
- BVI-DVC training: "65ac747164496c00a770f85979450bcb"
- BVI-DVC validation: "ccee848c9b64ecf0dfc0f8bede74a388"
- TVD training: "6bbbf5fd63e5339057c221138a34580d"
- TVD validation: "78c2c968923639a50bb370aee8bc299d".
 
#### 2. Prepare script for encoding/decoding of the dataset
This step is similar to II-A-2, only the used model is different. Please note that the int16 model is used to generate the dataset.
Please note that a VTM with the model of stage 1 is used. NNVC-6.0 can be used to generate the binaries and cfg file. The configuration file is the vanilla VTM one (see config.json), the input model is added automatically.
The macro for data dump should be:
```
// which data are used for inference/dump
#define NNVC_USE_REC_BEFORE_DBF         1 // reconstruction before DBF
#define NNVC_USE_PRED                   1 // prediction
#define NNVC_USE_BS                     1 // BS of DBF
#define NNVC_USE_QP                     1 // QP slice
#define JVET_AC0089_NNVC_USE_BPM_INFO   1 // JVET-AC0089: dump Block Prediction Mode
```
Other macros can be set to 0.

Extract cfg files and encoding/decoding script:
```sh
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_tvd --output_location stage3/encdec_tvd
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_tvd_valid --output_location stage3/encdec_tvd_valid
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_bvi --output_location stage3/encdec_bvi
python3 tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_bvi_valid --output_location stage3/encdec_bvi_valid
```
It will generate the cfg files for the dataset and a shell script to encode and decode all sequences in the dataset in the directory ["stage3"]["encdec"]["path"].

#### 3. Encode/decode the sequences
This step is similar to II-A-3.

Loop on all sequences to encode:
```sh
cd stage2/encdec;
for((i=0;i<N1;i++)); do
  ./encode_decode_dataset_tvd.sh $i;
done
for((i=0;i<N2;i++)); do
  ./encode_decode_dataset_tvd_valid.sh $i;
done
for((i=0;i<N3;i++)); do
  ./encode_decode_dataset_bvi.sh $i;
done
for((i=0;i<N4;i++)); do
  ./encode_decode_dataset_bvi_valid.sh $i;
done
```
or you can use the script to encode on your cluster. N is the number of sequences (run ./encode_decode_dataset.sh to get the value N).

#### 4. Create a consolidated dataset
This step is similar to II-A-4.
```sh
LIST="bvi bvi_valid tvd tvd_valid";
for DS in $LIST; do
 python3 tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage3/encdec_${DS}  --input_dir_dataset_json stage2/yuv_${DS} --output_json stage3/encdec_${DS}
done
```
It will generate a unique dataset for each dataset in ["stage3"]["encdec"]["path"] from all individual datasets in ["stage3"]["encdec_xxx"]["path"]/["dump_dir"] and encoder logs in ["stage3"]["encdec_xxx"]["enc_dir"].

#### 5a. Create an offline dataset with all batches
This step is similar to II-A-5a.
```sh
LIST="bvi tvd";
for DS in $LIST; do
  python3 tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage3/encdec_${DS}   \
  --components org_Y,org_U,org_V,pred_Y,pred_U,pred_V,rec_before_dbf_Y,rec_before_dbf_U,rec_before_dbf_V,bs_Y,bs_U,bs_V,qp_base,qp_slice,ipb_Y \
  --output_location stage3/dataset/dataset_files/${DS}

  python3 tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage3/encdec_${DS}_valid   \
  --components org_Y,org_U,org_V,pred_Y,pred_U,pred_V,rec_before_dbf_Y,rec_before_dbf_U,rec_before_dbf_V,bs_Y,bs_U,bs_V,qp_base,qp_slice,ipb_Y \
  --output_location stage3/dataset_valid/dataset_files/${DS}
done
```
**Note:** the directories in encdec can now be deleted if there is no need to regenerate an offline dataset.

#### 5b. Create a dataset for on-the-fly batch extraction
TODO


### B- Training stage
If you need to adapt the settings of your device for training, please edit the file ``training_default.json`` (default parameters) or ``stage3.json`` (parameters specific to stage2). You can also change the loggers verbosity in these files.
When ready, simply run:

```sh
python3 training_scripts/NN_Filtering/common/training/main.py  --json_config my_config.json --stage 3
```

#### 1. Convert model
The last ONNX model is converted into float SADL format.
```sh
python3 training_scripts/NN_Filtering/common/convert/to_sadl.py  --json_config my_config.json \
   --input_model stage3/training --output_model stage3/conversion/full_path_filename
```

#### 2. Integerized model
The float model is integerized into int16 SADL format using a naive quantization (all quantizers to 2^11).
First the ``naive_quantization`` software should be build. Please refer to SADL documentation to build the software.
```sh
python3 training_scripts/NN_Filtering/LOP/quantize/quantize.py --json_config my_config.json --input_model stage3/conversion/full_path_filename --output_model stage3/quantize/full_path_filename
```


**Note:** the directory in dataset can now be deleted if there is no need to retrain.

#### 3. Test model
To test the int16 model, the type should be set as int16 in ``TypeDef.h``:
```
#if NN_LF_UNIFIED
using TypeSadlLFUnified=int16_t;
#endif
```
and the correct data macros should be set:
```
// which data are used for inference/dump
#define NNVC_USE_REC_BEFORE_DBF         1 // reconstruction before DBF
#define NNVC_USE_PRED                   1 // prediction
#define NNVC_USE_BS                     1 // BS of DBF
#define NNVC_USE_QP                     1 // QP slice
#define JVET_AC0089_NNVC_USE_BPM_INFO   1 // JVET-AC0089: dump Block Prediction Mode
```

The model is tested with the last NNVC version using the following parameters:
```
--NnlfOption=1 --NnlfModelName=stage2/train/model_int16.sadl
```
The configuration file is ``encoder_xxx_nnvc.cfg`` and the anchor the last NNVC version.
**Note:** the NnlfOption has been changed to 1 from NNVC-7.0.

## IV-Advanced

### A-Dataset
#### 1- Format
dataset:
 either start/count/path
OR
 path/dataset_file

preprend path variable to dataset_file if  dataset_file is just a name

dataset:
if contains path_yuv: prepend filename, else assume same location json

### A-Parameters




