# NN-Inter DRF Training and Conversion Pipeline

The following contents are included, listed in operational sequence:  
1. **Dataset Generation** (code located in `Dataset`): The dataset is generated using the encoder_intra_nnvc configuration from NNVC‑v14 for data compression.
2. **Model Training** (code located in `Train`): The DRF model (504 kMac/pixel) is trained.
3. **Model Conversion** (code located in `Convert`): The trained PyTorch model is converted into a SADL model for INT16 inference using the SADL framework.

<u>For detailed operational procedures, please refer to the `README.md` files within each respective directory.</u>
