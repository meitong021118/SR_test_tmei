import torch.nn as nn

from model.flow_module import flow_warp


class InterNet(nn.Module):

    def __init__(self, channels=[32, 48, 64]):
        super(InterNet, self).__init__()
        self.gridnet = GridNet(channels, channels[0], channels)
        self.gen_img = nn.Sequential(
            nn.Conv2d(channels[0], 3, 3, 1, 1), nn.LeakyReLU(0.2, True)
        )

    def forward(self, feat_1, feat_2, flow_t1, flow_t2):
        feat_mix_list = []
        for i in range(3):

            # feature backward warp
            feat_warp_t1_l = flow_warp(feat_1[i], flow_t1[i])
            feat_warp_t2_l = flow_warp(feat_2[i], flow_t2[i])

            # feature mask
            feat_mix_l = (feat_warp_t1_l + feat_warp_t2_l) * 0.5
            feat_mix_list.append(feat_mix_l)

        # GridNet
        grid_feat = self.gridnet(feat_mix_list[0], feat_mix_list[1], feat_mix_list[2])

        # generate image
        img = self.gen_img(grid_feat)

        return img


class GridNet(nn.Module):

    def __init__(self, in_chs=[32, 64, 96], out_chs=32, grid_chs=[32, 64, 96]):
        super(GridNet, self).__init__()
        self.n_col = 4
        self.n_chs = grid_chs

        self.lateral_init_1 = LateralBlock(in_chs[0], self.n_chs[0])
        self.lateral_init_2 = LateralBlock(in_chs[1], self.n_chs[1])
        self.lateral_init_3 = LateralBlock(in_chs[2], self.n_chs[2])

        for r, n_ch in enumerate(self.n_chs):
            for c in range(self.n_col - 1):
                setattr(self, f"lateral_{r}_{c}", LateralBlock(n_ch, n_ch))

        for r, (in_ch, out_ch) in enumerate(zip(self.n_chs[:-1], self.n_chs[1:])):
            for c in range(int(self.n_col / 2)):
                setattr(self, f"down_{r}_{c}", DownSamplingBlock(in_ch, out_ch))

        for r, (in_ch, out_ch) in enumerate(zip(self.n_chs[1:], self.n_chs[:-1])):
            for c in range(int(self.n_col / 2)):
                setattr(self, f"up_{r}_{c}", UpSamplingBlock(in_ch, out_ch))

        self.lateral_final = LateralBlock(self.n_chs[0], out_chs)

    def forward(self, x_1, x_2, x_3):
        state_00 = self.lateral_init_1(x_1)
        state_10 = self.lateral_init_2(x_2) + self.down_0_0(state_00)
        state_20 = self.lateral_init_3(x_3) + self.down_1_0(state_10)

        state_01 = self.lateral_0_0(state_00)
        state_11 = self.lateral_1_0(state_10) + self.down_0_1(state_01)
        state_21 = self.lateral_2_0(state_20) + self.down_1_1(state_11)

        state_22 = self.lateral_2_1(state_21)
        state_12 = self.lateral_1_1(state_11) + self.up_1_0(state_22)
        state_02 = self.lateral_0_1(state_01) + self.up_0_0(state_12)

        state_23 = self.lateral_2_2(state_22)
        state_13 = self.lateral_1_2(state_12) + self.up_1_1(state_23)
        state_03 = self.lateral_0_2(state_02) + self.up_0_1(state_13)
        return self.lateral_final(state_03)


class LateralBlock(nn.Module):

    def __init__(self, ch_in, ch_out):
        super(LateralBlock, self).__init__()
        self.f = nn.Sequential(
            nn.PReLU(),
            nn.Conv2d(ch_in, ch_out, kernel_size=3, padding=1),
            nn.PReLU(),
            nn.Conv2d(ch_out, ch_out, kernel_size=3, padding=1),
        )
        if ch_in != ch_out:
            self.conv = nn.Conv2d(ch_in, ch_out, kernel_size=3, padding=1)

    def forward(self, x):
        fx = self.f(x)
        if fx.shape[1] != x.shape[1]:
            x = self.conv(x)
        return fx + x


class DownSamplingBlock(nn.Module):

    def __init__(self, ch_in, ch_out):
        super().__init__()
        self.f = nn.Sequential(
            nn.PReLU(),
            nn.Conv2d(ch_in, ch_out, kernel_size=3, stride=2, padding=1),
            nn.PReLU(),
            nn.Conv2d(ch_out, ch_out, kernel_size=3, padding=1),
        )

    def forward(self, x):
        return self.f(x)


class UpSamplingBlock(nn.Module):

    def __init__(self, ch_in, ch_out):
        super().__init__()
        self.f = nn.Sequential(
            nn.Upsample(scale_factor=2, mode="bilinear", align_corners=False),
            nn.PReLU(),
            nn.Conv2d(ch_in, ch_out, kernel_size=3, padding=1),
            nn.PReLU(),
            nn.Conv2d(ch_out, ch_out, kernel_size=3, padding=1),
        )

    def forward(self, x):
        return self.f(x)


def make_layer(block, num_blocks, **kwarg):
    """
    Make layers by stacking the same blocks.
    Args:
        block (nn.module): nn.module class for basic block.
        num_blocks (int): number of blocks.
    Returns:
        nn.Sequential: Stacked blocks in nn.Sequential.
    """
    layers = []
    for _ in range(num_blocks):
        layers.append(block(**kwarg))
    return nn.Sequential(*layers)
