"""
The copyright in this software is being made available under this Software
Copyright License. This software may be subject to other third party and
contributor rights, including patent rights, and no such rights are
granted under this license.
Copyright (c) 1995 - 2021 Fraunhofer-Gesellschaft zur Förderung der
angewandten Forschung e.V. (Fraunhofer)
All rights reserved.
Redistribution and use in source and binary forms, with or without
modification, are permitted for purpose of testing the functionalities of
this software provided that the following conditions are met:
*     Redistributions of source code must retain the above copyright notice,
this list of conditions and the following disclaimer.
*     Redistributions in binary form must reproduce the above copyright
notice, this list of conditions and the following disclaimer in the
documentation and/or other materials provided with the distribution.
*     Neither the names of the copyright holders nor the names of its
contributors may be used to endorse or promote products derived from this
software without specific prior written permission.
THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND
CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES,
INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDERS OR
CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT
NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF
ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
NO EXPRESS OR IMPLIED LICENSES TO ANY PATENT CLAIMS, INCLUDING
WITHOUT LIMITATION THE PATENTS OF THE COPYRIGHT HOLDERS AND
CONTRIBUTORS, ARE GRANTED BY THIS SOFTWARE LICENSE. THE
COPYRIGHT HOLDERS AND CONTRIBUTORS PROVIDE NO WARRANTY OF PATENT
NON-INFRINGEMENT WITH RESPECT TO THIS SOFTWARE.
"""


# Format changed


import logging
import os
import sys
from timeit import default_timer as timer

# custom timing class
from memory_profiler import MemTimer, Pipe, choose_backend


class TMLogger:
    def __init__(self, logfile, overwrite):
        self.timings = []
        self.memory = []
        # LOGGER
        self.FORMAT = logging.Formatter("iNCTM - %(levelname)s - %(message)s")
        logging.root.setLevel(logging.NOTSET)
        self.LOGGER = logging.getLogger()
        if overwrite and os.path.exists(logfile):
            os.remove(logfile)

        if os.path.isfile(logfile):
            print("Logfile {} exists. Exiting...".format(logfile))
            sys.exit(1)

        _fileh = logging.FileHandler(logfile)
        _fileh.setFormatter(self.FORMAT)
        _fileh.setLevel(logging.INFO)
        self.LOGGER.addHandler(_fileh)


class TimerMemory:
    def __init__(
        self,
        tm_logger,
        msg,
        scope="",
        interval=0.01,
        timestamps=False,
        include_children=False,
        max_usage=False,
        backend=None,
    ):
        self.tm_logger = tm_logger
        self.msg = msg
        self.scope = msg if scope == "" else scope
        self.child_conn, self.parent_conn = Pipe()
        self.backend = choose_backend(backend)
        self.interval = interval
        self.timestamps = timestamps
        self.include_children = include_children
        self.max_usage = max_usage

    def __enter__(self):
        self.t1 = timer()
        p = MemTimer(
            os.getpid(),
            self.interval,
            self.child_conn,
            self.backend,
            timestamps=self.timestamps,
            max_usage=self.max_usage,
            include_children=self.include_children,
        )
        p.start()
        self.parent_conn.recv()  # wait until we start getting memory
        return self

    def __exit__(self, *args):
        self.t2 = timer()
        res = self.t2 - self.t1
        if self.tm_logger is not None:
            self.tm_logger.LOGGER.info(self.msg + ": {}".format(res))
        self.parent_conn.send(0)  # finish timing
        ret = self.parent_conn.recv()
        # n_measurements = self.parent_conn.recv()
        # LOGGER.info('Memory usage ({}): min: {}, max: {}, peak increase: {}'.format(self.scope, min(ret), max(ret), max(ret) - min(ret)))
        if self.tm_logger is not None:
            self.tm_logger.LOGGER.info(
                "      Memory usage {} (peak increase): {}".format(
                    self.scope, max(ret) - min(ret)
                )
            )
            self.tm_logger.memory.append(max(ret) - min(ret))
            self.tm_logger.timings.append(res)


