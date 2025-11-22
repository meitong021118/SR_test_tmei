# Training Stage 3
Use the json files in VLOP4
```
python3 src/training/tools/create_config.py src/training/training_scripts/NN_Filtering/common/common_config.json src/training/training_scripts/NN_Filtering/VLOP4/config.json src/training/training_scripts/NN_Filtering/VLOP4/model/model.json src/training/training_scripts/NN_Filtering/VLOP4/paths.json > my_config.json

python3 training_scripts/NN_Filtering/common/training/main.py --json_config my_config.json --stage 3
```

Converting to SADL model
```
python3 training_scripts/NN_Filtering/common/convert/to_sadl.py  --json_config my_config.json --input_model stage3/training --output_model stage3/conversion/full_path_filename
```

```

Quantization with SADL naive_quantization for the model; quantization string is in VLOP4/quantize/quantizer.txt
