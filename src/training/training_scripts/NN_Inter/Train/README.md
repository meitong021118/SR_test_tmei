# DRF Training Code

## Setting Up the Training Environment

`pip install -r requirement.txt`

## Training the Model

### Models to be Trained
1. **DRF_L** (JVET-AN0195 model, 504 kMac/pixel)

### Execution Procedure

Navigate to the corresponding folder and modify the `run.sh` file to update the `dataset_path` and `valid_dataset_path` parameters.

**Note**: If GPU memory is insufficient, you will need to adjust the `CUDA_VISIBLE_DEVICES` and `device` settings.

### Additional Context

The optical flow module uses **IFRNet: Intermediate Feature Refine Network for Efficient Frame Interpolation (CVPR 2022)** pre-trained weights:

- Model: IFRNet_S_Vimeo90K.pth
- Source: Official GitHub repository [IFRNet](https://github.com/ltkong218/IFRNet).

**Note** the download url of the model `IFRNet_S_Vimeo90K.pth` is officially referenced in the project's GitHub repository.
