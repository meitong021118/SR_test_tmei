import os
import glob

set_dir = "../../Vimeo_TrainSet_VTM/sequences"

sub_dirs = sorted(glob.glob(set_dir + "/*"))
for sub_dir in sub_dirs:
    ssub_dirs = sorted(glob.glob(sub_dir + "/*"))
    for ssub_dir in ssub_dirs:
        dir_split = ssub_dir.split("/")
        dir_num = "{}/{}".format(dir_split[-2], dir_split[-1])
        seq_paths = sorted(glob.glob(ssub_dir + "/im?.yuv"))
        if len(seq_paths) != 3:
            print("Lack of sequences!  {}".format(dir_num))
        else:
            for seq_path in seq_paths:
                seq_size = os.path.getsize(seq_path)
                if seq_size != 344064:
                    print(
                        "Incomplete file!  {}  {}".format(
                            dir_num, os.path.basename(seq_path)
                        )
                    )
print("Finished.")
