import torch
import torch.nn as nn

from model.flow_module import IFRNet_S
from model.generate_module import InterNet


class Net(nn.Module):

    def __init__(self, channels=[32, 48, 64], flow_premodule=False):
        super(Net, self).__init__()
        self.channels = channels
        self.flow_premodule = flow_premodule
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
        if flow_premodule:
            self.flow.load_state_dict(torch.load("./model/IFRNet_S_Vimeo90K.pth"))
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

    def compute_flows(self, imgs):
        """
        Args:
            Input:
                imgs (Tensor): tensor with size (b, 2, 3, h, w).
            Output:
                flow_back_hf (Tensor): tensor with size (b, 2, h, w). optical-flow (1.5 --> 1).
                flow_for_hf  (Tensor): tensor with size (b, 2, h, w). optical-flow (1.5 --> 2).
        """
        imgs_1 = imgs[:, 0]
        imgs_2 = imgs[:, 1]

        # IFRNet compute flow_back_hf and flow_for_hf
        flow_back_hf, flow_for_hf = self.flow(
            imgs_1, imgs_2, torch.tensor(0.5).expand(imgs_1.shape[0], 1, 1, 1)
        )
        return flow_back_hf, flow_for_hf

    def downsample(self, feat, kind="flow"):
        if kind == "flow":
            feat_2 = self.flow_down(feat)
            feat_3 = self.flow_down(feat_2)
            return [feat, feat_2, feat_3]

        elif kind == "img":
            b, _, c, h, w = feat.size()
            feat_1 = feat.view(b * 2, c, h, w)
            feat_1 = self.img_feat(feat_1)
            feat_2 = self.feat_down1(feat_1)
            feat_3 = self.feat_down2(feat_2)
            feat_1 = feat_1.view(b, 2, self.channels[0], h, w)
            feat_2 = feat_2.view(b, 2, self.channels[1], h // 2, w // 2)
            feat_3 = feat_3.view(b, 2, self.channels[2], h // 4, w // 4)
            return [feat_1, feat_2, feat_3]

    def yuv2rgb(self, yuv_img):
        rgb_img = self.yuv2rgb_conv(yuv_img)
        return rgb_img

    def forward(self, x):
        """
        Args:
            Input:
                x (Tensor): tensor with size (b, 2, 4, h, w). the last channel is QP map.
            Output:
        """
        imgs = x

        # ---------- feature down-sampling ----------
        feat_list = self.downsample(x, "img")

        # ---------- compute optical-flows ----------
        flow_back_hf, flow_for_hf = self.compute_flows(imgs)

        flow_back_hf_list = self.downsample(flow_back_hf, "flow")
        flow_for_hf_list = self.downsample(flow_for_hf, "flow")

        # ---------- generator module -----------
        f_1_list = [feat_list[i][:, 0] for i in range(3)]
        f_2_list = [feat_list[i][:, 1] for i in range(3)]

        # ---------- interpolation ----------
        inter_img = self.internet(
            f_1_list, f_2_list, flow_back_hf_list, flow_for_hf_list
        )

        return flow_for_hf, flow_back_hf, inter_img
