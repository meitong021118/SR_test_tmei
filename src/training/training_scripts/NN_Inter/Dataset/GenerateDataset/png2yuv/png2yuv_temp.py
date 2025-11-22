import os
import glob


def genP2YTempRunFiles(png_dir, set_dir):
    """
    Generate template and run files of transforming png format images to yuv format.
    Input:
        png_dir : png files folder
        set_dir : dataset folder (yuv files folder)
    """

    png_dir = png_dir + "/sequences"
    set_dir = set_dir + "/sequences"
    if not os.path.exists(set_dir):
        os.makedirs(set_dir)

    temp_dir = "./templates"
    runs_dir = "./runs"
    if not os.path.exists(temp_dir):
        os.makedirs(temp_dir)
    if not os.path.exists(runs_dir):
        os.makedirs(runs_dir)

    temp_num = 0
    temp_count = 0

    png_sub_dir_list = sorted(glob.glob(png_dir + "/*"))
    for png_sub_dir in png_sub_dir_list:
        png_ssub_dir_list = sorted(glob.glob(png_sub_dir + "/*"))
        for png_ssub_dir in png_ssub_dir_list:
            dir_spilt = png_ssub_dir.split("/")
            dir_num = "{}/{}".format(dir_spilt[-2], dir_spilt[-1])
            set_ssub_dir = os.path.join(set_dir, dir_num)
            if not os.path.exists(set_ssub_dir):
                os.makedirs(set_ssub_dir)

            png_path_list = sorted(glob.glob(png_ssub_dir + "/*.png"))
            if len(png_path_list) != 3:
                print("Lack of PNGs!  {}".format(dir_num))
                continue

            for png_path in png_path_list:
                base_name = os.path.basename(png_path).replace(".png", "")
                yuv_path = os.path.join(set_ssub_dir, base_name + ".yuv")
                temp_path = os.path.join(
                    temp_dir, "png2yuv_{:0>4d}.template".format(temp_num)
                )
                temp_file = open(temp_path, "a")
                temp_line = "{}-{}\n".format(png_path, yuv_path)
                temp_file.write(temp_line)
                temp_file.close()
                temp_count += 1

                if temp_count >= 5000:
                    run_path = os.path.join(runs_dir, "run_{:0>4d}.sh".format(temp_num))
                    run_file = open(run_path, "w")
                    # Replace sbatch with shell script loop
                    run_lines = "#!/bin/bash\n\n"
                    run_lines += "TEMPFILE={}\n".format(temp_path)
                    run_lines += "tempFile=($(cat $TEMPFILE))\n\n"
                    run_lines += "for i in $(seq 0 4999); do\n"
                    run_lines += "    tempLine=${tempFile[$i]}\n"
                    run_lines += '    pngFile=$(echo $tempLine | cut -d "-" -f1)\n'
                    run_lines += '    yuvFile=$(echo $tempLine | cut -d "-" -f2)\n'
                    run_lines += '    echo "Processing $i: $pngFile -> $yuvFile"\n'
                    run_lines += "    ../../ffmpeg/ffmpeg -hide_banner -loglevel quiet -i $pngFile -pix_fmt yuv420p10le $yuvFile\n"
                    run_lines += "done\n"

                    run_file.write(run_lines)
                    run_file.close()
                    os.system("chmod a+x {}".format(run_path))

                    temp_count = 0
                    temp_num += 1

    run_path = os.path.join(runs_dir, "run_{:0>4d}.sh".format(temp_num))
    run_file = open(run_path, "w")
    # Replace sbatch with shell script loop for the remaining entries
    run_lines = "#!/bin/bash\n\n"
    run_lines += "TEMPFILE={}\n".format(temp_path)
    run_lines += "tempFile=($(cat $TEMPFILE))\n\n"
    run_lines += "for i in $(seq 0 {}); do\n".format(temp_count - 1)
    run_lines += "    tempLine=${tempFile[$i]}\n"
    run_lines += '    pngFile=$(echo $tempLine | cut -d "-" -f1)\n'
    run_lines += '    yuvFile=$(echo $tempLine | cut -d "-" -f2)\n'
    run_lines += '    echo "Processing $i: $pngFile -> $yuvFile"\n'
    run_lines += "    ../../ffmpeg/ffmpeg -hide_banner -loglevel quiet -i $pngFile -pix_fmt yuv420p10le $yuvFile\n"
    run_lines += "done\n"

    run_file.write(run_lines)
    run_file.close()
    os.system("chmod a+x {}".format(run_path))


if __name__ == "__main__":
    png_dir = "../../png"
    set_dir = "../../Vimeo_TrainSet_VTM"
    genP2YTempRunFiles(png_dir, set_dir)
