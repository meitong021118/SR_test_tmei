# Training of the neural network-based intra prediction mode

The documentation "training_workflow.pdf" summarizes the training workflow. The contributions
JVET-AB0149, JVET-AD0212, and JVET-AH0165 summarize the integration of the neural network-based
intra prediction mode into the NNVC software.

## Requirements

1. 900 GB of available storage space for storing a portion of the AHG11 training CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de.
2. 444 GB of available storage space for storing a portion of the AHG11 training CTC coming from UGC.
3. 2 TB of available storage space for storing the training sets at the training cycle of given index.
4. No specific requirements regarding the GPUs. Small GPUs with 8GB of GRAM are enough.

It is assumed that the current directory is the root directory of the NNVC repository.

## I. Setups

If the initialization of the SADL submodule is not already done,

```sh
git submodule init
git submodule update
```

The first setup consists in building four different versions of NNVC. The first version,
stored in the directory at "training/training_scripts/NN_Intra_Prediction/bin/regular", corresponds
to NNVC without the neural network-based intra prediction mode. It is used to generate
the training sets at the training cycle of index 0. The second version, stored in the directory
at "training/training_scripts/NN_Intra_Prediction/bin/search", corresponds to NNVC with
the neural network-based intra prediction mode in floats. It is used to generate the training
sets at the training cycles of indices 1, 2, and 3. The third version, stored in the directory
at "training/training_scripts/NN_Intra_Prediction/bin/tm_inf", corresponds to NNVC with
the neural network-based intra prediction mode in floats. It is used for the final rate-distortion
tests following the completion of the training cycle of index 3. The fourth version, stored in
the directory at "training/training_scripts/NN_Intra_Prediction/bin/search_partial", corresponds
to NNVC with the neural network-based intra prediction mode in 16-bit signed integer. It
is used to generate the training sets at the training cycle of index 2 in case a partial re-training
of the neural network-based intra prediction is targeted, c.f. "TRAININGFROMCYCLE2.md".

```sh
cd training/training_scripts/NN_Intra_Prediction
```

### I.1. Building the first version of NNVC

In "../../../source/Lib/CommonLib/TypeDef.h", please set the seven macros as follows.

```sh
#define JVET_AB0149_INTRA_PRED                  1
#if JVET_AB0149_INTRA_PRED
#define JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS 1
#define JVET_AB0149_SEARCH_PNN                  0
#define JVET_AB0149_TM_INF_PNN                  0
#define JVET_AB0149_FIXED_POINT                 0
#define SPARSE_SUPPORT                          0

// ...

#endif
```

Then,

```sh
chmod 755 run_setups_vtm_regular.sh
./run_setups_vtm_regular.sh
```

### I.2. Building the second version of NNVC

In "../../../source/Lib/CommonLib/TypeDef.h", please set the seven macros as follows.

```sh
#define JVET_AB0149_INTRA_PRED                  1
#if JVET_AB0149_INTRA_PRED
#define JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS 1
#define JVET_AB0149_SEARCH_PNN                  1
#define JVET_AB0149_TM_INF_PNN                  0
#define JVET_AB0149_FIXED_POINT                 0
#define SPARSE_SUPPORT                          1

// ...

#endif
```

Then,

```sh
chmod 755 run_setups_vtm_search.sh
./run_setups_vtm_search.sh
```

### I.3. Building the third version of NNVC

In "../../../source/Lib/CommonLib/TypeDef.h", please set the seven macros as follows.

```sh
#define JVET_AB0149_INTRA_PRED                  1
#if JVET_AB0149_INTRA_PRED
#define JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS 1
#define JVET_AB0149_SEARCH_PNN                  0
#define JVET_AB0149_TM_INF_PNN                  1
#define JVET_AB0149_FIXED_POINT                 0
#define SPARSE_SUPPORT                          1

// ...

#endif
```

Then,

```sh
chmod 755 run_setups_vtm_tm_inf.sh
./run_setups_vtm_tm_inf.sh
```

### I.4. Building the fourth version of NNVC

In "../../../source/Lib/CommonLib/TypeDef.h", please set the seven macros as follows.

