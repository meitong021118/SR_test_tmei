import os
import torch
import cv2
import glob
import numpy as np
from datetime import datetime
from torch.utils.tensorboard import SummaryWriter
import random
import torch.nn as nn


def check_folder(log_dir):
    if not os.path.exists(log_dir):
        os.makedirs(log_dir)


class save_manager:

    def __init__(self, args):
        self.args = args
        self.train_name = (
            self.args.net_type
            + "_"
            + self.args.model_type
            + "_"
            + self.args.dataset
            + "_exp"
            + str(self.args.exp_num)
        )

        # Make dirs
        self.train_dir = os.path.join(".", self.train_name)
        check_folder(self.train_dir)
        self.checkpoint_dir = os.path.join(self.train_dir, "checkpoint")
        check_folder(self.checkpoint_dir)
        self.text_dir = os.path.join(self.train_dir, "text")
        check_folder(self.text_dir)
        self.tensorboard_dir = os.path.join(self.train_dir, "tensorboard")
        check_folder(self.tensorboard_dir)
        self.saveimgs_dir = os.path.join(self.train_dir, "saveimgs")
        check_folder(self.saveimgs_dir)

        # Save a text file
        self.log_file = open(os.path.join(self.text_dir, self.train_name + ".txt"), "w")
        self.log_file.write("---------- Model parameters ----------\n")
        self.log_file.write(str(datetime.now())[:-7] + "\n")
        for arg in vars(self.args):
            self.log_file.write("{} : {}\n".format(arg, getattr(self.args, arg)))
        self.log_file.close()
        self.tensorboard_writer = SummaryWriter(self.tensorboard_dir)

    def write_tensorboard(self, write_type, write_value, write_step):
        self.tensorboard_writer.add_scalar(write_type, write_value, write_step)

    def write_info(self, strings):
        self.log_file = open(os.path.join(self.text_dir, self.train_name + ".txt"), "a")
        self.log_file.write(strings)
        self.log_file.close()

    def save_model(self, state_dict, epoch, best_flag):
        file_name = os.path.join(
            self.checkpoint_dir, self.train_name + "_epoch{:0>4d}.pt".format(epoch)
        )
        torch.save(state_dict, file_name)
        if best_flag:
            best_file_name = os.path.join(self.checkpoint_dir, "best_model.pt")
            torch.save(state_dict["Model"], best_file_name)

    def load_model(self, model_path):
        checkpoint = torch.load(model_path)
        return checkpoint

    def save_imgs(self, save_input_frames, save_pred_frame, epoch, type):
        imgs_dir = os.path.join(self.saveimgs_dir, type, "epc{:0>4d}".format(epoch))
        check_folder(imgs_dir)

        # save input frames
        for idx in range(2):
            input_frame = np.transpose(
                np.squeeze(save_input_frames[idx, 0:3, :, :]), [1, 2, 0]
            )
            input_frame = yuv2rgb(input_frame).astype(np.uint8)
            if self.args.model_type == "inter":
                input_frame_path = os.path.join(
                    imgs_dir, "epc{:0>4d}_num{:0>2d}.png".format(epoch, idx * 2)
                )
            else:
                input_frame_path = os.path.join(
                    imgs_dir, "epc{:0>4d}_num{:0>2d}.png".format(epoch, idx)
                )
            cv2.imwrite(input_frame_path, input_frame)

        # save generated frames
        pred_frame = np.transpose(np.squeeze(save_pred_frame), [1, 2, 0])
        pred_frame = yuv2rgb(pred_frame).astype(np.uint8)
        if self.args.model_type == "inter":
            pred_frame_path = os.path.join(
                imgs_dir, "epc{:0>4d}_num{:0>2d}.png".format(epoch, 1)
            )
        else:
            pred_frame_path = os.path.join(
                imgs_dir, "epc{:0>4d}_num{:0>2d}.png".format(epoch, 2)
            )
        cv2.imwrite(pred_frame_path, pred_frame)

    def find_checkpoint(self):
        latest_epoch = -1
        model_path = None
        if self.args.premodel_path is None:
            num_list = []
            file_paths = glob.glob(
                self.checkpoint_dir + f"/{self.train_name}_epoch*.pt"
            )
            if len(file_paths) > 0:
                for file_path in file_paths:
                    file_basename = os.path.basename(file_path).replace(".pt", "")
                    num_epoch = int(file_basename.split("_")[-1].replace("epoch", ""))
                    num_list.append(num_epoch)
                num_list.sort()
                model_path = os.path.join(
                    self.checkpoint_dir,
                    self.train_name + "_epoch{:0>4d}.pt".format(num_list[-1]),
                )
                latest_epoch = num_list[-1]
        return latest_epoch, model_path


