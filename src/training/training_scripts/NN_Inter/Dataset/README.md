# Deep Reference Frame（DRF）Dataset Generation
This project pertains to the dataset preparation for DRF. It encompasses both the Vimeo_triplet dataset and the scripts required for dataset partitioning.

## Preparations

### 1. Dataset Download

- Download the dataset from [Vimeo_triplet](http://data.csail.mit.edu/tofu/dataset/vimeo_triplet.zip).
- Extract the archive and copy the `sequences/` folder into the project's `png` directory.

### 2. FFmpeg Download

- Download FFmpeg from [FFmpeg](https://johnvansickle.com/ffmpeg/).
- Extract the archive and copy the `ffmpeg` executable into the project's `ffmpeg` directory.

### 3. NNVC-v14 Download

- Download NNVC-v14 from [NNVC-v14](https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM/-/tree/v14?ref_type=tags) and compile it according to the official instructions.
- For this project, employ the `encoder_intra_nnvc.cfg` configuration for compression. Copy the `bin`, `cfg`, and `models` folders into the `/GenerateDataset/encode` directory.

## Execution Steps

### Step 1: Convert Vimeo_triplet PNG Images to YUV Format to Generate Lossless Ground Truth

Navigate to `/GenerateDataset/png2yuv`.

1. Generate `.template` files, `.sh` scripts, and the YUV dataset directory:
   ```bash
   python png2yuv_temp.py
   ```

2. Create the YUV dataset:
   ```bash
   python run.py
   ```

3. Verify the generated YUV dataset:
   ```bash
   python check.py
   ```

### Step 2: Compress the YUV Files to Create Lossy Input Data

Navigate to `/GenerateDataset/encode`.

1. Generate `.template` files and `.sh` scripts:
   ```bash
   python encodeTemp.py
   ```

2. Partition the dataset:
   ```bash
   python genLists.py
   ```

3. Compress the YUV files:
   ```bash
   python run.py
   ```

4. Verify the compressed YUV dataset:
   ```bash
   python check.py
   ```

## Directory Structure

```
ffmpeg/                     # Contains FFmpeg executable for PNG-to-YUV conversion
  └── ffmpeg

GenerateDataset/             # Scripts for dataset generation
  ├── encode/
  │    ├── check.py          # Verify dataset integrity
  │    ├── encodeTemp.py     # Generate .template and .sh files
  │    ├── genLists.py       # Partition training and test sets
  │    └── run.py            # Submit compression tasks
  └── png2yuv/
       ├── check.py          # Verify dataset integrity
       ├── png2yuv_temp.py   # Generate .template and .sh files
       └── run.py            # Submit PNG-to-YUV conversion tasks

png/                         # Original dataset
  └── sequences/             # PNG format image data

Vimeo_TrainSet_VTM/           # Generated YUV dataset
  ├── sequences/             # YUV format image data
  ├── dataset.txt            # Project documentation
  ├── testlist.txt           # Test set partition
  └── trainlist.txt          # Training set partition
```
