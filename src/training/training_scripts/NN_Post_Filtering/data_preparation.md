# Data preparation

The NN post-filter consists of two stages: fine-tuning and over-fitting. Three datasets are used (1) BVI-DVC, (2) DIV2K
and (3) JVET RA CTC mandatory sequences.

In the fine-tuning stage the training data comes from datasets (1) and (2), whereas the validation data comes
from dataset (3).

In the over-fitting stage the training data is dataset (3).

## Get training data

1. Create three directories to store the original training data. One for the BVI-DVC dataset, one for the DIV2K dataset
   and another one for the JVET dataset:

```shell
cd $BASE
mkdir -p org_data/bvi_dvc_mp4
mkdir -p org_data/div2k_png
mkdir -p org_data/jvet_yuv
```

2. Download BVI-DVC dataset from [here](https://data.bris.ac.uk/data/dataset/3hj4t64fkbrgn2ghwp9en4vhtn).
   Make sure the mp4 videos are in `$BASE/org_data/bvi_dvc_mp4`

2. Download all train data tracks under **(NTIRE 2017) Low Res Images** (six in total) and the train data under
   **High Resolution Images**, from [here](https://data.vision.ee.ethz.ch/cvl/DIV2K/). 
   Add the zip files to `$BASE/org_data/div2k_png` directory and uncompressed them.

```shell
cd $BASE/org_data/div2k_png

unzip DIV2K_train_HR.zip
unzip DIV2K_train_LR_bicubic_X2.zip
unzip DIV2K_train_LR_bicubic_X3.zip
unzip DIV2K_train_LR_bicubic_X4.zip
unzip DIV2K_train_LR_unknown_X2.zip
unzip DIV2K_train_LR_unknown_X3.zip
unzip DIV2K_train_LR_unknown_X4.zip
```

3. Copy JVET RA CTC mandatory sequences into `$BASE/org_data/jvet_yuv`

## Prepare data for video encoding

1. Convert the BVI-DVC mp4 files to YUV. Use the script [prepare_to_code.py](scripts/prepare_to_code.py)
   to convert all videos in a directory and generate the configuration files for the video encoding.

```shell
mkdir $BASE/org_data/bvi_dvc_yuv
cd $BASE/scripts

python prepare_to_code.py --input_dir $BASE/org_data/bvi_dvc_mp4 --output_dir $BASE/org_data/bvi_dvc_yuv --dataset BVI-DVC
```

2. Convert the PNG files to YUV. Use the script [prepare_to_code.py](scripts/prepare_to_code.py) to convert
   all images in a directory and generate the configuration files for the video encoding.

```shell
mkdir $BASE/org_data/div2k_yuv
cd $BASE/scripts

python prepare_to_code.py --input_dir $BASE/org_data/div2k_png --output_dir $BASE/org_data/div2k_yuv --dataset DIV2K
```

## Encode/decode original training data

Use [VTM 11.0 NNVC 1.0](https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM/-/tree/VTM-11.0_nnvc-1.0) and the
RA CTC for NNVC: all in-loop filters and sequence QPs {22, 27, 32, 37, 42}.

1. Create three directories to store the coded datasets

```shell
mkdir -p $BASE/vtm_data/bvi_dvc
mkdir -p $BASE/vtm_data/div2k
mkdir -p $BASE/vtm_data/jvet
```

2. Run the video encoder and decoder for each video sequence, or re-organise the files afterwards, such that within
   each dataset directory there is a directory for each video sequence and inside one subdirectory for each QP.
   The directory tree of a dataset should look like this:

```shell
sequence_name
├── 22
│   ├── log_enc.txt
│   ├── log_dec.txt
│   └── reco.yuv
├── 27
│   └── ...
├── 32
│   └── ...
├── 37
│   └── ...
└── 42
    ├── log_enc.txt
    ├── log_dec.txt
    └── reco.yuv
```

## Generate datasets

Each YUV frame is converted to three 16-bit PNG images (one per channel). These images are then used to train the NN
post-filter.

Use the script [prepare_to_train.py](scripts/prepare_to_train.py) and run it one for each dataset:
BVI-DVC, DIV2K and JVET.

**NOTE**. JVET includes 8-bit sequences, which before being converted to 16-bit PNGs need to be converted to yuv420p10le
using ffmpeg (use the same input file name for the output file name), e.g.:

```shell
cd $BASE/org_data/jvet_yuv

ffmpeg -s <width>x<height> -pix_fmt yuv420p -f rawvideo -r <fps> -i <input.yuv> -c:v rawvideo -pix_fmt yuv420p10le <output.yuv>
```

```shell
mkdir $BASE/post_filter_dataset

cd $BASE/scripts

python prepare_to_train.py --orig_dir $BASE/org_data/bvi_dvc_yuv --deco_dir $BASE/vtm_data/bvi_dvc --output_dir $BASE/post_filter_dataset --dataset BVI-DVC
python prepare_to_train.py --orig_dir $BASE/org_data/div2k_yuv --deco_dir $BASE/vtm_data/div2k --output_dir $BASE/post_filter_dataset --dataset DIV2K
python prepare_to_train.py --orig_dir $BASE/org_data/jvet_yuv --deco_dir $BASE/vtm_data/jvet --output_dir $BASE/post_filter_dataset --dataset JVET
```

Afterwards the output directory tree should look like

```shell
post_filter_dataset
├── train_data
│   ├── deco
│   │   ├── 0001
│   │   │   ├── 22
│   │   │   │   ├── images
│   │   │   │   └── frames_info.json
│   │   │   └── ...
│   │   └── ...
│   └── orig
│       └── 0001
│       │   └── images
│       └── ...
└── valid_data
    ├── deco
    │   ├── A1_CampfireParty
    │   │   ├── 22
    │   │   │   ├── images
    │   │   │   └── frames_info.json
    │   │   └── ...
    │   └── ...
    └── orig
        └── A1_CampfireParty
        │   └── images
        └── ...
```

`train_data` will contain the BVI-DVC and DIV2K data

`valid_data` will contain the JVET data.

Each `images` directory contains three PNGs for each frame in the decoded YUV.

Additionally, `frames_info.json` maps the POC to temporal layer, frame (one slice) QP and frame type.

Now, the intermediate original and coded data can be deleted:

```shell
rm -rf $BASE/org_data
rm -rf $BASE/vtm_data
```

[Go back](Readme.md)
