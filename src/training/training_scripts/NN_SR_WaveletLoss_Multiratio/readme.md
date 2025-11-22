# Super Resolution Model Training

## Overview

### Notes
The following training stages should be performed using specified NNVC version in order to reproduce current models. Note that some options or performance results might differ when using the latest NNVC version.

### Preparation of the directory
At minima, paths should first be set. The file ``training/training_scripts/NN_SR_EE1-4.2/paths.json`` should be copy and edited to match your environment.
All keys with the name ``path`` should be edited to fit your particular environement.
Additionally, you should also edit the ``sadl_path`` to point to the sadl repository.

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
The main configuration file is ``common_config.json``.
The specific parameters are in ``lop_config.json``.
The variables specific to your environment is ``paths.json``.
The model is in ``model/model.json``. 
A unique configuration is create by merging all the different files using the following command:
```sh
cp src/training_scripts/NN_SR_EE1-4.2/paths.json .
# edit paths.json
python3 src/training/tools/create_config.py src/training/training_scripts/NN_SR_EE1-4.2/common_config.json src/training/training_scripts/NN_SR_EE1-4.2/lop_config.json src/training/training_scripts/NN_SR_EE1-4.2/model/model.json src/training/training_scripts/NN_SR_EE1-4.2/paths.json > my_config.json
```

Then this file will be used in command line below, you should be able to run the process just by copy/pasting all lines of shell below.

Other keys should not be edited except for testing reasons.


#### Dataset preparation
div2k conversion
Convert div2k  (4:4:4 RGB -> YUV420 10 bits):

```sh
   python3 src/training/tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/div2k_train --augmentation --output_location stage1/yuv
   python3 src/training/tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/div2k_valid  --output_location stage1/yuv_valid
```

bvi/tvd conversion
Convert BVI-DVC 64 frames sequence into 65 frames sequence, and create the TVD dataset file (YUV are still taken from source).

```sh
   python3 src/training/tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/bvi  --output_location stage2/yuv_bvi --extend 65
   python3 src/training/tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/bvi_valid --output_location stage2/yuv_bvi_valid --extend 65
   python3 src/training/tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/tvd   --output_location stage2/yuv_tvd
   python3 src/training/tools/convert_dataset.py --json_config my_config.json --input_dataset dataset/tvd_valid   --output_location stage2/yuv_tvd_valid
```
dataset files are placed in the target directory (as set in the config.json ["stage2"]["yuv"]["path"]), a json file named ["stage2"]["yuv"]["dataset_filename"] is updated with the new data.

** Note **  The size requirement is: about 130 GB for the extended BVI dataset.

Remove some YUV files from the JSON files of div2k and bvi.
```sh
  python3 src/training/training_scripts/NN_SR_EE1-4.2/dataset_to_nnsr.py --json_config my_config.json --input_dataset stage1/yuv
  python3 src/training/training_scripts/NN_SR_EE1-4.2/dataset_to_nnsr.py --json_config my_config.json --input_dataset stage2/yuv_bvi
  python3 src/training/training_scripts/NN_SR_EE1-4.2/dataset_to_nnsr.py --json_config my_config.json --input_dataset stage2/yuv_bvi_valid
```

#### Dataset generation
** Note **  Duplicate stage Ⅰ and Ⅱ, generate dataset for scaling ratios of 2x and 1.5x. 
** Note **  Please remember to modify the values of scaling ratio and the names of the json files in your ``my_config.json``, when switching to different scaling rations.

## I- Stage I
#### 1. Prepare scripts for encoding/decoding of the dataset
The macro for data dump should be:

// which data are used for inference/dump
#define JVET_AG0129_UNIFIED_SR                            0
#define SR_DATA_DUMP                                      1 // only used for dumping training data for super resolution
#if SR_DATA_DUMP
#define NNVC_USE_REC_RPR                                  1 // reconstruction after RPR
#define NNVC_USE_SCALING_RATIO                            1 // Scaling ratio of RPR (2x (1), 1.5x (2))
#define NNVC_USE_REC_AFTER_ALF                            0 // reconstruction after ALF
#define NNVC_USE_REC_AFTER_UPSAMPLING                     0 // reconstruction after upsampling
#endif
    
Extract cfg files and encoding/decoding script:
```sh
 python3 src/training/tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage1/yuv --output_location stage1/encdec
 python3 src/training/tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage1/yuv_valid --output_location stage1/encdec_valid
```
It will generate the cfg files for the dataset and a shell script to encode and decode all sequences in the dataset in the directory ["stage1"]["encdec"]["path"].

#### 2. Encode/decode the sequences:

Loop on all sequences to encode:
```sh
cd stage1/encdec;
N1=24000;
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

** Note ** The size requirement is: about GB for the dumped data.

#### 3. Create a consolidated dataset

```sh
python3 src/training/tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage1/encdec  --output_json stage1/encdec
python3 src/training/tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage1/encdec_valid  --output_json stage1/encdec_valid
```
It will generate a unique dataset in ["stage1"]["encdec"]["path"] from all individual datasets in ["stage1"]["encdec"]["path"]/["dump_dir"] and encoder logs in ["stage1"]["encdec"]["enc_dir"].


#### 4a. Create an offline dataset with all batches

```sh
python3 src/training/tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage1/encdec   \
  --components org_Y,org_U,org_V,rec_Y,rec_U,rec_V,qp_base,qp_slice,scaling_ratio \
  --output_location stage1/dataset
python3 src/training/tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage1/encdec_valid   \
  --components org_Y,org_U,org_V,rec_Y,rec_U,rec_V,qp_base,qp_slice,scaling_ratio \
  --output_location stage1/dataset_valid
