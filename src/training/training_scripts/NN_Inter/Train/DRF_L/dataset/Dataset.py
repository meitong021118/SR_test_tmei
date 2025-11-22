import os
import glob
import torch
import numpy as np
import torch.utils.data as data
from PIL import Image
import random


def get_train_data(args):
    seed = args.rand_num

    def _init_fn(worker_id):
        """Set the init function of the worker(s) to be fed to the DataLoader."""
        np.random.seed(int(seed))

    data_train = Trainset(args)
    dataloader = data.DataLoader(
        data_train,
        batch_size=args.batch_size,
        drop_last=True,
        shuffle=True,
        num_workers=args.num_thrds,
        pin_memory=False,
        worker_init_fn=_init_fn,
    )
    return dataloader


def get_test_data(args):
    seed = args.rand_num

    def _init_fn(worker_id):
        np.random.seed(int(seed))

    data_test = Testset(args)
    dataloader = data.DataLoader(
        data_test,
        batch_size=1,
        drop_last=True,
        shuffle=False,
        pin_memory=False,
        worker_init_fn=_init_fn,
    )
    return dataloader


def get_yuv_frame(yuv_path, width, height):
    """Get frame data in yuv420p10le format [H, W, C]"""
    yuv_list_float = np.fromfile(yuv_path, np.uint16).astype(np.float64)
    size_uv = width * height // 4

    pic_y = yuv_list_float[: width * height].reshape(height, width)
    pic_u = yuv_list_float[width * height : width * height + size_uv].reshape(
        height // 2, width // 2
    )
    pic_v = yuv_list_float[width * height + size_uv :].reshape(height // 2, width // 2)

    pic_u_up = np.array(Image.fromarray(pic_u).resize((width, height), Image.BILINEAR))
    pic_v_up = np.array(Image.fromarray(pic_v).resize((width, height), Image.BILINEAR))
    data_out = np.stack(
        (np.around(pic_y), np.around(pic_u_up), np.around(pic_v_up)), axis=2
    )
    return data_out


def get_normalized_yuv_frame(yuv_path, width, height):
    """Get normalized yuv420p10le data [H, W, C]"""
    data_org = get_yuv_frame(yuv_path, width, height)
    data_out = data_org / 1024.0 - 0.5
    return data_out


def get_QPconcated_yuv_frame(yuv_path, width, height):
    """Get normalized yuv420p10le data with QP map [H, W, C]"""
    frame = get_normalized_yuv_frame(yuv_path, width, height)  # [H, W, C]
    base_name = os.path.basename(yuv_path).replace(".yuv", "")
    if "qp" in base_name:
        qp = float(base_name.split("_qp")[-1])
        qp_map = np.ones((frame.shape[0], frame.shape[1], 1)) * qp / 63.0 - 0.5
        frame = np.concatenate([frame, qp_map], axis=2)
    return frame


def frames_loader_train(frames_dir, width, height, patch, model_type, qpmap):
    """Get a yuv triplet for train, output size = [T, C, H, W]"""
    # Get yuv paths
    input_path_list = sorted(glob.glob(frames_dir + "/im?_qp??.yuv"))
    gt_path_list = sorted(glob.glob(frames_dir + "/im?.yuv"))
    if random.randint(0, 1):
        gt_path_list.reverse()
        input_path_list.reverse()

    # Get yuv files
    if qpmap:
        input_yuv_list = [
            get_QPconcated_yuv_frame(input_path, width, height)
            for input_path in input_path_list
        ]
    else:
        input_yuv_list = [
            get_normalized_yuv_frame(input_path, width, height)
            for input_path in input_path_list
        ]
    input_yuvs = np.stack(input_yuv_list, axis=0)

    if model_type == "inter":
        gt_yuv = get_normalized_yuv_frame(gt_path_list[1], width, height)
    else:
        gt_yuv = get_normalized_yuv_frame(gt_path_list[2], width, height)

    # crop
    ix = random.randrange(0, width - patch + 1)
    iy = random.randrange(0, height - patch + 1)
    gt_yuv = gt_yuv[iy : iy + patch, ix : ix + patch, :]
    input_yuvs = input_yuvs[:, iy : iy + patch, ix : ix + patch, :]

    # Transform to [T, C, H, W] [C, H, W]
    input_yuvs = torch.Tensor(input_yuvs.transpose((0, 3, 1, 2)).astype(float)).mul_(
        1.0
    )
    gt_yuv = torch.Tensor(gt_yuv.transpose((2, 0, 1)).astype(float)).mul_(1.0)
    return [input_yuvs, gt_yuv]


class Trainset(data.Dataset):

    def __init__(self, args):
        self.args = args

        self.frames_dirs = []
        f = open(os.path.join(args.dataset_path, "trainlist.txt"), "r")
        while True:
            scene_path = f.readline().replace("\n", "")
            if not scene_path:
                break
            self.frames_dirs.append(
                os.path.join(args.dataset_path, "sequences", scene_path)
            )
        f.close

        self.nScenes = len(self.frames_dirs)
        if self.nScenes == 0:
            raise (
                RuntimeError(
                    "Found 0 files in subfolders of: " + args.dataset_path + "\n"
                )
            )

    def __getitem__(self, idx):
        frames_dir = self.frames_dirs[idx]
        frames_lists = frames_loader_train(
            frames_dir,
            self.args.org_width,
            self.args.org_height,
            self.args.patch_size,
            self.args.model_type,
            self.args.qpmap,
        )
        return frames_lists

    def __len__(self):
        return self.nScenes


def frames_loader_test(frames_dir, width, height, model_type, qpmap):
    """Get a yuv triplet for train, output size = [T, C, H, W] [C, H, W]"""
    # Get yuv paths
    input_path_list = sorted(glob.glob(frames_dir + "/im?_qp??.yuv"))
    gt_path_list = sorted(glob.glob(frames_dir + "/im?.yuv"))

    # Get yuv files
    if qpmap:
        input_yuv_list = [
            get_QPconcated_yuv_frame(input_path, width, height)
            for input_path in input_path_list
        ]
    else:
        input_yuv_list = [
            get_normalized_yuv_frame(input_path, width, height)
            for input_path in input_path_list
        ]
    input_yuvs = np.stack(input_yuv_list, axis=0)

    if model_type == "inter":
        gt_yuv = get_normalized_yuv_frame(gt_path_list[1], width, height)
    else:
        gt_yuv = get_normalized_yuv_frame(gt_path_list[2], width, height)

    # Transform to [T, C, H, W] [C, H, W]
    input_yuvs = torch.Tensor(input_yuvs.transpose((0, 3, 1, 2)).astype(float)).mul_(
        1.0
    )
    gt_yuv = torch.Tensor(gt_yuv.transpose((2, 0, 1)).astype(float)).mul_(1.0)
    return [input_yuvs, gt_yuv]


class Testset(data.Dataset):

    def __init__(self, args):
        self.args = args

        self.frames_dirs = []
        f = open(os.path.join(args.dataset_path, "testlist.txt"), "r")
        while True:
            scene_path = f.readline().replace("\n", "")
            if not scene_path:
                break
            self.frames_dirs.append(
                os.path.join(args.dataset_path, "sequences", scene_path)
            )
        f.close
        self.num_scene = len(self.frames_dirs)

        if len(self.frames_dirs) == 0:
            raise (
                RuntimeError(
                    "Found 0 files in subfolders of: " + args.dataset_path + "\n"
                )
            )

    def __getitem__(self, idx):
        frames_dir = self.frames_dirs[idx]
        frames_lists = frames_loader_test(
            frames_dir,
            self.args.org_width,
            self.args.org_height,
            self.args.model_type,
            self.args.qpmap,
        )
        return frames_lists

    def __len__(self):
        return self.num_scene