```sh
#define JVET_AB0149_INTRA_PRED                  1
#if JVET_AB0149_INTRA_PRED
#define JVET_AB0149_ACTIVATE_WRITER_BLOCK_STATS 1
#define JVET_AB0149_SEARCH_PNN                  1
#define JVET_AB0149_TM_INF_PNN                  0
#define JVET_AB0149_FIXED_POINT                 1
#define SPARSE_SUPPORT                          1

// ...

#endif
```

Then,

```sh
chmod 755 run_setups_vtm_search_partial.sh
./run_setups_vtm_search_partial.sh
```

### I.5. Virtual environment for the neural network training via Tensorflow

#### I.5.1. Generation of the virtual environment

If you want a virtual environment including Tensorflow and all the other needed packages, please,
in "run_setups_venv.sh", edit the variable `EXE_PYTHON` if needed. Then,

```sh
chmod 755 run_setups_venv.sh
./run_setups_venv.sh
```

#### I.5.2. GPU capability

This virtual environment contains "tensorflow-gpu", which is Tensorflow package handling GPU capabilities.
Throughout the training of the neural network-based intra prediction mode, **only** the steps involving
the actual trainings of the neural networks need GPU capabilities, i.e. Sections III.2, IV.2, V.2.1,
V.2.2, and VI.2.

At a given step using this virtual environment, do not worry about the behavior of "tensorflow-gpu"
as, if "tensorflow-gpu" does not detect any available GPU, it automatically switches to the "CPU only"
mode. For instance, Section III.1 uses this virtual environment and a "CPU only" computation grid. In
this case, "tensorflow-gpu" will automatically switch to the "CPU only" mode.

## II. Getting raw data and dispatching the paths to raw data

### II.1. Getting raw data

The raw data involved in the training of the neural network-based intra prediction mode are listed below.

1. DIV2K training dataset : 800 RGB images.
2. DIV2K validation dataset : 100 RGB images.
3. BVI-DVC : 800 YUV video sequences.
4. TVD : 86 YUV video sequences.
5. A portion of the AHG11 training CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de : 100 YUV video sequences.
6. A portion of the AHG11 training CTC coming from UGC : 130 YUV video sequences.

In the following subsections, these six datasets are detailed.

---
**KEY NOTE**

In your storage space, for each of the above-mentioned six datasets, its raw data
must be stored in a dedicated directory. For instance, the 800 RGB images of the
DIV2K training dataset must be stored in a dedicated directory. The 100 RGB images
of the DIV2K validation dataset must be stored in another dedicated directory. The
800 YUV video sequences of BVI-DVC must be stored in yet another dedicated directory.
And so on.

In each of the above-mentioned six dedicated directories, please avoid putting files
that are not raw data files. For instance, in the directory dedicated to BVI-DVC, please
avoid putting copyright files ".txt" or MD5 files ".md5"; the only files in this directory
must be the 800 files ".yuv". Note that, in each of the above-mentioned six dedicated
directories, sub-directories are allowed.

---

#### II.1.1. DIV2K, BVI-DVC, and TVD

As DIV2K, BVI-DVC, and TVD are already involved in the training of HOP/LOP, these
datasets probably already exist in your storage space. Section II.1.4. explains
how to check automatically the validity of BVI-DVC and TVD in your storage space.

#### II.1.2. Portion of the AHG11 training CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de

The video sequences in the portion of the AHG11 training CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de
involved in the training of the neural network-based intra prediction mode are summarized
in the file at "data_training/ctcs_ahg11/rwth.csv". The file at "data_training/ctcs_ahg11/rwth.csv"
contains all the URLs starting with ftp://jvet@ftp.ient.rwth-aachen.de inside the official
AHG11 training CTC excel https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/nnvc-ctc excluding ftp://jvet@ftp.ient.rwth-aachen.de/ahg/verificationtests/candidates/sdr/hd/Meridian_1920x1080_30fps_8bit_420pf.zip
and ftp://jvet@ftp.ient.rwth-aachen.de/ce/JVET-K1031_Deblocking/RedKayak/red_kayak_1920x1080_30p_420.zip.
Indeed, the first URL leads to unfound file ".zip" and the second URL leads a file
".zip" containing a video sequence whose name can hardly be handled.

To get the video sequences of the portion of the AHG11 training CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de,
one of the two following options may be chosen.

1. Automatically downloading via a provided BASH script.
2. Re-using the video sequences already existing in your storage space.

##### II.1.2.1. Automatically downloading via a provided BASH script