```
It will generate a unique dataset of patches ready for training in ["stage1"]["dataset"]["path"] from the dataset in ["stage1"]["encdec"]["path"].

**Note:** the directories in encdec can now be deleted if there is no need to regenerate an offline dataset.

The dataset can be visualize using
```sh
python3 src/training/tools/example/display_patches_dataset.py stage1/dataset/dataset.json
```

** Note ** The size requirement is: about 1.3TB for the training set and about 55GB for the validation set.


#### 4b. Create a dataset for on-the-fly batch extraction
TODO


## II- Stage Ⅱ
#### 1. Prepare scripts for encoding/decoding of the dataset
The macro for data dump should be:
#define JVET_AG0129_UNIFIED_SR                            0
#define SR_DATA_DUMP                                      1 // only used for dumping training data for super resolution
#if SR_DATA_DUMP
#define NNVC_USE_REC_RPR                                  1 // reconstruction after RPR
#define NNVC_USE_SCALING_RATIO                            1 // Scaling ratio of RPR (2x (1), 1.5x (2))
#define NNVC_USE_REC_AFTER_ALF                            0 // reconstruction after ALF
#define NNVC_USE_REC_AFTER_UPSAMPLING                     0 // reconstruction after upsampling
#endif


Extract cfg files and encoding/decoding script:
```sh
python3 src/training/tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_tvd --output_location stage2/encdec_tvd
python3 src/training/tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_tvd_valid --output_location stage2/encdec_tvd_valid
python3 src/training/tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_bvi --output_location stage2/encdec_bvi
python3 src/training/tools/dataset_to_encoding_script.py --json_config my_config.json --input_dataset stage2/yuv_bvi_valid --output_location stage2/encdec_bvi_valid
```
It will generate the cfg files for the dataset and a shell script to encode and decode all sequences in the dataset in the directory ["stage2"]["encdec"]["path"].

#### 2. Encode/decode the sequences:

Loop on all sequences to encode, for example:
```sh
cd stage2/encdec;
for((i=0;i<90;i++)); do
  ./encode_decode_dataset_tvd.sh $i;
done
for((i=0;i<10;i++)); do
  ./encode_decode_dataset_tvd_valid.sh $i;
done
for((i=0;i<1065;i++)); do
  ./encode_decode_dataset_bvi.sh $i;
done
for((i=0;i<35;i++)); do
  ./encode_decode_dataset_bvi_valid.sh $i;
done
```
or you can use the script to encode on your cluster. N is the number of sequences (run ./encode_decode_dataset.sh to get the value N).

** Note ** The size requirement is: about TB for the dumped data.

#### 3. Create consolidated datasets

```sh
LIST="bvi bvi_valid tvd tvd_valid";
for DS in $LIST; do
 python3 src/training/tools/concatenate_dataset.py --json_config my_config.json --input_dir_json stage2/encdec_${DS}  --input_dir_dataset_json stage2/yuv_${DS}  --output_json stage2/encdec_${DS}
done
```
It will generate a unique dataset for each dataset in ["stage2"]["encdec"]["path"] from all individual datasets in ["stage2"]["encdec_xxx"]["path"]/["dump_dir"] and encoder logs in ["stage2"]["encdec_xxx"]["enc_dir"].

** Note ** The size requirement is: about 774GB for the training set and about 48GB for the validation set.

#### 4a. Create offline datasets with all batches

```sh
LIST="bvi tvd";
for DS in $LIST; do
  python3 src/training/tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage2/encdec_${DS}   \
  --components org_Y,org_U,org_V,rec_Y,rec_U,rec_V,qp_base,qp_slice,scaling_ratio \
  --output_location stage2/dataset/dataset_files/${DS}

  python3 src/training/tools/create_unified_dataset.py --json_config my_config.json \
  --nb_patches -1 --patch_size 128 --border_size 8 --input_dataset stage2/encdec_${DS}_valid   \
  --components org_Y,org_U,org_V,rec_Y,rec_U,rec_V,qp_base,qp_slice,scaling_ratio \
  --output_location stage2/dataset_valid/dataset_files/${DS}
done
```

The div2k dataset is also reused. The json files are copied into the stage2/dataset directory:
```
cp stage1/dataset/*.json  stage2/dataset/;
```

**Note:** the directories in encdec can now be deleted if there is no need to regenerate an offline dataset.

#### 4b. create a dataset for on-the-fly batch extraction
TODO



## III- Training stage 
If you need to adapt the settings of your device for training, please edit the file ``training_default.json`` (default parameters) or ``stage3.json`` (parameters specific to stage2). You can also change the loggers verbosity in these files.
When ready, simply run:

```sh
python3 src/training/training_scripts/NN_SR_WaveletLoss_Multiratio/training/main.py  --json_config my_config.json --stage 3
```

#### 2. Convert model
The last ONNX model is converted into float SADL format.
```sh
python3 src/training/training_scripts/NN_Filtering/common/convert/to_sadl.py  --json_config my_config.json \
   --input_model stage3/training --output_model stage3/conversion/full_path_filename
```

#### 3. Integerized model
First the ``naive_quantization`` software should be build. Please refer to SADL documentation to build the software.
```sh
./src/sadl/sample/debug_model /path/to/model_float.sadl > /path/to/sadl_float_debug_dump.txt
python3 src/training/training_scripts/NN_SR_WaveletLoss_Multiratio/quantize/quantize.py --json_config my_config.json --input_model /path/to/model_float.sadl --output_model /path/to/model_int16.sadl
```




