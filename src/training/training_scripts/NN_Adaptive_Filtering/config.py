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

import sys

assert sys.version_info >= (3, 6)


# def PUT_SYNTAX(): return False
def PUT_SYNTAX():
    return True


# def ROW_SKIP(): return False
def ROW_SKIP():
    return True


# def TEMPORAL_CONTEXT(): return False
def TEMPORAL_CONTEXT():
    return True


# def OPT_QP(): return False
def OPT_QP():
    return True


# def SPARSE(): return False
def SPARSE():
    return True


# Use center PUT for temporal contexts in UC14A
def UC14A_CENTER_PUT():
    return False


# def UC14A_CENTER_PUT(): return True


# stochastic binary / ternary quantization
# def SBT(): return False
def SBT():
    return True


print("Config:")
print("  PUT_SYNTAX:           ", str(PUT_SYNTAX()))
print("  ROW_SKIP:             ", str(ROW_SKIP()))
print("  TEMPORAL_CONTEXT:     ", str(TEMPORAL_CONTEXT()))
print("  OPT_QP:               ", str(OPT_QP()))
print("  SPARSE:               ", str(SPARSE()))
print("  UC14A_CENTER_PUT:     ", str(UC14A_CENTER_PUT()))
print("  SBT:                  ", str(SBT()))

# check tool requirements
if TEMPORAL_CONTEXT():
    assert PUT_SYNTAX()

if UC14A_CENTER_PUT():
    assert PUT_SYNTAX()
    assert TEMPORAL_CONTEXT()