class AverageClass(object):
    """For convenience of averaging values"""

    def __init__(self, name, fmt=":f"):
        self.name = name
        self.fmt = fmt
        self.reset()

    def reset(self):
        self.val = 0.0
        self.avg = 0.0
        self.sum = 0.0
        self.count = 0.0

    def update(self, val, n=1.0):
        self.val = val
        self.sum += val * n
        self.count += n
        self.avg = self.sum / self.count

    def __str__(self):
        fmtstr = "{name} {val" + self.fmt + "} (avg:{avg" + self.fmt + "})"
        return fmtstr.format(**self.__dict__)


class ProgressMeter(object):
    """For convenience of printing diverse values by using AverageClass"""

    def __init__(self, num_batches, *meters, prefix=""):
        self.batch_fmtstr = self._get_batch_fmtstr(num_batches)
        self.meters = meters
        self.prefix = prefix

    def print(self, batch):
        entries = [self.prefix + self.batch_fmtstr.format(batch)]
        entries += [str(meter) for meter in self.meters]
        print("\t".join(entries))

    def _get_batch_fmtstr(self, num_batches):
        num_digits = len(str(num_batches // 1))
        fmt = "{:" + str(num_digits) + "d}"
        return "[" + fmt + "/" + fmt.format(num_batches) + "]"


def denormalize_yuv_frame(normalized_yuv):
    """Transform normalized [-0.5, 0.5] [C, H, W] to [0, 1023] [H, W, C]"""
    yuv = np.transpose(normalized_yuv, [1, 2, 0])
    yuv = (yuv + 0.5) * 1024.0
    return np.clip(np.round(yuv), 0, 1023)


def yuv2rgb(yuv_img):
    """yuv [-0.5, 0.5] -> rgb [0, 255]"""
    y_img = np.squeeze(yuv_img[:, :, 0]) + 0.5
    u_img = np.squeeze(yuv_img[:, :, 1])
    v_img = np.squeeze(yuv_img[:, :, 2])
    r_img = y_img + 1.403 * v_img
    g_img = y_img - 0.344 * u_img - 0.714 * v_img
    b_img = y_img + 1.770 * u_img
    rgb_img = np.stack((b_img, g_img, r_img), axis=2)
    return rgb_img.clip(0.0, 1.0) * 255.0


def set_seed(seed):
    random.seed(seed)
    os.environ["PYTHONHASHSEED"] = str(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)


def calculate_PSNR(pred_frame, gt_frame):
    pred_yuvs = pred_frame.detach().cpu().numpy()
    gt_yuvs = gt_frame.detach().cpu().numpy()
    psnr = 0.0
    for i in range(pred_frame.shape[0]):
        pred_yuv = denormalize_yuv_frame(pred_yuvs[i])
        gt_yuv = denormalize_yuv_frame(gt_yuvs[i])
        diff = pred_yuv - gt_yuv
        rmse = np.sqrt(np.mean(np.power(diff, 2)))
        if rmse == 0:
            psnr += float("inf")
        psnr += 20 * np.log10(1023.0 / rmse)
    psnr /= pred_frame.shape[0]
    return psnr


def cal_psnr(y_true, y_pred):
    mse = np.mean((y_true - y_pred) ** 2)
    psnr = 20 * np.log10(1023.0 / np.sqrt(mse))
    return psnr


class WeightedPSNRLoss(nn.Module):
    def __init__(self, mode):
        super(WeightedPSNRLoss, self).__init__()
        self.mode = mode

    def forward(self, y_true, y_pred):
        y_weight = self.mode[0]
        u_weight = self.mode[1]
        v_weight = self.mode[2]
        # Split YUV420 into Y, U, and V components
        y_true_y, y_true_u, y_true_v = (
            y_true[:, 0, :, :],
            y_true[:, 1, :, :],
            y_true[:, 2, :, :],
        )
        y_pred_y, y_pred_u, y_pred_v = (
            y_pred[:, 0, :, :],
            y_pred[:, 1, :, :],
            y_pred[:, 2, :, :],
        )

        # Compute PSNR for each component
        y_mse = torch.mean((y_true_y - y_pred_y) ** 2)
        u_mse = torch.mean((y_true_u - y_pred_u) ** 2)
        v_mse = torch.mean((y_true_v - y_pred_v) ** 2)
        # Weighted average of PSNR for Y, U, and V components
        weighted_loss = (y_weight * y_mse + u_weight * u_mse + v_weight * v_mse) / (
            y_weight + u_weight + v_weight
        )

        return weighted_loss
