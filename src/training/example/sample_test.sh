#!/bin/bash

# The copyright in this software is being made available under the BSD
# License, included below. This software may be subject to other third party
# and contributor rights, including patent rights, and no such rights are
# granted under this license.
#
# Copyright (c) 2010-2022, ITU/ISO/IEC
# All rights reserved.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#
#  * Redistributions of source code must retain the above copyright notice,
#    this list of conditions and the following disclaimer.
#  * Redistributions in binary form must reproduce the above copyright notice,
#    this list of conditions and the following disclaimer in the documentation
#    and/or other materials provided with the distribution.
#  * Neither the name of the ITU/ISO/IEC nor the names of its contributors may
#    be used to endorse or promote products derived from this software without
#    specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS
# BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
# CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
# SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
# INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
# CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
# ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
# THE POSSIBILITY OF SUCH DAMAGE.


# assume these directories contain bitstream and encoding logs
# for encoding, it assumes that --Verbosity=6 has been used during encoding and that the encoding logs are put in a file.
LISTDIR_BS="bs/BVI bs/UVG bs/DIV2K";

DEC=bin/DecoderAppStatic;
CREATE_DB=training/tools/concatenate_dataset.py;
LOG_EXT="log";
EXAMPLE=training/example/create_unified_dataset.py;
DISPLAYPATCH=training/example/display_patches_dataset.py;
DB_DIR=db; # put all files in the same directory, assume no name clash
mkdir -p $DB_DIR;
GENERATE_TYPE=$(($(date +%s%N)%2))

# example of encoding:
# cd bs/BVI
# for all file in BVI
#   EncoderAppStatic --Verbosity=6 -i $file ... > file.log
# done

for D in $LISTDIR_BS; do
 echo "Process $D bistream";
 for F in ${D}/*.bin; do
  BN=$(basename ${F});
  BN2=${BN/.bin/}; # extract suitable name for each dataset
  $DEC -b $F --DumpBasename=${DB_DIR}/${BN2};
 done
done

echo "Process 1 dataset";
python3 ${CREATE_DB} --input_dir_json db --output_json pre_db.json

echo "Consolidate with encoder info";
python3 ${CREATE_DB} --input_dir_encoder ${LISTDIR_BS} --input_json pre_db.json --output_json db.json --log_extension ${LOG_EXT}

echo "Generate a binary dataset using luma info"
python3 $EXAMPLE --input_json db.json --output_file patches_luma.bin --nb_patches 4  --components "org_Y,pred_Y,rec_before_dbf_Y,bs_Y,partition_cu_average_Y,qp_slice,qp_base" --border_size 8 --generate_type $GENERATE_TYPE

echo "Display the result"
python3 $DISPLAYPATCH patches_luma.bin.json 

echo "Generate a binary dataset using chroma info"
python3 $EXAMPLE --input_json db.json --output_file patches_chroma.bin --nb_patches 4  --components "org_U,org_V,pred_U,pred_V,rec_before_dbf_U,rec_before_dbf_V,bs_U,bs_V,partition_cu_average_U,partition_cu_average_V" --border_size 8 --generate_type $GENERATE_TYPE

echo "Display the result"
python3 $DISPLAYPATCH patches_chroma.bin.json 

