import os
import glob


def genEncTempRunFiles(set_dir, bin_dir, log_dir, qp_list, batch_path):
    """
    Generate encoding template and run files.
    Input:
        set_dir    : dataset folder
        bin_dir    : bin files folder
        log_dir    : log files folder
        qp_list    : available QP
        batch_path : encoding batch file path
    """

    seq_dir = os.path.join(set_dir, "sequences")
    txt_path = os.path.join(set_dir, "dataset.txt")
    temp_dir = "./templates"
    run_dir = "./runs"
    if not os.path.exists(bin_dir):
        os.makedirs(bin_dir)
    if not os.path.exists(log_dir):
        os.makedirs(log_dir)
    if not os.path.exists(temp_dir):
        os.makedirs(temp_dir)
    if not os.path.exists(run_dir):
        os.makedirs(run_dir)

    temp_num = 1
    temp_cnt = 0
    qp_index = 0  # index

    sub_dir_list = sorted(glob.glob(seq_dir + "/*"))
    for sub_dir in sub_dir_list:
        sub_num = sub_dir.split("/")[-1]  # 00001
        bin_sub_dir = os.path.join(bin_dir, sub_num)
        log_sub_dir = os.path.join(log_dir, sub_num)
        if not os.path.exists(bin_sub_dir):
            os.makedirs(bin_sub_dir)
        if not os.path.exists(log_sub_dir):
            os.makedirs(log_sub_dir)

        ssub_dir_list = sorted(glob.glob(sub_dir + "/*"))
        for ssub_dir in ssub_dir_list:
            ssub_num = ssub_dir.split("/")[-1]  # 0001
            qp = qp_list[qp_index]  # select
            qp_index = (qp_index + 1) % len(qp_list)
            txt_file = open(txt_path, "a")
            txt_line = "{} {} {}\n".format(sub_num, ssub_num, qp)
            txt_file.write(txt_line)
            txt_file.close()
            temp_path = os.path.join(temp_dir, "{:0>3d}.template".format(temp_num))
            temp_file = open(temp_path, "a")

            yuv_path_list = sorted(glob.glob(ssub_dir + "/im[13].yuv"))
            for yuv_path in yuv_path_list:
                rec_path = yuv_path.replace(".yuv", "_qp{}.yuv".format(qp))
                basename = os.path.basename(yuv_path).replace(
                    ".yuv", "_qp{}".format(qp)
                )
                bin_path = os.path.join(
                    bin_sub_dir, "{}_{}_{}.bin".format(sub_num, ssub_num, basename)
                )
                log_path = os.path.join(
                    log_sub_dir, "{}_{}_{}.log".format(sub_num, ssub_num, basename)
                )
                temp_line = "{}-{}-{}-{}-{}\n".format(
                    yuv_path, qp, bin_path, rec_path, log_path
                )
                temp_file.write(temp_line)
                temp_cnt += 1

            temp_file.close()
            if temp_cnt >= 5000:
                run_path = os.path.join(run_dir, "{:0>3d}.sh".format(temp_num))
                run_file = open(run_path, "w")

                # Create a shell script instead of sbatch command
                run_lines = "#!/bin/bash\n\n"
                run_lines += 'TEMPFILE="{}"\n'.format(temp_path)
                run_lines += "tempFile=($(cat $TEMPFILE))\n\n"
                run_lines += "for i in $(seq 0 {});\n".format(temp_cnt - 1)
                run_lines += "do\n"
                run_lines += "    tempLine=${tempFile[$i]}\n"
                run_lines += '    yuvFile=$(echo $tempLine | cut -d "-" -f1)\n'
                run_lines += '    qp=$(echo $tempLine | cut -d "-" -f2)\n'
                run_lines += '    binFile=$(echo $tempLine | cut -d "-" -f3)\n'
                run_lines += '    recFile=$(echo $tempLine | cut -d "-" -f4)\n'
                run_lines += '    logFile=$(echo $tempLine | cut -d "-" -f5)\n\n'
                run_lines += "    # exe\n"
                run_lines += '    encoder="./bin/EncoderAppStatic"\n\n'
                run_lines += "    # cfg\n"
                run_lines += '    encCfg="./cfg/encoder_intra_nnvc.cfg"\n'
                run_lines += '    seqCfg="./Sequence.cfg"\n\n'
                run_lines += '    echo "Processing $i: $yuvFile with QP=$qp"\n'
                run_lines += "    $encoder -c $encCfg -c $seqCfg --InputFile=$yuvFile --ConformanceWindowMode=1 -q $qp -b $binFile -o $recFile > $logFile\n"
                run_lines += "done\n"

                run_file.write(run_lines)
                run_file.close()
                os.system("chmod a+x {}".format(run_path))
                temp_num += 1
                temp_cnt = 0

    if temp_cnt > 0:
        run_path = os.path.join(run_dir, "{:0>3d}.sh".format(temp_num))
        run_file = open(run_path, "w")

        # Create a shell script for remaining entries
        run_lines = "#!/bin/bash\n\n"
        run_lines += 'TEMPFILE="{}"\n'.format(temp_path)
        run_lines += "tempFile=($(cat $TEMPFILE))\n\n"
        run_lines += "for i in $(seq 0 {});\n".format(temp_cnt - 1)
        run_lines += "do\n"
        run_lines += "    tempLine=${tempFile[$i]}\n"
        run_lines += '    yuvFile=$(echo $tempLine | cut -d "-" -f1)\n'
        run_lines += '    qp=$(echo $tempLine | cut -d "-" -f2)\n'
        run_lines += '    binFile=$(echo $tempLine | cut -d "-" -f3)\n'
        run_lines += '    recFile=$(echo $tempLine | cut -d "-" -f4)\n'
        run_lines += '    logFile=$(echo $tempLine | cut -d "-" -f5)\n\n'
        run_lines += "    # exe\n"
        run_lines += '    encoder="./bin/EncoderAppStatic"\n\n'
        run_lines += "    # cfg\n"
        run_lines += '    encCfg="./cfg/encoder_intra_nnvc.cfg"\n'
        run_lines += '    seqCfg="./Sequence.cfg"\n\n'
        run_lines += '    echo "Processing $i: $yuvFile with QP=$qp"\n'
        run_lines += "    $encoder -c $encCfg -c $seqCfg --InputFile=$yuvFile --ConformanceWindowMode=1 -q $qp -b $binFile -o $recFile > $logFile\n"
        run_lines += "done\n"

        run_file.write(run_lines)
        run_file.close()
        os.system("chmod a+x {}".format(run_path))


if __name__ == "__main__":
    set_dir = "../../Vimeo_TrainSet_VTM"
    bin_dir = "../../bin_VTM"
    log_dir = "../../log_VTM"
    qp_list = [22, 27, 32, 37, 42]
    batch_path = "./encode.batch"

    genEncTempRunFiles(set_dir, bin_dir, log_dir, qp_list, batch_path)
