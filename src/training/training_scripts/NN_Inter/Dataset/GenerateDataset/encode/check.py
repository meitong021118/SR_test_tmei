import os
import glob


def checkTriplet(tri_dir, tri_size):

    org_path_list = sorted(glob.glob(tri_dir + "/im?.yuv"))
    rec_path_list = sorted(glob.glob(tri_dir + "/im?_qp??.yuv"))

    tri_num = tri_dir.split("/")[-2] + "/" + tri_dir.split("/")[-1]

    if len(org_path_list) != 3:
        print("Lack of yuvs : {}".format(tri_num))
    if len(rec_path_list) != 2:
        print("Lack of rec yuvs : {}".format(tri_num))

    yuv_path_list = sorted(glob.glob(tri_dir + "/*.yuv"))

    for yuv_path in yuv_path_list:
        yuv_size = os.path.getsize(yuv_path)
        if yuv_size != tri_size:
            print("Dismatch yuv size : {}".format(tri_num))
            break


def checkDataset(seq_dir, width, height):

    tri_size = width * height * 3

    sub_dir_list = sorted(glob.glob(seq_dir + "/*"))
    for sub_dir in sub_dir_list:

        ssub_dir_list = sorted(glob.glob(sub_dir + "/*"))
        for ssub_dir in ssub_dir_list:

            checkTriplet(ssub_dir, tri_size)

        print("Finished : {}".format(sub_dir.split("/")[-1]))


if __name__ == "__main__":

    seq_dir = "../../Vimeo_TrainSet_VTM/sequences"
    width = 448
    height = 256

    checkDataset(seq_dir, width, height)
