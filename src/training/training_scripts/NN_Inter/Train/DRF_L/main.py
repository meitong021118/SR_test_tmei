import os
import torch
import torch.nn as nn
import numpy as np

from torch.optim import Adam
from model.network import Net
from dataset.Dataset import get_train_data, get_test_data
from utils.myutils import (
    save_manager,
    set_seed,
    AverageClass,
    ProgressMeter,
    calculate_PSNR,
)
from argconfig import parse_args
from model.optflow_vis import flowshow


def main():
    # parse configurations
    args = parse_args()

    # initial save_manager
    SM = save_manager(args)

    # environment
    set_seed(args.rand_num)
    torch.backends.cudnn.enabled = True  # Make training faster
    torch.backends.cudnn.benchmark = True

    # dataset
    train_loader = get_train_data(args)
    test_loader = get_test_data(args)

    # network
    model = Net(channels=[32, 48, 64], flow_premodule=args.flow_grad)

    # loss
    criterion = nn.L1Loss()

    # optimizer
    flow_params = list(map(id, model.flow.parameters()))
    base_params = filter(lambda p: id(p) not in flow_params, model.parameters())
    optimizer = Adam(
        [
            {"params": base_params},
            {"params": model.flow.parameters(), "lr": args.flow_lr},
        ],
        lr=args.lr,
        betas=(args.beta1, args.beta2),
    )
    scheduler = torch.optim.lr_scheduler.ReduceLROnPlateau(
        optimizer, mode="min", factor=0.5, patience=args.patience, verbose=True
    )

    # parallel
    model = torch.nn.DataParallel(
        model, device_ids=[i for i in range(args.device)]
    ).cuda()

    # load pre-trained model
    start_epoch = 0
    pre_epoch, pre_model = SM.find_checkpoint()
    if pre_epoch >= 0 and pre_model is not None:
        start_epoch = pre_epoch + 1
        args.premodel_path = pre_model
    if args.premodel_path is not None:
        checkpoint = SM.load_model(args.premodel_path)
        if "best_model.pt" == os.path.basename(args.premodel_path):
            model.load_state_dict(checkpoint)
        else:
            model.load_state_dict(checkpoint["Model"])
            optimizer.load_state_dict(checkpoint["Optimizer"])
            scheduler.load_state_dict(checkpoint["Scheduler"])

    # main training loop for epochs
    SM.write_info("\n-------------- Training --------------\n")
    SM.write_info("Epoch\tTrainLoss\tTrainPSNR\tTestLoss\tTestPSNR\n")

    best_psnr = 0.0
    for epoch in range(start_epoch, args.epochs):
        losses = AverageClass("Loss:", ":.4e")
        psnrs = AverageClass("PSNR:", ":.4e")
        progress = ProgressMeter(
            len(train_loader), losses, psnrs, prefix="Batch: [{}]".format(epoch)
        )

        model.train()
        criterion.train()

        # set grad
        if args.flow_grad:
            for _, (name, param) in enumerate(model.named_parameters()):
                param.requires_grad = True
        else:
            for _, (name, param) in enumerate(model.named_parameters()):
                if "flow" in name:
                    param.requires_grad = False
                else:
                    param.requires_grad = True

        # training for an epoch
        print(
            "-------------- Epoch {} -------LR {}--------------".format(
                epoch, optimizer.param_groups[0]["lr"]
            )
        )

        for train_idx, train_data_list in enumerate(train_loader):
            total_step = len(train_loader) * epoch + train_idx

            input_frames = train_data_list[0].cuda()
            gt_frame = train_data_list[1].cuda()

            # go through network
            optimizer.zero_grad()
            flow_for, flow_back, pred_frame = model(input_frames)

            # loss and backward
            loss = criterion(pred_frame, gt_frame)
            loss.backward()
            optimizer.step()

            if train_idx % 100 == 0 or len(train_loader) == (train_idx + 1):
                # RSNR
                psnr = calculate_PSNR(pred_frame, gt_frame)
                # print
                losses.update(loss.item(), 1)
                psnrs.update(psnr, 1)
                SM.write_tensorboard("train/Loss", loss.item(), total_step)
                SM.write_tensorboard("train/PSNR", psnr, total_step)
                SM.write_tensorboard(
                    "lr/lr", optimizer.param_groups[0]["lr"], total_step
                )
                SM.write_tensorboard(
                    "lr/lr_flow", optimizer.param_groups[1]["lr"], total_step
                )
                progress.print(train_idx)

            # save images
            if train_idx == len(train_loader) - 1:
                save_pred_frame = np.squeeze(pred_frame[-1].detach().cpu().numpy())
                save_input_frames = np.squeeze(input_frames[-1].detach().cpu().numpy())
                SM.save_imgs(save_input_frames, save_pred_frame, epoch, type="train")
                train_name = (
                    args.net_type
                    + "_"
                    + args.model_type
                    + "_"
                    + args.dataset
                    + "_exp"
                    + str(args.exp_num)
                )
                save_flow_dir = os.path.join(".", train_name, "saveimgs")
                flow_dir = os.path.join(
                    save_flow_dir, "train", "epc{:0>4d}".format(epoch)
                )
                flowshow(
                    np.squeeze(flow_for[-1].permute(1, 2, 0).detach().cpu().numpy()),
                    flow_dir + "/flow_forward.png",
                )
                flowshow(
                    np.squeeze(flow_back[-1].permute(1, 2, 0).detach().cpu().numpy()),
                    flow_dir + "/flow_back.png",
                )

        # test
        test_loss, test_psnr = test(args, model, criterion, test_loader, epoch, SM)
        scheduler.step(test_loss)
        SM.write_tensorboard("test/Loss", test_loss, epoch)
        SM.write_tensorboard("test/PSNR", test_psnr, epoch)

        # update model
        best_flag = test_psnr > best_psnr
        best_psnr = max(test_psnr, best_psnr)
        state_dict = {
            "Model": model.state_dict(),
            "Optimizer": optimizer.state_dict(),
            "Scheduler": scheduler.state_dict(),
        }
        SM.save_model(state_dict, epoch, best_flag)
        SM.write_info(
            "{:>5d}\t{:.5e}\t{:.5e}\t{:.5e}\t{:.5e}\n".format(
                epoch, losses.avg, psnrs.avg, test_loss, test_psnr
            )
        )
        torch.cuda.empty_cache()


