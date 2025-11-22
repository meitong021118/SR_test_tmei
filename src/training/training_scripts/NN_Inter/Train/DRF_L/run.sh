# default (Two GTX 3090 GPUs)
CUDA_VISIBLE_DEVICES=1,2  python main.py \
--dataset_path /home/workspace/dataset/Vimeo_TrainSet_VTM \
--valid_dataset_path /home/workspace/dataset/Vimeo_TrainSet_VTM \
--epochs 300 \
--batch_size 48 \
--device 2 \
--num_thrds 16 \
--patience 10