Please, set the five variables in the head of the file at "data_training/run_download_rwth_aachen.sh"
with the help of the associated documentation. Then,

```sh
cd data_training
chmod 755 run_download_rwth_aachen.sh
./run_download_rwth_aachen.sh
cd ../
```

"data_training/run_download_rwth_aachen.sh" contains many checks. Notably,
at last, "data_training/run_download_rwth_aachen.sh" checks that the number
of successfully downloaded and uncompressed files is equal to 95. In our case,
"data_training/run_download_rwth_aachen.sh" toke about 8 hours to complete.

##### II.1.2.2. Re-using the video sequences already existing in your storage space

Using the "KEY NOTE" at the beginning of Section II.1., the file at "data_training/ctcs_ahg11/rwth.csv",
and the video sequences already in your storage space, you can prepare the dedicated
directory storing the 100 YUV video sequences (or symlinks to them).

#### II.1.3. Portion of the AHG11 training CTC coming from UGC

The video sequences in the portion of the AHG11 training CTC coming from UGC involved
in the training of the neural network-based intra prediction mode are summarized in
the file at "data_training/ctcs_ahg11/ugc.csv". The file at "data_training/ctcs_ahg11/ugc.csv"
contains only 130 URLs out of the 159 URLs related to UGC inside the official AHG11
training CTC excel https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/nnvc-ctc.

To get the video sequences of the portion of the AHG11 training CTC coming from UGC,
one of the two following options may be chosen.

1. Automatically downloading and converting using FFMPEG via two provided BASH scripts.
2. Re-using the video sequences already existing in your storage space.

##### II.1.3.1. Automatically downloading and converting using FFMPEG via two provided BASH scripts

Please, set the variable in the head of the file at "data_training/run_download_ugc.sh"
with the help of the associated documentation. Then,

```sh
cd data_training
chmod 755 run_download_ugc.sh
./run_download_ugc.sh
```

"data_training/run_download_ugc.sh" contains many checks. Notably,
at last, "data_training/run_download_ugc.sh" checks that the number
of successfully downloaded files is equal to 130. In our case, "data_training/run_download_ugc.sh"
toke about 3 hours to complete.

Please, set the three variables in the head of the file at "data_training/run_conversion_mkv_to_yuv_ugc.sh"
with the help of the associated documentation. Then,

```sh
chmod 755 run_conversion_mkv_to_yuv_ugc.sh
./run_conversion_mkv_to_yuv_ugc.sh
cd ../
```

"data_training/run_conversion_mkv_to_yuv_ugc.sh" contains many checks.
Notably, at last, "data_training/run_conversion_mkv_to_yuv_ugc.sh" checks
that the number of conversions from ".mkv" to ".yuv" 4:2:0 10-bit is equal
to 8, the number of conversions from ".mkv" to ".yuv" 4:2:0 8-bit is equal
to 122, and the number of conversions from ".mkv" to ".yuv" 4:2:2 is equal
to 0.

##### II.1.3.2. Re-using the video sequences already existing in your storage space

Using the "KEY NOTE" at the beginning of Section II.1., the file at "data_training/ctcs_ahg11/ugc.csv",
and the video sequences already in your storage space, you can prepare the dedicated
directory storing the 130 YUV video sequences (or symlinks to them).

#### II.1.4. Automatically checking the validity of the collected raw data in your storage space

The file at "data_training/checking_md5s_ahg11_ctc_training.py" checks the MD5s
of the YUV video sequences in BVI-DVC, TVD, the portion of the AHG11 training CTC
from ftp://jvet@ftp.ient.rwth-aachen.de, and the portion of the AHG11 training CTC
from UGC against the ones in "data_training/ctcs_ahg11/bvidvc.csv", "data_training/ctcs_ahg11/tvd.csv",
"data_training/ctcs_ahg11/rwth.csv", "data_training/ctcs_ahg11/ugc.csv" respectively.
Besides, the file at "data_training/checking_md5s_ahg11_ctc_training.py" checks the
number of YUV video sequences in BVI-DVC, TVD, the portion of the AHG11 training CTC
from ftp://jvet@ftp.ient.rwth-aachen.de, and the portion of the AHG11 training CTC
from UGC against the expected ones.

```sh
cd data_training
python checking_md5s_ahg11_ctc_training.py path_to_directory_yuvs_bvidvc path_to_directory_yuvs_tvd path_to_directory_yuvs_rwth path_to_directory_yuvs_ugc
cd ../
```