def test(args, model, criterion, test_loader, epoch, SM):
    model.eval()
    criterion.eval()
    losses = AverageClass("testLoss:", ":.4e")
    psnrs = AverageClass("testPSNR:", ":.4e")

    with torch.no_grad():

        print("Number of testset: {}".format(len(test_loader)))
        for test_idx, test_data_list in enumerate(test_loader):
            input_frames = test_data_list[0].cuda()
            gt_frame = test_data_list[1].cuda()

            # go through network
            flow_for, flow_back, pred_frame = model(input_frames)

            # loss
            test_loss = criterion(pred_frame, gt_frame)

            # psnr
            test_psnr = calculate_PSNR(pred_frame, gt_frame)

            losses.update(test_loss.item(), 1)
            psnrs.update(test_psnr, 1)

            # save images
            if test_idx == epoch:
                save_pred_frame = np.squeeze(pred_frame[-1].detach().cpu().numpy())
                save_input_frames = np.squeeze(input_frames[-1].detach().cpu().numpy())
                SM.save_imgs(save_input_frames, save_pred_frame, epoch, type="valid")
                train_name = (
                    args.net_type
                    + "_"
                    + args.model_type
                    + "_"
                    + args.dataset
                    + "_exp"
                    + str(args.exp_num)
                )
                save_flow_dir = os.path.join(".", train_name, "saveimgs")
                flow_dir = os.path.join(
                    save_flow_dir, "valid", "epc{:0>4d}".format(epoch)
                )
                flowshow(
                    np.squeeze(flow_for[-1].permute(1, 2, 0).detach().cpu().numpy()),
                    flow_dir + "/flow_forward.png",
                )
                flowshow(
                    np.squeeze(flow_back[-1].permute(1, 2, 0).detach().cpu().numpy()),
                    flow_dir + "/flow_back.png",
                )
    return losses.avg, psnrs.avg


if __name__ == "__main__":
    main()
