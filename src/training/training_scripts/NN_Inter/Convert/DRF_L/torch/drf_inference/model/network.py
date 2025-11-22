import torch
import torch.nn as nn

from model.flow_module import IFRNet_S
from model.generate_module import InterNet


class Net(nn.Module):
    def __init__(self, channels=[32, 48, 64]):
        super(Net, self).__init__()
        self.channels = channels
        self.act = nn.LeakyReLU(0.2, True)

        # img feature module
        self.img_feat = nn.Sequential(nn.Conv2d(3, self.channels[0], 3, 1, 1), self.act)

        self.feat_down1 = nn.Sequential(
            nn.Conv2d(self.channels[0], self.channels[1], 3, 1, 1),
            self.act,
            nn.Conv2d(self.channels[1], self.channels[1], 3, 2, 1),
            self.act,
        )
        self.feat_down2 = nn.Sequential(
            nn.Conv2d(self.channels[1], self.channels[2], 3, 1, 1),
            self.act,
            nn.Conv2d(self.channels[2], self.channels[2], 3, 2, 1),
            self.act,
        )

        # flow module
        self.flow = IFRNet_S()
        self.flow_down = nn.Sequential(
            nn.Conv2d(2, 2, 3, 1, 1), self.act, nn.Conv2d(2, 2, 3, 2, 1), self.act
        )

        # generate module
        self.internet = InterNet(self.channels)

        self.yuv2rgb_conv = nn.Conv2d(3, 3, kernel_size=1, bias=True)
        weight = (
            torch.tensor(
                [[1, 1.770, 0], [1, -0.344, -0.714], [1, 0, 1.403]], dtype=torch.float32
            )
            .unsqueeze(-1)
            .unsqueeze(-1)
        )
        bias = torch.tensor([0.5, 0.5, 0.5], dtype=torch.float32)
        self.yuv2rgb_conv.weight.data = weight
        self.yuv2rgb_conv.bias.data = bias
        self.yuv2rgb_conv.requires_grad_(False)

    def down_flow(self, feat):
        """
        Args:
            Input:
                feat (Tensor): (b, 2, h, w)
            Output:
                (List) [Tensor, Tensor, Tensor] , with shape [(b, 2, h, w), (b, 2, h//2, w//2), (b, 2, h//4, w//4)]
        """
        feat_2 = self.flow_down(feat)
        feat_3 = self.flow_down(feat_2)
        return [feat, feat_2, feat_3]

    def down_img(self, feat):
        feat_1 = self.img_feat(feat)
        feat_2 = self.feat_down1(feat_1)
        feat_3 = self.feat_down2(feat_2)
        return [feat_1, feat_2, feat_3]

    def yuv2rgb(self, yuv_img):
        rgb_img = self.yuv2rgb_conv(yuv_img)
        return rgb_img

    def forward(self, x1, x2, embt):
        img0 = self.yuv2rgb(x1)
        img1 = self.yuv2rgb(x2)
        mean_img0 = torch.mean(img0, dim=[1, 2, 3], keepdim=True) * (-0.5)
        mean_img1 = torch.mean(img1, dim=[1, 2, 3], keepdim=True) * (-0.5)
        mean_ = mean_img0 + mean_img1
        mean_ = mean_.repeat(img0.shape)  # [b, 3, h, w]
        img0_ = img0 + mean_
        img1_ = img1 + mean_
        # ---------- feature down-sampling ----------
        feat_list_1 = self.down_img(x1)
        feat_list_2 = self.down_img(x2)

        # ---------- optical-flows ----------
        flow_back_hf, flow_for_hf = self.flow(img0_, img1_, embt)

        flow_back_hf_list = self.down_flow(flow_back_hf)
        flow_for_hf_list = self.down_flow(flow_for_hf)

        # ---------- generator module -----------
        f_1_list = [feat_list_1[i] for i in range(3)]
        f_2_list = [feat_list_2[i] for i in range(3)]

        # ---------- interpolation ----------
        inter_img = self.internet(
            f_1_list, f_2_list, flow_back_hf_list, flow_for_hf_list
        )
        return inter_img