class TMLoggerICNN:
    def __init__(self, logfile, overwrite):
        self.timings = {}
        self.memory = {}
        # LOGGER
        self.FORMAT = logging.Formatter("ICNN - %(levelname)s - %(message)s")
        logging.root.setLevel(logging.NOTSET)
        self.LOGGER = logging.getLogger()
        if overwrite and os.path.exists(logfile):
            os.remove(logfile)

        if os.path.isfile(logfile):
            print("Logfile {} exists. Exiting...".format(logfile))
            sys.exit(1)

        _fileh = logging.FileHandler(logfile)
        _fileh.setFormatter(self.FORMAT)
        _fileh.setLevel(logging.INFO)
        self.LOGGER.addHandler(_fileh)


class TimerMemoryICNN:
    def __init__(
        self,
        tm_logger,
        epoch,
        client,
        tag,
        msg,
        scope="",
        interval=0.01,
        timestamps=False,
        include_children=False,
        max_usage=False,
        backend=None,
    ):
        self.tm_logger = tm_logger
        self.msg = msg
        self.scope = msg if scope == "" else scope
        self.child_conn, self.parent_conn = Pipe()
        self.backend = choose_backend(backend)
        self.interval = interval
        self.timestamps = timestamps
        self.include_children = include_children
        self.max_usage = max_usage
        self.tag = tag
        self.epoch = epoch
        self.client = client

    def __enter__(self):
        self.t1 = timer()
        p = MemTimer(
            os.getpid(),
            self.interval,
            self.child_conn,
            self.backend,
            timestamps=self.timestamps,
            max_usage=self.max_usage,
            include_children=self.include_children,
        )
        p.start()
        self.parent_conn.recv()  # wait until we start getting memory
        return self
        # pass

    def __exit__(self, *args):
        self.t2 = timer()
        res = self.t2 - self.t1
        if self.tm_logger is not None:
            self.tm_logger.LOGGER.info(self.msg + ": {}".format(res))
        self.parent_conn.send(0)  # finish timing
        ret = self.parent_conn.recv()
        # n_measurements = self.parent_conn.recv()
        # LOGGER.info('Memory usage ({}): min: {}, max: {}, peak increase: {}'.format(self.scope, min(ret), max(ret), max(ret) - min(ret)))
        if self.tm_logger is not None:
            self.tm_logger.LOGGER.info(
                "      Memory usage {} (peak increase): {}".format(
                    self.scope, max(ret) - min(ret)
                )
            )
            if (
                self.epoch in self.tm_logger.memory.keys()
                and self.epoch in self.tm_logger.timings.keys()
            ):
                if self.client in self.tm_logger.memory[self.epoch].keys():
                    if (
                        self.tag + "_m"
                        in self.tm_logger.memory[self.epoch][self.client].keys()
                        or self.tag + "_t"
                        in self.tm_logger.timings[self.epoch][self.client].keys()
                    ):
                        assert (
                            0
                        ), "Tag already used: {} ! Logging requires unique tags!".format(
                            self.tag
                        )
                    else:
                        self.tm_logger.memory[self.epoch][self.client][
                            self.tag + "_m"
                        ] = max(ret) - min(ret)
                        self.tm_logger.timings[self.epoch][self.client][
                            self.tag + "_t"
                        ] = res
                else:
                    self.tm_logger.memory[self.epoch][self.client] = {}
                    self.tm_logger.timings[self.epoch][self.client] = {}
                    self.tm_logger.memory[self.epoch][self.client][
                        self.tag + "_m"
                    ] = max(ret) - min(ret)
                    self.tm_logger.timings[self.epoch][self.client][
                        self.tag + "_t"
                    ] = res
            else:
                self.tm_logger.memory[self.epoch] = {}
                self.tm_logger.timings[self.epoch] = {}
                self.tm_logger.memory[self.epoch][self.client] = {}
                self.tm_logger.timings[self.epoch][self.client] = {}
                self.tm_logger.memory[self.epoch][self.client][self.tag + "_m"] = max(
                    ret
                ) - min(ret)
                self.tm_logger.timings[self.epoch][self.client][self.tag + "_t"] = res

        # pass