* `path_to_directory_yuvs_bvidvc` : path to the directory containing the BVI-DVC video sequences whose MD5s are to be checked. 
* `path_to_directory_yuvs_tvd` : path to the directory containing the TVD video sequences whose MD5s are to be checked.
* `path_to_directory_yuvs_rwth` : path to the directory containing the video sequences from ftp://jvet@ftp.ient.rwth-aachen.de whose MD5s are to be checked. This path must be identical to the value you set for `PATH_TO_DIRECTORY_RWTH_AACHEN` in "data_training/run_download_rwth_aachen.sh" in Section II.1.2.1.
* `path_to_directory_yuvs_ugc` : path to the directory containing the video sequences from UGC whose MD5s are to be checked. This path must be identical to the value you set for `PATH_TO_DIRECTORY_UGC_YUVS` in "data_training/run_conversion_mkv_to_yuv_ugc.sh" in Section II.1.3.1.

---
**NOTE**

If the constraint in the "KEY NOTE" at the beginning of II.1., i.e. avoiding putting into
a directory storing files ".yuv" files not being ".yuv", is too restrictive for you, please,
see the argument `tuple_names_exceptions` in the function `check_content_directory_yuvs`
in the file at "data_training/checking_md5s_ahg11_ctc_training.py". This argument sets
exceptions to this constraint. For instance, if the directory at `path_to_directory_yuvs_tvd`
contains "logprevious.txt", in the file at "data_training/checking_md5s_ahg11_ctc_training.py",
line 193, the empty tuple should become `("logprevious.txt",)`.

---

### II.2. Dispatching the paths to raw data

In III.1, each grid job will create a different portion of training sets from a different subset
of raw data (RGB images and YUV video sequences). That is why, in II.2., all the raw data must
be first dispatched.

The path to each directory storing raw data (RGB images or YUV video sequences) must be specified
in the head of "dispatching_paths_to_raw.py". Indeed, the path to each directory storing raw data
is not passed as argument to "dispatching_paths_to_raw.py" as the users that previously reproduced
the training of the neural network-based intra prediction mode prefer hard-coded paths. Thus, in
the head of "dispatching_paths_to_raw.py", please set the following seven variables.

* `PATH_TO_DIRECTORY_DIV2K_TRAINING` : path to the directory storing the DIV2K training dataset : 800 RGB images.
* `PATH_TO_DIRECTORY_DIV2K_VALIDATION` : path to the directory storing the DIV2K validation dataset : 100 RGB images.
* `PATH_TO_DIRECTORY_BVIDVC` : path to the directory storing BVI-DVC : 800 YUV video sequences.
* `PATH_TO_DIRECTORY_TVD` : path to the directory storing TVD : 86 YUV video sequences.
* `PATH_TO_DIRECTORY_RWTH_AACHEN` : path to the directory storing the portion of the AHG11 training CTC coming from ftp://jvet@ftp.ient.rwth-aachen.de : 100 YUV video sequences. This path must be identical to the value you set for `PATH_TO_DIRECTORY_RWTH_AACHEN` in "data_training/run_download_rwth_aachen.sh" in Section II.1.2.1.
* `PATH_TO_DIRECTORY_UGC`: path to the directory storing the portion of the AHG11 training CTC coming from UGC : 130 YUV video sequences. This path must be identical to the value you set for `PATH_TO_DIRECTORY_UGC_YUVS` in "data_training/run_conversion_mkv_to_yuv_ugc.sh" in Section II.1.3.1.
* `NB_JOBS` : all the raw data are divided into `NB_JOBS` subsets, each subset will be later processed by a different grid job in "generating_data_intra.py" to generate a different portion of training sets.

Then,

```sh
source venv_reproducing_training/bin/activate
python dispatching_paths_to_raw.py
```

In brief, "dispatching_paths_to_raw.py" first picks the configuration files in the directory
named "cfgs_training". Then, "dispatching_paths_to_raw.py" packs each picked configuration file
with the path to its associated YUV video sequence, along with parameters for encoding via
NNVC. "dispatching_paths_to_raw.py" also packs the path to each RGB image found in the directory
at `PATH_TO_DIRECTORY_DIV2K_TRAINING` and the directory at `PATH_TO_DIRECTORY_DIV2K_VALIDATION`
with parameters for encoding via NNVC. Finally, "dispatching_paths_to_raw.py" saves the packed
parameters dedicated to the grid job of index `i` to the file at "results/dispatching_paths_to_raw/list_dicts_characteristics_own/job_i/list_dicts_characteristics_own.pkl",
`i` belonging to [|1, `NB_JOBS`|].

