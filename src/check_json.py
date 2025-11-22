# debug_dataset_fixed.py
import json
import os
import sys
import numpy as np
sys.path.append('.')

def debug_dataset():
    dataset_path = r"D:\CodeWarehouse\NNSR\SR_test_tmei\stage1\encdec\dataset"
    json_file = os.path.join(dataset_path, "div2k-2x.json")
    
    # 加载JSON描述
    with open(json_file, 'r') as f:
        description = json.load(f)
    
    print("数据集描述:")
    print(f"  数据文件: {description['data']}")
    print(f"  数据类型: {description['type']}")
    print(f"  组件: {description['components']}")
    print(f"  块大小: {description['patch_size']}")
    print(f"  边框大小: {description['border_size']}")
    print(f"  块数量: {description['nb_patches']}")
    
    # 计算块体积
    luma_patch_size = description["patch_size"] + 2 * description["border_size"]
    block_volume = len(description["components"]) * luma_patch_size ** 2
    
    print(f"\n计算:")
    print(f"  Luma块大小: {luma_patch_size}")
    print(f"  块体积: {block_volume} 元素")
    
    # 检查bin文件
    bin_file = os.path.join(dataset_path, description["data"])
    bin_size = os.path.getsize(bin_file)
    item_size = np.dtype(description["type"]).itemsize
    expected_size = description["nb_patches"] * block_volume * item_size
    
    print(f"\n文件检查:")
    print(f"  Bin文件大小: {bin_size} 字节")
    print(f"  数据类型大小: {item_size} 字节")
    print(f"  期望大小: {expected_size} 字节")
    print(f"  大小匹配: {bin_size == expected_size}")
    
    if bin_size != expected_size:
        print(f"  警告: 文件大小不匹配!")
        actual_patches = bin_size // (block_volume * item_size)
        print(f"  实际块数量: {actual_patches}")
    
    return description

if __name__ == "__main__":
    debug_dataset()