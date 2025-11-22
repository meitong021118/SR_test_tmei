# NN post-filter

The NN post-filter is trained in two stages:

1. Four models are offline fine-tuned on BVI-DVC and DIV2K datasets.
2. For each test sequence (JVET) and sequence QP, one of the models in (1) is over-fitted.

The input to the NN post-filter are the reconstructed luma and chroma samples along the picture QP.
The video compression is done with 
[VTM 11.0 NNVC 1.0](https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM/-/tree/VTM-11.0_nnvc-1.0).

## Requirements

* [Conda environment](env.yml)
* [MPEG NCTM repository](http://mpegx.int-evry.fr/software/MPEG/NNCoding/NCTM)

To get access to the NCTM repository, please follow these steps:

1. Create an account in [http://mpegx.int-evry.fr/software](http://mpegx.int-evry.fr/software)
2. Email Werner Bailer (werner.bailer@joanneum.at) requesting access to the NCTM project
3. Wait for your account to be activated

## Setup

```shell
# Create the BASE env var that points to NN_Post_Filtering absolute path, e.g.
export BASE=/opt/VVCSoftware_VTM/training/training_scripts/NN_Post_Filtering

# Clone NCTM repository and apply the patch provided
cd $BASE
git clone http://mpeg.expert/software/MPEG/NNCoding/NCTM.git
cd NCTM
git checkout v1-v2-harmonization
git apply ../nctm_post_filter.patch

# Activate Conda environment and install DeepCABAC
conda activate nn-post-filter
python setup.py build
python setup.py install
```

## Process

1. [Data preparation document](data_preparation.md)
2. [Fine-tuning](finetuning.md)
3. [Over-fitting, NNR/NNC encoding and decoding and quantisation](overfitting_and_quantisation.md)