---
**EXAMPLE**

As the time bottleneck during the training of the neural network-based intra prediction
mode corresponds to the generation of the training sets in III.1, IV.1, V.1, and VI.1,
more parallel jobs for generating these training sets yield tremedeous speed-ups. For
instance, using the SLURM grid job scheduler, a typical time-efficient setup, called
"setup typical", consists in, in II.2., dispatching all the raw data into 10000 subsets,
i.e. `NB_JOBS` at 10000 in "dispatching_paths_to_raw.py". Then, in each of III.1, IV.1,
V.1, and VI.1, a SLURM job array of 10000 jobs, with a maximum of 2400 jobs running in
parallel, will be used.

---

---
**NOTE**

If you would like to re-run "dispatching_paths_to_raw.py" (for instance because you
set a wrong path to directory storing raw data at the previous run of "dispatching_paths_to_raw.py"),
please, first remove all the sub-directories and files inside the directory at "results/dispatching_paths_to_raw".
These sub-directories and files correspond to the dispatched raw data at the previous
run of "dispatching_paths_to_raw.py". Then, "dispatching_paths_to_raw.py" can be re-run.

---

## III. Training cycle of index 0

### III.1. Generating the training sets

To generate the portion of training sets of index `index_job`, the job of index `index_job`
runs the encoding the subset of raw data of index `index_job` via NNVC writing intra prediction
data.

```sh
python generating_data_intra.py path_to_directory_training_sets 0, index_job
```

* `path_to_directory_training_sets` : path to the directory in which you want to store the generated portion of training sets. When running the above command many times, each time changing `index_job`, `path_to_directory_training_sets` must remain unchanged
* `index_job` : job index

---
**EXAMPLE**

Using the SLURM grid job scheduler and "setup typical", a SLURM job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
sbatch --array=1-10000%2400 --chdir="${PWD}" ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 0, ${SLURM_ARRAY_TASK_ID}
```

---

---
**EXAMPLE**

Using the LFS grid job scheduler and "setup typical", a LFS job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
bsub -J “My_array[1-10000]%2400” ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 0, ${LSB_JOBINDEX}
```

---

---
**NOTE**

If you would like to re-run "generating_data_intra.py" (for instance because you
set wrong job indices at the previous runs of "generating_data_intra.py"), please,
first remove all the sub-directories inside the directory at "results/temporary"
excluding the sub-directory named "common". Then, remove all the files in the
sub-directory named "common". Then, remove all the sub-directories inside the
directory at "path_to_directory_training_sets" (i.e. "target_4_4", ..., "target_16_16").
Finally, "generating_data_intra.py" can be re-run.

---

### III.2. Training the neural networks

