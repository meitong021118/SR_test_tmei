# Over-fitting

For each test video sequence and sequence QP pair one of the base post-filter models is over-fitted. 
The over-fitting was done on inter coded frames only and the decision on which model to over-fit considered
the performance of the base model (most often selected when deployed within VTM). 

To identify the model to be over-fitted, run the inference using the base models only and identify the one 
that is used more often (i.e. full sequence)

The following example shows how to over-fit the base model 3 for D_BlowingBubbles sequence and QP 42:

```shell
cd $BASE/scripts
./overfitting.sh D_BlowingBubbles 42 model3
```

# Base model conversion to SADL and quantisation

```shell
DATASET=$BASE/post_filter_dataset/train_data
PROPS=$BASE/scripts/resources/properties/train_data_properties.json
BASE_MODELS=$BASE/finetuning/base_models
OUTPUT_DIR=$BASE/finetuning/sadl
mkdir -p ${OUTPUT_DIR}

cd $BASE/NCTM

# model0
python run/convert_and_quantise_base_model.py --base_model_dir ${BASE_MODELS}/model0 \
--dataset_dir $DATASET --properties_file $PROPS \
--output_dir ${OUTPUT_DIR}

# model1
python run/convert_and_quantise_base_model.py --base_model_dir ${BASE_MODELS}/model1 \
--dataset_dir $DATASET --properties_file $PROPS \
--output_dir ${OUTPUT_DIR}

# model2
python run/convert_and_quantise_base_model.py --base_model_dir ${BASE_MODELS}/model2 \
--dataset_dir $DATASET --properties_file $PROPS \
--output_dir ${OUTPUT_DIR}

# model3
python run/convert_and_quantise_base_model.py --base_model_dir ${BASE_MODELS}/model3 \
--dataset_dir $DATASET --properties_file $PROPS \
--output_dir ${OUTPUT_DIR}

```
