# Converting DRF to SADL

## Setting Up the Conversion Environment

`pip install -r requirement.txt`

## Converting PyTorch Models to SADL Format

### Models to be Converted
- DRF_LARGE (JVET-AN0195 model, 504 kMac/pixel)

### Conversion Procedure
1. Place the trained DRF_LARGE weights, named `model_RA.pt`, into `DRF_L/torch/drf_inference/model` directory.
2. Activate the conversion environment, navigate to the `DRF_L` folder, and execute `run.sh` to generate `./DRF_L/torch/drf_inference/sadl/drf_large_model_int16.sadl`.