The 7 neural networks for intra prediction are trained using the training sets generated in III.1.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_0_reconstruction_vtm sparsity_0 nb_jobs
```

* `path_to_directory_training_sets` : path to the directory in which the generated training sets are stored, see III.1
* `height`,`width` : height and width of the blocks predicted by the neural network trained via the above command
* `nb_jobs` : number of grid jobs for generating the training sets in III.1. `nb_jobs` is simply used to check that the number of portions of training sets found in `path_to_directory_training_sets` is equal to `nb_jobs`

The above command must be launched for (`height`,`width`) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

---
**EXAMPLE**

Using "setup typical", `nb_jobs` must be 10000.

---

---
**WARNING**

For the training of a neural network on GPU, if Tensorflow cannot find the CUDNN library
it looks for, usually, it does not print any warning. Then, the training progresses very
slowly as no CUDNN acceleration is used. Before running the above command, please make
sure that the path to the directory storing the CUDNN libraries is provided. For instance,
if the directory storing CUDNN 8.4.0 is located at "path_to_cudnn_8_4_0", a typical
preliminary command must be as follows.

```sh
export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:path_to_cudnn_8_4_0/lib
```

---

---
**NOTE**

For the GPU grid job running the training of a neural network for intra prediction,
a significant speed-up can be obtained by allocating multiple CPUs. Typically, a
grid job with a single small GPU and 4 CPUs must be time-efficient.

---

---
**NOTE**

If you would like to resume the training of a neural network for intra prediction
(for instance because you had to cease a job on a GPU before a grid update), please
re-run the command of the training to be resumed, adding `--is_training_resumed_from_last_checkpoint`.

---

## IV. Training cycle of index 1

### IV.1. Generating the training sets

First, it is advised to remove the training sets generated at III.1 before moving on as these training
sets are relatively large. Then, at the training cycle of index 1, to generate the portion of training
sets of index `index_job`, the job of index `index_job` runs the encoding the subset of raw data of index
`index_job` via NNVC containing the neural network-based intra prediction mode and writing intra prediction
data.

```sh
python generating_data_intra.py path_to_directory_training_sets 1,sparsity_0 index_job
```

* `path_to_directory_training_sets` : path to the directory in which you want to store the generated portion of training sets. When running the above command many times, each time changing `index_job`, `path_to_directory_training_sets` must remain unchanged
* `index_job` : job index

---
**EXAMPLE**

Using the SLURM grid job scheduler and "setup typical", a SLURM job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
sbatch --array=1-10000%2400 --chdir="${PWD}" ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 1,sparsity_0 ${SLURM_ARRAY_TASK_ID}
```

---

---
**EXAMPLE**

Using the LFS grid job scheduler and "setup typical", a LFS job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
bsub -J “My_array[1-10000]%2400” ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 1,sparsity_0 ${LSB_JOBINDEX}
```

---

---
**NOTE**

If you would like to re-run "generating_data_intra.py" (for instance because you
set wrong job indices at the previous runs of "generating_data_intra.py"), please,
first remove all the sub-directories inside the directory at "results/temporary"
excluding the sub-directory named "common". Then, remove all the files in the
sub-directory named "common". Then, remove all the sub-directories inside the
directory at "path_to_directory_training_sets" (i.e. "target_4_4", ..., "target_16_16").
Finally, "generating_data_intra.py" can be re-run.

---

### IV.2. Training the neural networks

The 7 neural networks for intra prediction are re-trained for few iterations using the training sets generated in IV.1.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_1_reconstruction_vtm sparsity_0 nb_jobs
```

* `path_to_directory_training_sets` : path to the directory in which the generated training sets are stored, see IV.1
* `height`,`width` : height and width of the blocks predicted by the neural network trained via the above command
* `nb_jobs` : number of grid jobs used to generate the training sets in IV.1. `nb_jobs` is simply used to check that the number of portions of training sets found in `path_to_directory_training_sets` is equal to `nb_jobs`

The above command must be launched for (`height`,`width`) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

---
**EXAMPLE**

Using "setup typical", `nb_jobs` must be 10000.

---

## V. Training cycle of index 2

### V.1. Generating the training sets

First, it is advised to remove the training sets generated at IV.1 before moving on as these training
sets are relatively large. Then, at the training cycle of index 2, to generate the portion of training
sets of index `index_job`, the job of index `index_job` runs the encoding the subset of raw data of index
`index_job` via NNVC containing the neural network-based intra prediction mode and writing intra prediction
data.

```sh
python generating_data_intra.py path_to_directory_training_sets 2,sparsity_0 index_job
```

* `path_to_directory_training_sets` : path to the directory in which you want to store the generated portion of training sets. When running the above command many times, each time changing `index_job`, `path_to_directory_training_sets` must remain unchanged
* `index_job` : job index

---
**EXAMPLE**

Using the SLURM grid job scheduler and "setup typical", a SLURM job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
sbatch --array=1-10000%2400 --chdir="${PWD}" ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 2,sparsity_0 ${SLURM_ARRAY_TASK_ID}
```

---

---
**EXAMPLE**

Using the LFS grid job scheduler and "setup typical", a LFS job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
bsub -J “My_array[1-10000]%2400” ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 2,sparsity_0 ${LSB_JOBINDEX}
```

---

---
**NOTE**

If you would like to re-run "generating_data_intra.py" (for instance because you
set wrong job indices at the previous runs of "generating_data_intra.py"), please,
first remove all the sub-directories inside the directory at "results/temporary"
excluding the sub-directory named "common". Then, remove all the files in the
sub-directory named "common". Then, remove all the sub-directories inside the
directory at "path_to_directory_training_sets" (i.e. "target_4_4", ..., "target_16_16").
Finally, "generating_data_intra.py" can be re-run.

