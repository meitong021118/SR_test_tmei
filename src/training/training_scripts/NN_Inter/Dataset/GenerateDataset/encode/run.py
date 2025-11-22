#!/usr/bin/env python
# coding:utf8

import os
import glob
from datetime import datetime, timedelta


def runTask(day, hour, minute, second, run_dir, start_num, end_num):
    """
    input:
        day, hour, minute, second : delta time between two tasks
        run_dir   : folder of run files
        start_num : start number of run file
        end_num   : end number of run file
    """

    # Init time
    time_now = datetime.now()
    time_now_str = time_now.strftime("%Y-%m-%d %H:%M:%S")
    print("Start Loop : {}".format(time_now_str))

    # Set delta time
    time_delta = timedelta(days=day, hours=hour, minutes=minute, seconds=second)

    # Set first run time
    time_next = time_now

    # Run task recurrently
    run_num = start_num
    while True:
        # Get current time
        time_now = datetime.now()

        # Judge whether it is time to run task
        time_now_str = time_now.strftime("%Y-%m-%d %H:%M:%S")
        time_next_str = time_next.strftime("%Y-%m-%d %H:%M:%S")
        if str(time_now_str) == str(time_next_str):

            # Record start task time
            print("## Start Task {:0>3d} : {}".format(run_num, time_now_str))

            # Call task function
            run_task(run_dir, run_num)
            print(run_task)

            # Record end task time
            time_now = datetime.now()
            time_now_str = time_now.strftime("%Y-%m-%d %H:%M:%S")
            print("## End Task {:0>3d} : {}".format(run_num, time_now_str))

            # Judge if end loop
            run_num = run_num + 1
            if run_num > end_num:
                break

            # Set next run time
            time_next = time_now + time_delta
            print(
                "## Next Task {:0>3d} : {}".format(
                    run_num, time_next.strftime("%Y-%m-%d %H:%M:%S")
                )
            )

    # Record end loop time
    time_now = datetime.now()
    time_now_str = time_now.strftime("%Y-%m-%d %H:%M:%S")
    print("End Loop : {}".format(time_now_str))


def run_task(run_dir, run_num):
    """
    input:
        run_dir : folder of run files
        run_num : number of run file
    """

    slurm_list = glob.glob("./slurm*.out")
    for slurm_path in slurm_list:
        os.system("rm {}".format(slurm_path))

    run_path = os.path.join(run_dir, "{:0>3d}.sh".format(run_num))
    os.system(run_path)


if __name__ == "__main__":
    day = 0
    hour = 0
    minute = 30

    second = 0
    run_dir = "./runs"
    start_num = 1
    end_num = 30

    runTask(day, hour, minute, second, run_dir, start_num, end_num)
