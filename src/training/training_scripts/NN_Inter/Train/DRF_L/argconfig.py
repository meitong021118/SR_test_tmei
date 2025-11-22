import argparse


def parse_args():
    parser = argparse.ArgumentParser()

    # adaptive setting
    parser.add_argument("--dataset", type=str, default="Vimeo_NNVC-v14")
    parser.add_argument(
        "--dataset_path", type=str, default="/home/workspace/dataset/Vimeo_TrainSet_VTM"
    )
    parser.add_argument(
        "--valid_dataset_path",
        type=str,
        default="/home/workspace/dataset/Vimeo_TrainSet_VTM",
    )
    parser.add_argument("--exp_num", type=int, default=1)
    parser.add_argument("--epochs", type=int, default=300)
    parser.add_argument("--batch_size", type=int, default=48)  # 48
    parser.add_argument("--device", type=int, default=1)
    parser.add_argument("--num_thrds", type=int, default=16)
    parser.add_argument("--patience", type=int, default=10)

    # fixed setting
    parser.add_argument(
        "--model_type", type=str, default="inter", choices=["inter", "extra"]
    )
    parser.add_argument("--resblocks", type=int, default=0)
    parser.add_argument("--net_type", type=str, default="DRF")
    parser.add_argument("--premodel_path", type=str, default=None)
    parser.add_argument("--flow_grad", type=str, default=True)
    parser.add_argument("--qpmap", type=bool, default=False)
    parser.add_argument("--org_width", type=int, default=448)
    parser.add_argument("--org_height", type=int, default=256)
    parser.add_argument("--patch_size", type=int, default=256)
    parser.add_argument("--rand_num", type=int, default=7)
    parser.add_argument("--loss", type=str, default="L1", choices=["L1", "L2"])
    parser.add_argument("--eta_min", type=float, default=1e-7)
    parser.add_argument("--lr", type=float, default=3.5e-4)
    parser.add_argument("--flow_lr", type=float, default=3.5e-5)
    parser.add_argument("--beta1", type=float, default=0.9)
    parser.add_argument("--beta2", type=float, default=0.999)

    return parser.parse_args()