---

### V.2. Training the neural networks

#### V.2.1. Training without weight sparsity

The 7 neural networks for intra prediction are re-trained for few iterations using the training sets generated in V.1.
The sparsity of the neural network weights is not forced.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_2_reconstruction_vtm sparsity_0 nb_jobs
```

* `path_to_directory_training_sets` : path to the directory in which the generated training sets are stored, see V.1
* `height`,`width` : height and width of the blocks predicted by the neural network trained via the above command
* `nb_jobs` : number of grid jobs used to generate the training sets in V.1. `nb_jobs` is simply used to check that the number of portions of training sets found in `path_to_directory_training_sets` is equal to `nb_jobs`

The above command must be launched for (`height`,`width`) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

---
**EXAMPLE**

Using "setup typical", `nb_jobs` must be 10000.

---

#### V.2.2. Training with weight sparsity

The 7 neural networks for intra prediction are re-trained using the training sets generated in V.1.
The sparsity of the neural network weights is forced.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_2_reconstruction_vtm sparsity_1 nb_jobs
```

* `path_to_directory_training_sets` : path to the directory in which the generated training sets are stored, see V.1
* `height`,`width` : height and width of the blocks predicted by the neural network trained via the above command
* `nb_jobs` : number of grid jobs used to generate the training sets in V.1. `nb_jobs` is simply used to check that the number of portions of training sets found in `path_to_directory_training_sets` is equal to `nb_jobs`

The above command must be launched for (`height`,`width`) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

---
**EXAMPLE**

Using "setup typical", `nb_jobs` must be 10000.

---

## VI. Training cycle of index 3

### VI.1. Generating the training sets

First, it is advised to remove the training sets generated at V.1 before moving on as these training
sets are relatively large. Then, at the training cycle of index 3, to generate the portion of training
sets of index `index_job`, the job of index `index_job` runs the encoding the subset of raw data of index
`index_job` via NNVC containing the neural network-based intra prediction mode and writing intra prediction
data.

```sh
python generating_data_intra.py path_to_directory_training_sets 3,sparsity_1 index_job --are_costs_parsed
```

* `path_to_directory_training_sets` : path to the directory in which you want to store the generated portion of training sets. When running the above command many times, each time changing `index_job`, `path_to_directory_training_sets` must remain unchanged
* `index_job` : job index

---
**EXAMPLE**

Using the SLURM grid job scheduler and "setup typical", a SLURM job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
sbatch --array=1-10000%2400 --chdir="${PWD}" ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 3,sparsity_1 ${SLURM_ARRAY_TASK_ID} --are_costs_parsed
```

---

---
**EXAMPLE**

Using the LFS grid job scheduler and "setup typical", a LFS job array of 10000 jobs,
with a maximum of 2400 jobs running in parallel, can be used. That is,

```sh
bsub -J “My_array[1-10000]%2400” ./run_generating_data_intra.sh
```

where the BASH script "run_generating_data_intra.sh" created by the user must be close to

```sh
#!/bin/bash

# If the virtual environment in I.5 is needed.
source venv_reproducing_training/bin/activate

python generating_data_intra.py path_to_directory_training_sets 3,sparsity_1 ${LSB_JOBINDEX} --are_costs_parsed
```

---

---
**NOTE**

If you would like to re-run "generating_data_intra.py" (for instance because you
set wrong job indices at the previous runs of "generating_data_intra.py"), please,
first remove all the sub-directories inside the directory at "results/temporary"
excluding the sub-directory named "common". Then, remove all the files in the
sub-directory named "common". Then, remove all the sub-directories inside the
directory at "path_to_directory_training_sets" (i.e. "target_4_4", ..., "target_16_16").
Finally, "generating_data_intra.py" can be re-run.

---

### VI.2. Training the neural networks

The 7 neural networks for intra prediction are re-trained for few iterations using the training sets generated in VI.1.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_3_reconstruction_vtm_ttm sparsity_1 nb_jobs --is_last_cycle
```

