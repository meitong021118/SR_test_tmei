#!/usr/bin/env python
# coding:utf8

import os
import glob
from datetime import datetime, timedelta


def runTask(day=0, hour=0, min=0, second=0, start_task_num=0, task_num_max=43):

    task_num = start_task_num

    # Init time
    now = datetime.now()
    strnow = now.strftime("%Y-%m-%d %H:%M:%S")
    print("now:", strnow)

    # First next run time
    period = timedelta(days=day, hours=hour, minutes=min, seconds=second)
    next_time = now
    strnext_time = next_time.strftime("%Y-%m-%d %H:%M:%S")
    print("next run:", strnext_time)

    while task_num <= task_num_max:

        # Get system current time
        iter_now = datetime.now()
        iter_now_time = iter_now.strftime("%Y-%m-%d %H:%M:%S")

        # Get every start work time
        if str(iter_now_time) == str(strnext_time):
            print("start work: %s" % iter_now_time)

            # Call task func
            slurm_files = glob.glob("./slurm*.out")
            if len(slurm_files) > 0:
                for slurm_file in slurm_files:
                    os.system("rm {}".format(slurm_file))

            task_cmd = "./runs/run_{:0>4d}.sh".format(task_num)
            print(task_cmd)
            os.system(task_cmd)
            task_num += 1

            # Get next iteration time
            iter_time = iter_now + period
            strnext_time = iter_time.strftime("%Y-%m-%d %H:%M:%S")
            print("next_iter: %s" % strnext_time)

            # Continue next iteration
            continue


if __name__ == "__main__":
    runTask(day=0, hour=0, min=10, second=0, start_task_num=0, task_num_max=43)
