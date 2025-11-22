# -*- coding: utf-8 -*-
import os
import glob


def genLists(set_dir):
    seq_dir = os.path.join(set_dir, "sequences")
    train_path = os.path.join(set_dir, "trainlist.txt")
    test_path = os.path.join(set_dir, "testlist.txt")

    train_file = open(train_path, "w")
    test_file = open(test_path, "w")

    sub_dir_list = sorted(glob.glob(seq_dir + "/*"))
    for sub_dir in sub_dir_list:
        ssub_dir_list = sorted(glob.glob(sub_dir + "/*"))
        num_train_samples = int(len(ssub_dir_list) * 0.97)  # 97%
        for i, ssub_dir in enumerate(ssub_dir_list):
            tri_line = ssub_dir.split("/")[-2] + "/" + ssub_dir.split("/")[-1] + "\n"
            if i < num_train_samples:
                train_file.write(tri_line)
            else:
                test_file.write(tri_line)

    train_file.close()
    test_file.close()


if __name__ == "__main__":
    set_dir = "../../Vimeo_TrainSet_VTM"
    genLists(set_dir)