* `path_to_directory_training_sets` : path to the directory in which the generated training sets are stored, see VI.1
* `height`,`width` : height and width of the blocks predicted by the neural network trained via the above command
* `nb_jobs` : number of grid jobs used to generate the training sets in V.1. `nb_jobs` is simply used to check that the number of portions of training sets found in `path_to_directory_training_sets` is equal to `nb_jobs`

The above command must be launched for (`height`,`width`) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

The argument `--is_last_cycle` indicates that, at the end of the current training, after converting each of the
7 neural networks to its associated SADL graph, the resulting SADL graph is copied to the directory at "models_intra_prediction".

---
**EXAMPLE**

Using "setup typical", `nb_jobs` must be 10000.

---

### VII. Rate-distortion tests

The neural network graphs used by the low-complexity version of the neural network-based intra prediction mode
in NNVC are now stored in the directory at "models_intra_prediction". Please use these neural network graphs
for the rate-distortion tests of NNVC with the low-complexity version of the neural network-based intra prediction
mode, the neural networks being in floats. Please use the NNVC encoder and decoder executables stored in the
directory at "bin/tm_inf" for these rate-distortion tests.

Given the above explanation, when running either the NNVC encoder executable or the NNVC decoder executable,
the following arguments must be specified: `--PrefixAbsolutePathsToGraphsOutput=models_intra_prediction` and
`--DescriptionPairHeightWidthPathToGraphOutput="4,4,target_4_4/float/graph_output.pb;4,8,target_4_8/float/graph_output.pb;4,16,target_4_16/float/graph_output.pb;4,32,target_4_32/float/graph_output.pb;8,8,target_8_8/float/graph_output.pb;8,16,target_8_16/float/graph_output.pb;16,16,target_16_16/float/graph_output.pb;"`.
Here, it is assumed that the two executables are run from the root directory of the NNVC project. Besides,
`--NnIntraPred=1` and `--NnlfOption=0` must be passed on to the NNVC encoder executable.

### VIII. Quantization of the neural networks

For instance, let us say that the 7 neural networks in floats resulting from VI.2 must be quantized in 16-bit signed
integer. If the executable of the SADL naive quantizer is located at "../../../sadl/sample/build/naive_quantization"
relatively to the current directory and the output graphs of the 7 neural networks in 16-bit signed integer must be
stored in the directory at "../../../models_intra_prediction" relatively to the current directory, the quantization
in 16-bit signed integer can be run as

```sh
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_4_4/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_4_4_int16.sadl "0 7 1 14 2 0 3 18 5 11 6 1 7 18 9 17 10 -1 11 10 13 0 15 14 16 -1 17 0 19 17 20 -1 21 10"
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_4_8/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_4_8_int16.sadl "0 7 1 14 2 0 3 18 5 11 6 2 7 18 9 17 10 -2 11 10 13 0 15 14 16 -2 17 0 19 18 20 -2 21 9"
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_4_16/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_4_16_int16.sadl "0 7 1 14 2 0 3 18 5 13 6 1 7 18 9 17 10 -1 11 10 13 0 15 14 16 -1 17 0 19 18 20 -1 21 9"
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_4_32/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_4_32_int16.sadl "0 7 1 13 2 1 3 18 5 12 6 1 7 18 9 16 10 -2 11 10 13 0 15 15 16 -2 17 0 19 17 20 -2 21 9"
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_8_8/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_8_8_int16.sadl "0 7 1 14 2 1 3 18 5 12 6 1 7 18 9 16 10 -2 11 9 13 0 15 15 16 -1 17 0 19 18 20 -2 21 8"
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_8_16/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_8_16_int16.sadl "0 7 1 13 2 1 3 18 5 12 6 1 7 18 9 15 10 -2 11 9 13 0 15 14 16 -2 17 0 19 18 20 -2 21 9"
python quantizing_nn_intra.py ../../../sadl/sample/build/naive_quantization results/freezing_graph_pnn/target_16_16/partitioning_3_reconstruction_vtm_ttm/sparsity_1/float/graph_output.pb ../../../models_intra_prediction/graph_output_16_16_int16.sadl "0 7 1 13 2 1 3 18 5 13 6 1 7 18 9 13 10 0 11 18 13 14 14 0 15 10 17 0 19 14 20 -3 21 0 23 17 24 -3 25 10"
```

---
**NOTE**

The quantizers provided in the above example were found during the cross-check of the training of JVET-AI0130.

---


