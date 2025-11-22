#!/bin/bash

ENC="./bin/EncoderAppStatic";
DEC="./bin/DecoderAppStatic";
CFG="../codec/encoder_intra_vtm.cfg";
ENCDIR="../stage1/encdec/enc_valid";
DECDIR="../stage1/encdec/dec_valid";
CFGDIR="../stage1/encdec/cfg_valid";
DUMPDIR="../stage1/encdec/dump_valid";
OPTENC="--ScalingRatioHor=2 --ScalingRatioVer=2 --FractionNumFrames=1 --UpscaledOutput=2 --RPR=0";
OPTDEC="--UpscaledOutput=2";
YUVDIR="../DIV2K/yuv";

if [ $# != 1 ]; then
 echo '[ERROR] need a index of the sequence to encode/decode in [0,1000['
 exit
fi

if (( $1 == 0 )); then
 if [ ! -f ${ENCDIR}/0801_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP19.bin $OPTENC > ${ENCDIR}/0801_QP19.log
    echo "[INFO] 0801_QP19 encoded"
    rm -f ${DECDIR}/0801_QP19.log; # force decode
 else
    echo "[CACHED] 0801_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP19.log ]; then
    if [ -f ${ENCDIR}/0801_QP19.bin -a -f ${ENCDIR}/0801_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP19.log; then
        $DEC -b ${ENCDIR}/0801_QP19.bin --DumpBasename=${DUMPDIR}/0801_QP19 $OPTDEC  > ${DECDIR}/0801_QP19.log
        echo "[INFO] 0801_QP19 decoded"
      else
        echo "[INFO] 0801_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP19 already decoded";
 fi
fi

if (( $1 == 1 )); then
 if [ ! -f ${ENCDIR}/0801_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP22.bin $OPTENC > ${ENCDIR}/0801_QP22.log
    echo "[INFO] 0801_QP22 encoded"
    rm -f ${DECDIR}/0801_QP22.log; # force decode
 else
    echo "[CACHED] 0801_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP22.log ]; then
    if [ -f ${ENCDIR}/0801_QP22.bin -a -f ${ENCDIR}/0801_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP22.log; then
        $DEC -b ${ENCDIR}/0801_QP22.bin --DumpBasename=${DUMPDIR}/0801_QP22 $OPTDEC  > ${DECDIR}/0801_QP22.log
        echo "[INFO] 0801_QP22 decoded"
      else
        echo "[INFO] 0801_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP22 already decoded";
 fi
fi

if (( $1 == 2 )); then
 if [ ! -f ${ENCDIR}/0801_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP24.bin $OPTENC > ${ENCDIR}/0801_QP24.log
    echo "[INFO] 0801_QP24 encoded"
    rm -f ${DECDIR}/0801_QP24.log; # force decode
 else
    echo "[CACHED] 0801_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP24.log ]; then
    if [ -f ${ENCDIR}/0801_QP24.bin -a -f ${ENCDIR}/0801_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP24.log; then
        $DEC -b ${ENCDIR}/0801_QP24.bin --DumpBasename=${DUMPDIR}/0801_QP24 $OPTDEC  > ${DECDIR}/0801_QP24.log
        echo "[INFO] 0801_QP24 decoded"
      else
        echo "[INFO] 0801_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP24 already decoded";
 fi
fi

if (( $1 == 3 )); then
 if [ ! -f ${ENCDIR}/0801_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP27.bin $OPTENC > ${ENCDIR}/0801_QP27.log
    echo "[INFO] 0801_QP27 encoded"
    rm -f ${DECDIR}/0801_QP27.log; # force decode
 else
    echo "[CACHED] 0801_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP27.log ]; then
    if [ -f ${ENCDIR}/0801_QP27.bin -a -f ${ENCDIR}/0801_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP27.log; then
        $DEC -b ${ENCDIR}/0801_QP27.bin --DumpBasename=${DUMPDIR}/0801_QP27 $OPTDEC  > ${DECDIR}/0801_QP27.log
        echo "[INFO] 0801_QP27 decoded"
      else
        echo "[INFO] 0801_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP27 already decoded";
 fi
fi

if (( $1 == 4 )); then
 if [ ! -f ${ENCDIR}/0801_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP29.bin $OPTENC > ${ENCDIR}/0801_QP29.log
    echo "[INFO] 0801_QP29 encoded"
    rm -f ${DECDIR}/0801_QP29.log; # force decode
 else
    echo "[CACHED] 0801_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP29.log ]; then
    if [ -f ${ENCDIR}/0801_QP29.bin -a -f ${ENCDIR}/0801_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP29.log; then
        $DEC -b ${ENCDIR}/0801_QP29.bin --DumpBasename=${DUMPDIR}/0801_QP29 $OPTDEC  > ${DECDIR}/0801_QP29.log
        echo "[INFO] 0801_QP29 decoded"
      else
        echo "[INFO] 0801_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP29 already decoded";
 fi
fi

if (( $1 == 5 )); then
 if [ ! -f ${ENCDIR}/0801_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP32.bin $OPTENC > ${ENCDIR}/0801_QP32.log
    echo "[INFO] 0801_QP32 encoded"
    rm -f ${DECDIR}/0801_QP32.log; # force decode
 else
    echo "[CACHED] 0801_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP32.log ]; then
    if [ -f ${ENCDIR}/0801_QP32.bin -a -f ${ENCDIR}/0801_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP32.log; then
        $DEC -b ${ENCDIR}/0801_QP32.bin --DumpBasename=${DUMPDIR}/0801_QP32 $OPTDEC  > ${DECDIR}/0801_QP32.log
        echo "[INFO] 0801_QP32 decoded"
      else
        echo "[INFO] 0801_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP32 already decoded";
 fi
fi

if (( $1 == 6 )); then
 if [ ! -f ${ENCDIR}/0801_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP34.bin $OPTENC > ${ENCDIR}/0801_QP34.log
    echo "[INFO] 0801_QP34 encoded"
    rm -f ${DECDIR}/0801_QP34.log; # force decode
 else
    echo "[CACHED] 0801_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP34.log ]; then
    if [ -f ${ENCDIR}/0801_QP34.bin -a -f ${ENCDIR}/0801_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP34.log; then
        $DEC -b ${ENCDIR}/0801_QP34.bin --DumpBasename=${DUMPDIR}/0801_QP34 $OPTDEC  > ${DECDIR}/0801_QP34.log
        echo "[INFO] 0801_QP34 decoded"
      else
        echo "[INFO] 0801_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP34 already decoded";
 fi
fi

if (( $1 == 7 )); then
 if [ ! -f ${ENCDIR}/0801_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP37.bin $OPTENC > ${ENCDIR}/0801_QP37.log
    echo "[INFO] 0801_QP37 encoded"
    rm -f ${DECDIR}/0801_QP37.log; # force decode
 else
    echo "[CACHED] 0801_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP37.log ]; then
    if [ -f ${ENCDIR}/0801_QP37.bin -a -f ${ENCDIR}/0801_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP37.log; then
        $DEC -b ${ENCDIR}/0801_QP37.bin --DumpBasename=${DUMPDIR}/0801_QP37 $OPTDEC  > ${DECDIR}/0801_QP37.log
        echo "[INFO] 0801_QP37 decoded"
      else
        echo "[INFO] 0801_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP37 already decoded";
 fi
fi

if (( $1 == 8 )); then
 if [ ! -f ${ENCDIR}/0801_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP39.bin $OPTENC > ${ENCDIR}/0801_QP39.log
    echo "[INFO] 0801_QP39 encoded"
    rm -f ${DECDIR}/0801_QP39.log; # force decode
 else
    echo "[CACHED] 0801_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP39.log ]; then
    if [ -f ${ENCDIR}/0801_QP39.bin -a -f ${ENCDIR}/0801_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP39.log; then
        $DEC -b ${ENCDIR}/0801_QP39.bin --DumpBasename=${DUMPDIR}/0801_QP39 $OPTDEC  > ${DECDIR}/0801_QP39.log
        echo "[INFO] 0801_QP39 decoded"
      else
        echo "[INFO] 0801_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP39 already decoded";
 fi
fi

if (( $1 == 9 )); then
 if [ ! -f ${ENCDIR}/0801_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0801.cfg -i ${YUVDIR}/0801.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0801_QP42.bin $OPTENC > ${ENCDIR}/0801_QP42.log
    echo "[INFO] 0801_QP42 encoded"
    rm -f ${DECDIR}/0801_QP42.log; # force decode
 else
    echo "[CACHED] 0801_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0801_QP42.log ]; then
    if [ -f ${ENCDIR}/0801_QP42.bin -a -f ${ENCDIR}/0801_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0801_QP42.log; then
        $DEC -b ${ENCDIR}/0801_QP42.bin --DumpBasename=${DUMPDIR}/0801_QP42 $OPTDEC  > ${DECDIR}/0801_QP42.log
        echo "[INFO] 0801_QP42 decoded"
      else
        echo "[INFO] 0801_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0801_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0801_QP42 already decoded";
 fi
fi

if (( $1 == 10 )); then
 if [ ! -f ${ENCDIR}/0802_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP19.bin $OPTENC > ${ENCDIR}/0802_QP19.log
    echo "[INFO] 0802_QP19 encoded"
    rm -f ${DECDIR}/0802_QP19.log; # force decode
 else
    echo "[CACHED] 0802_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP19.log ]; then
    if [ -f ${ENCDIR}/0802_QP19.bin -a -f ${ENCDIR}/0802_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP19.log; then
        $DEC -b ${ENCDIR}/0802_QP19.bin --DumpBasename=${DUMPDIR}/0802_QP19 $OPTDEC  > ${DECDIR}/0802_QP19.log
        echo "[INFO] 0802_QP19 decoded"
      else
        echo "[INFO] 0802_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP19 already decoded";
 fi
fi

if (( $1 == 11 )); then
 if [ ! -f ${ENCDIR}/0802_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP22.bin $OPTENC > ${ENCDIR}/0802_QP22.log
    echo "[INFO] 0802_QP22 encoded"
    rm -f ${DECDIR}/0802_QP22.log; # force decode
 else
    echo "[CACHED] 0802_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP22.log ]; then
    if [ -f ${ENCDIR}/0802_QP22.bin -a -f ${ENCDIR}/0802_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP22.log; then
        $DEC -b ${ENCDIR}/0802_QP22.bin --DumpBasename=${DUMPDIR}/0802_QP22 $OPTDEC  > ${DECDIR}/0802_QP22.log
        echo "[INFO] 0802_QP22 decoded"
      else
        echo "[INFO] 0802_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP22 already decoded";
 fi
fi

if (( $1 == 12 )); then
 if [ ! -f ${ENCDIR}/0802_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP24.bin $OPTENC > ${ENCDIR}/0802_QP24.log
    echo "[INFO] 0802_QP24 encoded"
    rm -f ${DECDIR}/0802_QP24.log; # force decode
 else
    echo "[CACHED] 0802_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP24.log ]; then
    if [ -f ${ENCDIR}/0802_QP24.bin -a -f ${ENCDIR}/0802_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP24.log; then
        $DEC -b ${ENCDIR}/0802_QP24.bin --DumpBasename=${DUMPDIR}/0802_QP24 $OPTDEC  > ${DECDIR}/0802_QP24.log
        echo "[INFO] 0802_QP24 decoded"
      else
        echo "[INFO] 0802_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP24 already decoded";
 fi
fi

if (( $1 == 13 )); then
 if [ ! -f ${ENCDIR}/0802_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP27.bin $OPTENC > ${ENCDIR}/0802_QP27.log
    echo "[INFO] 0802_QP27 encoded"
    rm -f ${DECDIR}/0802_QP27.log; # force decode
 else
    echo "[CACHED] 0802_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP27.log ]; then
    if [ -f ${ENCDIR}/0802_QP27.bin -a -f ${ENCDIR}/0802_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP27.log; then
        $DEC -b ${ENCDIR}/0802_QP27.bin --DumpBasename=${DUMPDIR}/0802_QP27 $OPTDEC  > ${DECDIR}/0802_QP27.log
        echo "[INFO] 0802_QP27 decoded"
      else
        echo "[INFO] 0802_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP27 already decoded";
 fi
fi

if (( $1 == 14 )); then
 if [ ! -f ${ENCDIR}/0802_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP29.bin $OPTENC > ${ENCDIR}/0802_QP29.log
    echo "[INFO] 0802_QP29 encoded"
    rm -f ${DECDIR}/0802_QP29.log; # force decode
 else
    echo "[CACHED] 0802_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP29.log ]; then
    if [ -f ${ENCDIR}/0802_QP29.bin -a -f ${ENCDIR}/0802_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP29.log; then
        $DEC -b ${ENCDIR}/0802_QP29.bin --DumpBasename=${DUMPDIR}/0802_QP29 $OPTDEC  > ${DECDIR}/0802_QP29.log
        echo "[INFO] 0802_QP29 decoded"
      else
        echo "[INFO] 0802_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP29 already decoded";
 fi
fi

if (( $1 == 15 )); then
 if [ ! -f ${ENCDIR}/0802_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP32.bin $OPTENC > ${ENCDIR}/0802_QP32.log
    echo "[INFO] 0802_QP32 encoded"
    rm -f ${DECDIR}/0802_QP32.log; # force decode
 else
    echo "[CACHED] 0802_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP32.log ]; then
    if [ -f ${ENCDIR}/0802_QP32.bin -a -f ${ENCDIR}/0802_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP32.log; then
        $DEC -b ${ENCDIR}/0802_QP32.bin --DumpBasename=${DUMPDIR}/0802_QP32 $OPTDEC  > ${DECDIR}/0802_QP32.log
        echo "[INFO] 0802_QP32 decoded"
      else
        echo "[INFO] 0802_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP32 already decoded";
 fi
fi

if (( $1 == 16 )); then
 if [ ! -f ${ENCDIR}/0802_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP34.bin $OPTENC > ${ENCDIR}/0802_QP34.log
    echo "[INFO] 0802_QP34 encoded"
    rm -f ${DECDIR}/0802_QP34.log; # force decode
 else
    echo "[CACHED] 0802_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP34.log ]; then
    if [ -f ${ENCDIR}/0802_QP34.bin -a -f ${ENCDIR}/0802_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP34.log; then
        $DEC -b ${ENCDIR}/0802_QP34.bin --DumpBasename=${DUMPDIR}/0802_QP34 $OPTDEC  > ${DECDIR}/0802_QP34.log
        echo "[INFO] 0802_QP34 decoded"
      else
        echo "[INFO] 0802_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP34 already decoded";
 fi
fi

if (( $1 == 17 )); then
 if [ ! -f ${ENCDIR}/0802_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP37.bin $OPTENC > ${ENCDIR}/0802_QP37.log
    echo "[INFO] 0802_QP37 encoded"
    rm -f ${DECDIR}/0802_QP37.log; # force decode
 else
    echo "[CACHED] 0802_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP37.log ]; then
    if [ -f ${ENCDIR}/0802_QP37.bin -a -f ${ENCDIR}/0802_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP37.log; then
        $DEC -b ${ENCDIR}/0802_QP37.bin --DumpBasename=${DUMPDIR}/0802_QP37 $OPTDEC  > ${DECDIR}/0802_QP37.log
        echo "[INFO] 0802_QP37 decoded"
      else
        echo "[INFO] 0802_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP37 already decoded";
 fi
fi

if (( $1 == 18 )); then
 if [ ! -f ${ENCDIR}/0802_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP39.bin $OPTENC > ${ENCDIR}/0802_QP39.log
    echo "[INFO] 0802_QP39 encoded"
    rm -f ${DECDIR}/0802_QP39.log; # force decode
 else
    echo "[CACHED] 0802_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP39.log ]; then
    if [ -f ${ENCDIR}/0802_QP39.bin -a -f ${ENCDIR}/0802_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP39.log; then
        $DEC -b ${ENCDIR}/0802_QP39.bin --DumpBasename=${DUMPDIR}/0802_QP39 $OPTDEC  > ${DECDIR}/0802_QP39.log
        echo "[INFO] 0802_QP39 decoded"
      else
        echo "[INFO] 0802_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP39 already decoded";
 fi
fi

if (( $1 == 19 )); then
 if [ ! -f ${ENCDIR}/0802_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0802.cfg -i ${YUVDIR}/0802.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0802_QP42.bin $OPTENC > ${ENCDIR}/0802_QP42.log
    echo "[INFO] 0802_QP42 encoded"
    rm -f ${DECDIR}/0802_QP42.log; # force decode
 else
    echo "[CACHED] 0802_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0802_QP42.log ]; then
    if [ -f ${ENCDIR}/0802_QP42.bin -a -f ${ENCDIR}/0802_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0802_QP42.log; then
        $DEC -b ${ENCDIR}/0802_QP42.bin --DumpBasename=${DUMPDIR}/0802_QP42 $OPTDEC  > ${DECDIR}/0802_QP42.log
        echo "[INFO] 0802_QP42 decoded"
      else
        echo "[INFO] 0802_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0802_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0802_QP42 already decoded";
 fi
fi

if (( $1 == 20 )); then
 if [ ! -f ${ENCDIR}/0803_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP19.bin $OPTENC > ${ENCDIR}/0803_QP19.log
    echo "[INFO] 0803_QP19 encoded"
    rm -f ${DECDIR}/0803_QP19.log; # force decode
 else
    echo "[CACHED] 0803_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP19.log ]; then
    if [ -f ${ENCDIR}/0803_QP19.bin -a -f ${ENCDIR}/0803_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP19.log; then
        $DEC -b ${ENCDIR}/0803_QP19.bin --DumpBasename=${DUMPDIR}/0803_QP19 $OPTDEC  > ${DECDIR}/0803_QP19.log
        echo "[INFO] 0803_QP19 decoded"
      else
        echo "[INFO] 0803_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP19 already decoded";
 fi
fi

if (( $1 == 21 )); then
 if [ ! -f ${ENCDIR}/0803_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP22.bin $OPTENC > ${ENCDIR}/0803_QP22.log
    echo "[INFO] 0803_QP22 encoded"
    rm -f ${DECDIR}/0803_QP22.log; # force decode
 else
    echo "[CACHED] 0803_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP22.log ]; then
    if [ -f ${ENCDIR}/0803_QP22.bin -a -f ${ENCDIR}/0803_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP22.log; then
        $DEC -b ${ENCDIR}/0803_QP22.bin --DumpBasename=${DUMPDIR}/0803_QP22 $OPTDEC  > ${DECDIR}/0803_QP22.log
        echo "[INFO] 0803_QP22 decoded"
      else
        echo "[INFO] 0803_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP22 already decoded";
 fi
fi

if (( $1 == 22 )); then
 if [ ! -f ${ENCDIR}/0803_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP24.bin $OPTENC > ${ENCDIR}/0803_QP24.log
    echo "[INFO] 0803_QP24 encoded"
    rm -f ${DECDIR}/0803_QP24.log; # force decode
 else
    echo "[CACHED] 0803_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP24.log ]; then
    if [ -f ${ENCDIR}/0803_QP24.bin -a -f ${ENCDIR}/0803_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP24.log; then
        $DEC -b ${ENCDIR}/0803_QP24.bin --DumpBasename=${DUMPDIR}/0803_QP24 $OPTDEC  > ${DECDIR}/0803_QP24.log
        echo "[INFO] 0803_QP24 decoded"
      else
        echo "[INFO] 0803_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP24 already decoded";
 fi
fi

if (( $1 == 23 )); then
 if [ ! -f ${ENCDIR}/0803_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP27.bin $OPTENC > ${ENCDIR}/0803_QP27.log
    echo "[INFO] 0803_QP27 encoded"
    rm -f ${DECDIR}/0803_QP27.log; # force decode
 else
    echo "[CACHED] 0803_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP27.log ]; then
    if [ -f ${ENCDIR}/0803_QP27.bin -a -f ${ENCDIR}/0803_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP27.log; then
        $DEC -b ${ENCDIR}/0803_QP27.bin --DumpBasename=${DUMPDIR}/0803_QP27 $OPTDEC  > ${DECDIR}/0803_QP27.log
        echo "[INFO] 0803_QP27 decoded"
      else
        echo "[INFO] 0803_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP27 already decoded";
 fi
fi

if (( $1 == 24 )); then
 if [ ! -f ${ENCDIR}/0803_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP29.bin $OPTENC > ${ENCDIR}/0803_QP29.log
    echo "[INFO] 0803_QP29 encoded"
    rm -f ${DECDIR}/0803_QP29.log; # force decode
 else
    echo "[CACHED] 0803_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP29.log ]; then
    if [ -f ${ENCDIR}/0803_QP29.bin -a -f ${ENCDIR}/0803_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP29.log; then
        $DEC -b ${ENCDIR}/0803_QP29.bin --DumpBasename=${DUMPDIR}/0803_QP29 $OPTDEC  > ${DECDIR}/0803_QP29.log
        echo "[INFO] 0803_QP29 decoded"
      else
        echo "[INFO] 0803_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP29 already decoded";
 fi
fi

if (( $1 == 25 )); then
 if [ ! -f ${ENCDIR}/0803_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP32.bin $OPTENC > ${ENCDIR}/0803_QP32.log
    echo "[INFO] 0803_QP32 encoded"
    rm -f ${DECDIR}/0803_QP32.log; # force decode
 else
    echo "[CACHED] 0803_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP32.log ]; then
    if [ -f ${ENCDIR}/0803_QP32.bin -a -f ${ENCDIR}/0803_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP32.log; then
        $DEC -b ${ENCDIR}/0803_QP32.bin --DumpBasename=${DUMPDIR}/0803_QP32 $OPTDEC  > ${DECDIR}/0803_QP32.log
        echo "[INFO] 0803_QP32 decoded"
      else
        echo "[INFO] 0803_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP32 already decoded";
 fi
fi

if (( $1 == 26 )); then
 if [ ! -f ${ENCDIR}/0803_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP34.bin $OPTENC > ${ENCDIR}/0803_QP34.log
    echo "[INFO] 0803_QP34 encoded"
    rm -f ${DECDIR}/0803_QP34.log; # force decode
 else
    echo "[CACHED] 0803_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP34.log ]; then
    if [ -f ${ENCDIR}/0803_QP34.bin -a -f ${ENCDIR}/0803_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP34.log; then
        $DEC -b ${ENCDIR}/0803_QP34.bin --DumpBasename=${DUMPDIR}/0803_QP34 $OPTDEC  > ${DECDIR}/0803_QP34.log
        echo "[INFO] 0803_QP34 decoded"
      else
        echo "[INFO] 0803_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP34 already decoded";
 fi
fi

if (( $1 == 27 )); then
 if [ ! -f ${ENCDIR}/0803_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP37.bin $OPTENC > ${ENCDIR}/0803_QP37.log
    echo "[INFO] 0803_QP37 encoded"
    rm -f ${DECDIR}/0803_QP37.log; # force decode
 else
    echo "[CACHED] 0803_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP37.log ]; then
    if [ -f ${ENCDIR}/0803_QP37.bin -a -f ${ENCDIR}/0803_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP37.log; then
        $DEC -b ${ENCDIR}/0803_QP37.bin --DumpBasename=${DUMPDIR}/0803_QP37 $OPTDEC  > ${DECDIR}/0803_QP37.log
        echo "[INFO] 0803_QP37 decoded"
      else
        echo "[INFO] 0803_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP37 already decoded";
 fi
fi

if (( $1 == 28 )); then
 if [ ! -f ${ENCDIR}/0803_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP39.bin $OPTENC > ${ENCDIR}/0803_QP39.log
    echo "[INFO] 0803_QP39 encoded"
    rm -f ${DECDIR}/0803_QP39.log; # force decode
 else
    echo "[CACHED] 0803_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP39.log ]; then
    if [ -f ${ENCDIR}/0803_QP39.bin -a -f ${ENCDIR}/0803_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP39.log; then
        $DEC -b ${ENCDIR}/0803_QP39.bin --DumpBasename=${DUMPDIR}/0803_QP39 $OPTDEC  > ${DECDIR}/0803_QP39.log
        echo "[INFO] 0803_QP39 decoded"
      else
        echo "[INFO] 0803_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP39 already decoded";
 fi
fi

if (( $1 == 29 )); then
 if [ ! -f ${ENCDIR}/0803_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0803.cfg -i ${YUVDIR}/0803.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0803_QP42.bin $OPTENC > ${ENCDIR}/0803_QP42.log
    echo "[INFO] 0803_QP42 encoded"
    rm -f ${DECDIR}/0803_QP42.log; # force decode
 else
    echo "[CACHED] 0803_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0803_QP42.log ]; then
    if [ -f ${ENCDIR}/0803_QP42.bin -a -f ${ENCDIR}/0803_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0803_QP42.log; then
        $DEC -b ${ENCDIR}/0803_QP42.bin --DumpBasename=${DUMPDIR}/0803_QP42 $OPTDEC  > ${DECDIR}/0803_QP42.log
        echo "[INFO] 0803_QP42 decoded"
      else
        echo "[INFO] 0803_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0803_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0803_QP42 already decoded";
 fi
fi

if (( $1 == 30 )); then
 if [ ! -f ${ENCDIR}/0804_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP19.bin $OPTENC > ${ENCDIR}/0804_QP19.log
    echo "[INFO] 0804_QP19 encoded"
    rm -f ${DECDIR}/0804_QP19.log; # force decode
 else
    echo "[CACHED] 0804_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP19.log ]; then
    if [ -f ${ENCDIR}/0804_QP19.bin -a -f ${ENCDIR}/0804_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP19.log; then
        $DEC -b ${ENCDIR}/0804_QP19.bin --DumpBasename=${DUMPDIR}/0804_QP19 $OPTDEC  > ${DECDIR}/0804_QP19.log
        echo "[INFO] 0804_QP19 decoded"
      else
        echo "[INFO] 0804_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP19 already decoded";
 fi
fi

if (( $1 == 31 )); then
 if [ ! -f ${ENCDIR}/0804_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP22.bin $OPTENC > ${ENCDIR}/0804_QP22.log
    echo "[INFO] 0804_QP22 encoded"
    rm -f ${DECDIR}/0804_QP22.log; # force decode
 else
    echo "[CACHED] 0804_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP22.log ]; then
    if [ -f ${ENCDIR}/0804_QP22.bin -a -f ${ENCDIR}/0804_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP22.log; then
        $DEC -b ${ENCDIR}/0804_QP22.bin --DumpBasename=${DUMPDIR}/0804_QP22 $OPTDEC  > ${DECDIR}/0804_QP22.log
        echo "[INFO] 0804_QP22 decoded"
      else
        echo "[INFO] 0804_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP22 already decoded";
 fi
fi

if (( $1 == 32 )); then
 if [ ! -f ${ENCDIR}/0804_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP24.bin $OPTENC > ${ENCDIR}/0804_QP24.log
    echo "[INFO] 0804_QP24 encoded"
    rm -f ${DECDIR}/0804_QP24.log; # force decode
 else
    echo "[CACHED] 0804_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP24.log ]; then
    if [ -f ${ENCDIR}/0804_QP24.bin -a -f ${ENCDIR}/0804_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP24.log; then
        $DEC -b ${ENCDIR}/0804_QP24.bin --DumpBasename=${DUMPDIR}/0804_QP24 $OPTDEC  > ${DECDIR}/0804_QP24.log
        echo "[INFO] 0804_QP24 decoded"
      else
        echo "[INFO] 0804_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP24 already decoded";
 fi
fi

if (( $1 == 33 )); then
 if [ ! -f ${ENCDIR}/0804_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP27.bin $OPTENC > ${ENCDIR}/0804_QP27.log
    echo "[INFO] 0804_QP27 encoded"
    rm -f ${DECDIR}/0804_QP27.log; # force decode
 else
    echo "[CACHED] 0804_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP27.log ]; then
    if [ -f ${ENCDIR}/0804_QP27.bin -a -f ${ENCDIR}/0804_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP27.log; then
        $DEC -b ${ENCDIR}/0804_QP27.bin --DumpBasename=${DUMPDIR}/0804_QP27 $OPTDEC  > ${DECDIR}/0804_QP27.log
        echo "[INFO] 0804_QP27 decoded"
      else
        echo "[INFO] 0804_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP27 already decoded";
 fi
fi

if (( $1 == 34 )); then
 if [ ! -f ${ENCDIR}/0804_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP29.bin $OPTENC > ${ENCDIR}/0804_QP29.log
    echo "[INFO] 0804_QP29 encoded"
    rm -f ${DECDIR}/0804_QP29.log; # force decode
 else
    echo "[CACHED] 0804_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP29.log ]; then
    if [ -f ${ENCDIR}/0804_QP29.bin -a -f ${ENCDIR}/0804_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP29.log; then
        $DEC -b ${ENCDIR}/0804_QP29.bin --DumpBasename=${DUMPDIR}/0804_QP29 $OPTDEC  > ${DECDIR}/0804_QP29.log
        echo "[INFO] 0804_QP29 decoded"
      else
        echo "[INFO] 0804_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP29 already decoded";
 fi
fi

if (( $1 == 35 )); then
 if [ ! -f ${ENCDIR}/0804_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP32.bin $OPTENC > ${ENCDIR}/0804_QP32.log
    echo "[INFO] 0804_QP32 encoded"
    rm -f ${DECDIR}/0804_QP32.log; # force decode
 else
    echo "[CACHED] 0804_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP32.log ]; then
    if [ -f ${ENCDIR}/0804_QP32.bin -a -f ${ENCDIR}/0804_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP32.log; then
        $DEC -b ${ENCDIR}/0804_QP32.bin --DumpBasename=${DUMPDIR}/0804_QP32 $OPTDEC  > ${DECDIR}/0804_QP32.log
        echo "[INFO] 0804_QP32 decoded"
      else
        echo "[INFO] 0804_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP32 already decoded";
 fi
fi

if (( $1 == 36 )); then
 if [ ! -f ${ENCDIR}/0804_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP34.bin $OPTENC > ${ENCDIR}/0804_QP34.log
    echo "[INFO] 0804_QP34 encoded"
    rm -f ${DECDIR}/0804_QP34.log; # force decode
 else
    echo "[CACHED] 0804_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP34.log ]; then
    if [ -f ${ENCDIR}/0804_QP34.bin -a -f ${ENCDIR}/0804_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP34.log; then
        $DEC -b ${ENCDIR}/0804_QP34.bin --DumpBasename=${DUMPDIR}/0804_QP34 $OPTDEC  > ${DECDIR}/0804_QP34.log
        echo "[INFO] 0804_QP34 decoded"
      else
        echo "[INFO] 0804_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP34 already decoded";
 fi
fi

if (( $1 == 37 )); then
 if [ ! -f ${ENCDIR}/0804_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP37.bin $OPTENC > ${ENCDIR}/0804_QP37.log
    echo "[INFO] 0804_QP37 encoded"
    rm -f ${DECDIR}/0804_QP37.log; # force decode
 else
    echo "[CACHED] 0804_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP37.log ]; then
    if [ -f ${ENCDIR}/0804_QP37.bin -a -f ${ENCDIR}/0804_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP37.log; then
        $DEC -b ${ENCDIR}/0804_QP37.bin --DumpBasename=${DUMPDIR}/0804_QP37 $OPTDEC  > ${DECDIR}/0804_QP37.log
        echo "[INFO] 0804_QP37 decoded"
      else
        echo "[INFO] 0804_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP37 already decoded";
 fi
fi

if (( $1 == 38 )); then
 if [ ! -f ${ENCDIR}/0804_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP39.bin $OPTENC > ${ENCDIR}/0804_QP39.log
    echo "[INFO] 0804_QP39 encoded"
    rm -f ${DECDIR}/0804_QP39.log; # force decode
 else
    echo "[CACHED] 0804_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP39.log ]; then
    if [ -f ${ENCDIR}/0804_QP39.bin -a -f ${ENCDIR}/0804_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP39.log; then
        $DEC -b ${ENCDIR}/0804_QP39.bin --DumpBasename=${DUMPDIR}/0804_QP39 $OPTDEC  > ${DECDIR}/0804_QP39.log
        echo "[INFO] 0804_QP39 decoded"
      else
        echo "[INFO] 0804_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP39 already decoded";
 fi
fi

if (( $1 == 39 )); then
 if [ ! -f ${ENCDIR}/0804_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0804.cfg -i ${YUVDIR}/0804.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0804_QP42.bin $OPTENC > ${ENCDIR}/0804_QP42.log
    echo "[INFO] 0804_QP42 encoded"
    rm -f ${DECDIR}/0804_QP42.log; # force decode
 else
    echo "[CACHED] 0804_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0804_QP42.log ]; then
    if [ -f ${ENCDIR}/0804_QP42.bin -a -f ${ENCDIR}/0804_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0804_QP42.log; then
        $DEC -b ${ENCDIR}/0804_QP42.bin --DumpBasename=${DUMPDIR}/0804_QP42 $OPTDEC  > ${DECDIR}/0804_QP42.log
        echo "[INFO] 0804_QP42 decoded"
      else
        echo "[INFO] 0804_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0804_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0804_QP42 already decoded";
 fi
fi

if (( $1 == 40 )); then
 if [ ! -f ${ENCDIR}/0805_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP19.bin $OPTENC > ${ENCDIR}/0805_QP19.log
    echo "[INFO] 0805_QP19 encoded"
    rm -f ${DECDIR}/0805_QP19.log; # force decode
 else
    echo "[CACHED] 0805_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP19.log ]; then
    if [ -f ${ENCDIR}/0805_QP19.bin -a -f ${ENCDIR}/0805_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP19.log; then
        $DEC -b ${ENCDIR}/0805_QP19.bin --DumpBasename=${DUMPDIR}/0805_QP19 $OPTDEC  > ${DECDIR}/0805_QP19.log
        echo "[INFO] 0805_QP19 decoded"
      else
        echo "[INFO] 0805_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP19 already decoded";
 fi
fi

if (( $1 == 41 )); then
 if [ ! -f ${ENCDIR}/0805_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP22.bin $OPTENC > ${ENCDIR}/0805_QP22.log
    echo "[INFO] 0805_QP22 encoded"
    rm -f ${DECDIR}/0805_QP22.log; # force decode
 else
    echo "[CACHED] 0805_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP22.log ]; then
    if [ -f ${ENCDIR}/0805_QP22.bin -a -f ${ENCDIR}/0805_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP22.log; then
        $DEC -b ${ENCDIR}/0805_QP22.bin --DumpBasename=${DUMPDIR}/0805_QP22 $OPTDEC  > ${DECDIR}/0805_QP22.log
        echo "[INFO] 0805_QP22 decoded"
      else
        echo "[INFO] 0805_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP22 already decoded";
 fi
fi

if (( $1 == 42 )); then
 if [ ! -f ${ENCDIR}/0805_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP24.bin $OPTENC > ${ENCDIR}/0805_QP24.log
    echo "[INFO] 0805_QP24 encoded"
    rm -f ${DECDIR}/0805_QP24.log; # force decode
 else
    echo "[CACHED] 0805_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP24.log ]; then
    if [ -f ${ENCDIR}/0805_QP24.bin -a -f ${ENCDIR}/0805_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP24.log; then
        $DEC -b ${ENCDIR}/0805_QP24.bin --DumpBasename=${DUMPDIR}/0805_QP24 $OPTDEC  > ${DECDIR}/0805_QP24.log
        echo "[INFO] 0805_QP24 decoded"
      else
        echo "[INFO] 0805_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP24 already decoded";
 fi
fi

if (( $1 == 43 )); then
 if [ ! -f ${ENCDIR}/0805_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP27.bin $OPTENC > ${ENCDIR}/0805_QP27.log
    echo "[INFO] 0805_QP27 encoded"
    rm -f ${DECDIR}/0805_QP27.log; # force decode
 else
    echo "[CACHED] 0805_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP27.log ]; then
    if [ -f ${ENCDIR}/0805_QP27.bin -a -f ${ENCDIR}/0805_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP27.log; then
        $DEC -b ${ENCDIR}/0805_QP27.bin --DumpBasename=${DUMPDIR}/0805_QP27 $OPTDEC  > ${DECDIR}/0805_QP27.log
        echo "[INFO] 0805_QP27 decoded"
      else
        echo "[INFO] 0805_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP27 already decoded";
 fi
fi

if (( $1 == 44 )); then
 if [ ! -f ${ENCDIR}/0805_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP29.bin $OPTENC > ${ENCDIR}/0805_QP29.log
    echo "[INFO] 0805_QP29 encoded"
    rm -f ${DECDIR}/0805_QP29.log; # force decode
 else
    echo "[CACHED] 0805_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP29.log ]; then
    if [ -f ${ENCDIR}/0805_QP29.bin -a -f ${ENCDIR}/0805_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP29.log; then
        $DEC -b ${ENCDIR}/0805_QP29.bin --DumpBasename=${DUMPDIR}/0805_QP29 $OPTDEC  > ${DECDIR}/0805_QP29.log
        echo "[INFO] 0805_QP29 decoded"
      else
        echo "[INFO] 0805_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP29 already decoded";
 fi
fi

if (( $1 == 45 )); then
 if [ ! -f ${ENCDIR}/0805_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP32.bin $OPTENC > ${ENCDIR}/0805_QP32.log
    echo "[INFO] 0805_QP32 encoded"
    rm -f ${DECDIR}/0805_QP32.log; # force decode
 else
    echo "[CACHED] 0805_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP32.log ]; then
    if [ -f ${ENCDIR}/0805_QP32.bin -a -f ${ENCDIR}/0805_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP32.log; then
        $DEC -b ${ENCDIR}/0805_QP32.bin --DumpBasename=${DUMPDIR}/0805_QP32 $OPTDEC  > ${DECDIR}/0805_QP32.log
        echo "[INFO] 0805_QP32 decoded"
      else
        echo "[INFO] 0805_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP32 already decoded";
 fi
fi

if (( $1 == 46 )); then
 if [ ! -f ${ENCDIR}/0805_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP34.bin $OPTENC > ${ENCDIR}/0805_QP34.log
    echo "[INFO] 0805_QP34 encoded"
    rm -f ${DECDIR}/0805_QP34.log; # force decode
 else
    echo "[CACHED] 0805_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP34.log ]; then
    if [ -f ${ENCDIR}/0805_QP34.bin -a -f ${ENCDIR}/0805_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP34.log; then
        $DEC -b ${ENCDIR}/0805_QP34.bin --DumpBasename=${DUMPDIR}/0805_QP34 $OPTDEC  > ${DECDIR}/0805_QP34.log
        echo "[INFO] 0805_QP34 decoded"
      else
        echo "[INFO] 0805_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP34 already decoded";
 fi
fi

if (( $1 == 47 )); then
 if [ ! -f ${ENCDIR}/0805_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP37.bin $OPTENC > ${ENCDIR}/0805_QP37.log
    echo "[INFO] 0805_QP37 encoded"
    rm -f ${DECDIR}/0805_QP37.log; # force decode
 else
    echo "[CACHED] 0805_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP37.log ]; then
    if [ -f ${ENCDIR}/0805_QP37.bin -a -f ${ENCDIR}/0805_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP37.log; then
        $DEC -b ${ENCDIR}/0805_QP37.bin --DumpBasename=${DUMPDIR}/0805_QP37 $OPTDEC  > ${DECDIR}/0805_QP37.log
        echo "[INFO] 0805_QP37 decoded"
      else
        echo "[INFO] 0805_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP37 already decoded";
 fi
fi

if (( $1 == 48 )); then
 if [ ! -f ${ENCDIR}/0805_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP39.bin $OPTENC > ${ENCDIR}/0805_QP39.log
    echo "[INFO] 0805_QP39 encoded"
    rm -f ${DECDIR}/0805_QP39.log; # force decode
 else
    echo "[CACHED] 0805_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP39.log ]; then
    if [ -f ${ENCDIR}/0805_QP39.bin -a -f ${ENCDIR}/0805_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP39.log; then
        $DEC -b ${ENCDIR}/0805_QP39.bin --DumpBasename=${DUMPDIR}/0805_QP39 $OPTDEC  > ${DECDIR}/0805_QP39.log
        echo "[INFO] 0805_QP39 decoded"
      else
        echo "[INFO] 0805_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP39 already decoded";
 fi
fi

if (( $1 == 49 )); then
 if [ ! -f ${ENCDIR}/0805_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0805.cfg -i ${YUVDIR}/0805.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0805_QP42.bin $OPTENC > ${ENCDIR}/0805_QP42.log
    echo "[INFO] 0805_QP42 encoded"
    rm -f ${DECDIR}/0805_QP42.log; # force decode
 else
    echo "[CACHED] 0805_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0805_QP42.log ]; then
    if [ -f ${ENCDIR}/0805_QP42.bin -a -f ${ENCDIR}/0805_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0805_QP42.log; then
        $DEC -b ${ENCDIR}/0805_QP42.bin --DumpBasename=${DUMPDIR}/0805_QP42 $OPTDEC  > ${DECDIR}/0805_QP42.log
        echo "[INFO] 0805_QP42 decoded"
      else
        echo "[INFO] 0805_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0805_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0805_QP42 already decoded";
 fi
fi

if (( $1 == 50 )); then
 if [ ! -f ${ENCDIR}/0806_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP19.bin $OPTENC > ${ENCDIR}/0806_QP19.log
    echo "[INFO] 0806_QP19 encoded"
    rm -f ${DECDIR}/0806_QP19.log; # force decode
 else
    echo "[CACHED] 0806_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP19.log ]; then
    if [ -f ${ENCDIR}/0806_QP19.bin -a -f ${ENCDIR}/0806_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP19.log; then
        $DEC -b ${ENCDIR}/0806_QP19.bin --DumpBasename=${DUMPDIR}/0806_QP19 $OPTDEC  > ${DECDIR}/0806_QP19.log
        echo "[INFO] 0806_QP19 decoded"
      else
        echo "[INFO] 0806_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP19 already decoded";
 fi
fi

if (( $1 == 51 )); then
 if [ ! -f ${ENCDIR}/0806_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP22.bin $OPTENC > ${ENCDIR}/0806_QP22.log
    echo "[INFO] 0806_QP22 encoded"
    rm -f ${DECDIR}/0806_QP22.log; # force decode
 else
    echo "[CACHED] 0806_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP22.log ]; then
    if [ -f ${ENCDIR}/0806_QP22.bin -a -f ${ENCDIR}/0806_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP22.log; then
        $DEC -b ${ENCDIR}/0806_QP22.bin --DumpBasename=${DUMPDIR}/0806_QP22 $OPTDEC  > ${DECDIR}/0806_QP22.log
        echo "[INFO] 0806_QP22 decoded"
      else
        echo "[INFO] 0806_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP22 already decoded";
 fi
fi

if (( $1 == 52 )); then
 if [ ! -f ${ENCDIR}/0806_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP24.bin $OPTENC > ${ENCDIR}/0806_QP24.log
    echo "[INFO] 0806_QP24 encoded"
    rm -f ${DECDIR}/0806_QP24.log; # force decode
 else
    echo "[CACHED] 0806_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP24.log ]; then
    if [ -f ${ENCDIR}/0806_QP24.bin -a -f ${ENCDIR}/0806_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP24.log; then
        $DEC -b ${ENCDIR}/0806_QP24.bin --DumpBasename=${DUMPDIR}/0806_QP24 $OPTDEC  > ${DECDIR}/0806_QP24.log
        echo "[INFO] 0806_QP24 decoded"
      else
        echo "[INFO] 0806_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP24 already decoded";
 fi
fi

if (( $1 == 53 )); then
 if [ ! -f ${ENCDIR}/0806_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP27.bin $OPTENC > ${ENCDIR}/0806_QP27.log
    echo "[INFO] 0806_QP27 encoded"
    rm -f ${DECDIR}/0806_QP27.log; # force decode
 else
    echo "[CACHED] 0806_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP27.log ]; then
    if [ -f ${ENCDIR}/0806_QP27.bin -a -f ${ENCDIR}/0806_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP27.log; then
        $DEC -b ${ENCDIR}/0806_QP27.bin --DumpBasename=${DUMPDIR}/0806_QP27 $OPTDEC  > ${DECDIR}/0806_QP27.log
        echo "[INFO] 0806_QP27 decoded"
      else
        echo "[INFO] 0806_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP27 already decoded";
 fi
fi

if (( $1 == 54 )); then
 if [ ! -f ${ENCDIR}/0806_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP29.bin $OPTENC > ${ENCDIR}/0806_QP29.log
    echo "[INFO] 0806_QP29 encoded"
    rm -f ${DECDIR}/0806_QP29.log; # force decode
 else
    echo "[CACHED] 0806_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP29.log ]; then
    if [ -f ${ENCDIR}/0806_QP29.bin -a -f ${ENCDIR}/0806_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP29.log; then
        $DEC -b ${ENCDIR}/0806_QP29.bin --DumpBasename=${DUMPDIR}/0806_QP29 $OPTDEC  > ${DECDIR}/0806_QP29.log
        echo "[INFO] 0806_QP29 decoded"
      else
        echo "[INFO] 0806_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP29 already decoded";
 fi
fi

if (( $1 == 55 )); then
 if [ ! -f ${ENCDIR}/0806_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP32.bin $OPTENC > ${ENCDIR}/0806_QP32.log
    echo "[INFO] 0806_QP32 encoded"
    rm -f ${DECDIR}/0806_QP32.log; # force decode
 else
    echo "[CACHED] 0806_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP32.log ]; then
    if [ -f ${ENCDIR}/0806_QP32.bin -a -f ${ENCDIR}/0806_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP32.log; then
        $DEC -b ${ENCDIR}/0806_QP32.bin --DumpBasename=${DUMPDIR}/0806_QP32 $OPTDEC  > ${DECDIR}/0806_QP32.log
        echo "[INFO] 0806_QP32 decoded"
      else
        echo "[INFO] 0806_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP32 already decoded";
 fi
fi

if (( $1 == 56 )); then
 if [ ! -f ${ENCDIR}/0806_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP34.bin $OPTENC > ${ENCDIR}/0806_QP34.log
    echo "[INFO] 0806_QP34 encoded"
    rm -f ${DECDIR}/0806_QP34.log; # force decode
 else
    echo "[CACHED] 0806_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP34.log ]; then
    if [ -f ${ENCDIR}/0806_QP34.bin -a -f ${ENCDIR}/0806_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP34.log; then
        $DEC -b ${ENCDIR}/0806_QP34.bin --DumpBasename=${DUMPDIR}/0806_QP34 $OPTDEC  > ${DECDIR}/0806_QP34.log
        echo "[INFO] 0806_QP34 decoded"
      else
        echo "[INFO] 0806_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP34 already decoded";
 fi
fi

if (( $1 == 57 )); then
 if [ ! -f ${ENCDIR}/0806_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP37.bin $OPTENC > ${ENCDIR}/0806_QP37.log
    echo "[INFO] 0806_QP37 encoded"
    rm -f ${DECDIR}/0806_QP37.log; # force decode
 else
    echo "[CACHED] 0806_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP37.log ]; then
    if [ -f ${ENCDIR}/0806_QP37.bin -a -f ${ENCDIR}/0806_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP37.log; then
        $DEC -b ${ENCDIR}/0806_QP37.bin --DumpBasename=${DUMPDIR}/0806_QP37 $OPTDEC  > ${DECDIR}/0806_QP37.log
        echo "[INFO] 0806_QP37 decoded"
      else
        echo "[INFO] 0806_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP37 already decoded";
 fi
fi

if (( $1 == 58 )); then
 if [ ! -f ${ENCDIR}/0806_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP39.bin $OPTENC > ${ENCDIR}/0806_QP39.log
    echo "[INFO] 0806_QP39 encoded"
    rm -f ${DECDIR}/0806_QP39.log; # force decode
 else
    echo "[CACHED] 0806_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP39.log ]; then
    if [ -f ${ENCDIR}/0806_QP39.bin -a -f ${ENCDIR}/0806_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP39.log; then
        $DEC -b ${ENCDIR}/0806_QP39.bin --DumpBasename=${DUMPDIR}/0806_QP39 $OPTDEC  > ${DECDIR}/0806_QP39.log
        echo "[INFO] 0806_QP39 decoded"
      else
        echo "[INFO] 0806_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP39 already decoded";
 fi
fi

if (( $1 == 59 )); then
 if [ ! -f ${ENCDIR}/0806_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0806.cfg -i ${YUVDIR}/0806.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0806_QP42.bin $OPTENC > ${ENCDIR}/0806_QP42.log
    echo "[INFO] 0806_QP42 encoded"
    rm -f ${DECDIR}/0806_QP42.log; # force decode
 else
    echo "[CACHED] 0806_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0806_QP42.log ]; then
    if [ -f ${ENCDIR}/0806_QP42.bin -a -f ${ENCDIR}/0806_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0806_QP42.log; then
        $DEC -b ${ENCDIR}/0806_QP42.bin --DumpBasename=${DUMPDIR}/0806_QP42 $OPTDEC  > ${DECDIR}/0806_QP42.log
        echo "[INFO] 0806_QP42 decoded"
      else
        echo "[INFO] 0806_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0806_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0806_QP42 already decoded";
 fi
fi

if (( $1 == 60 )); then
 if [ ! -f ${ENCDIR}/0807_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP19.bin $OPTENC > ${ENCDIR}/0807_QP19.log
    echo "[INFO] 0807_QP19 encoded"
    rm -f ${DECDIR}/0807_QP19.log; # force decode
 else
    echo "[CACHED] 0807_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP19.log ]; then
    if [ -f ${ENCDIR}/0807_QP19.bin -a -f ${ENCDIR}/0807_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP19.log; then
        $DEC -b ${ENCDIR}/0807_QP19.bin --DumpBasename=${DUMPDIR}/0807_QP19 $OPTDEC  > ${DECDIR}/0807_QP19.log
        echo "[INFO] 0807_QP19 decoded"
      else
        echo "[INFO] 0807_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP19 already decoded";
 fi
fi

if (( $1 == 61 )); then
 if [ ! -f ${ENCDIR}/0807_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP22.bin $OPTENC > ${ENCDIR}/0807_QP22.log
    echo "[INFO] 0807_QP22 encoded"
    rm -f ${DECDIR}/0807_QP22.log; # force decode
 else
    echo "[CACHED] 0807_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP22.log ]; then
    if [ -f ${ENCDIR}/0807_QP22.bin -a -f ${ENCDIR}/0807_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP22.log; then
        $DEC -b ${ENCDIR}/0807_QP22.bin --DumpBasename=${DUMPDIR}/0807_QP22 $OPTDEC  > ${DECDIR}/0807_QP22.log
        echo "[INFO] 0807_QP22 decoded"
      else
        echo "[INFO] 0807_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP22 already decoded";
 fi
fi

if (( $1 == 62 )); then
 if [ ! -f ${ENCDIR}/0807_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP24.bin $OPTENC > ${ENCDIR}/0807_QP24.log
    echo "[INFO] 0807_QP24 encoded"
    rm -f ${DECDIR}/0807_QP24.log; # force decode
 else
    echo "[CACHED] 0807_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP24.log ]; then
    if [ -f ${ENCDIR}/0807_QP24.bin -a -f ${ENCDIR}/0807_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP24.log; then
        $DEC -b ${ENCDIR}/0807_QP24.bin --DumpBasename=${DUMPDIR}/0807_QP24 $OPTDEC  > ${DECDIR}/0807_QP24.log
        echo "[INFO] 0807_QP24 decoded"
      else
        echo "[INFO] 0807_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP24 already decoded";
 fi
fi

if (( $1 == 63 )); then
 if [ ! -f ${ENCDIR}/0807_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP27.bin $OPTENC > ${ENCDIR}/0807_QP27.log
    echo "[INFO] 0807_QP27 encoded"
    rm -f ${DECDIR}/0807_QP27.log; # force decode
 else
    echo "[CACHED] 0807_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP27.log ]; then
    if [ -f ${ENCDIR}/0807_QP27.bin -a -f ${ENCDIR}/0807_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP27.log; then
        $DEC -b ${ENCDIR}/0807_QP27.bin --DumpBasename=${DUMPDIR}/0807_QP27 $OPTDEC  > ${DECDIR}/0807_QP27.log
        echo "[INFO] 0807_QP27 decoded"
      else
        echo "[INFO] 0807_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP27 already decoded";
 fi
fi

if (( $1 == 64 )); then
 if [ ! -f ${ENCDIR}/0807_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP29.bin $OPTENC > ${ENCDIR}/0807_QP29.log
    echo "[INFO] 0807_QP29 encoded"
    rm -f ${DECDIR}/0807_QP29.log; # force decode
 else
    echo "[CACHED] 0807_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP29.log ]; then
    if [ -f ${ENCDIR}/0807_QP29.bin -a -f ${ENCDIR}/0807_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP29.log; then
        $DEC -b ${ENCDIR}/0807_QP29.bin --DumpBasename=${DUMPDIR}/0807_QP29 $OPTDEC  > ${DECDIR}/0807_QP29.log
        echo "[INFO] 0807_QP29 decoded"
      else
        echo "[INFO] 0807_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP29 already decoded";
 fi
fi

if (( $1 == 65 )); then
 if [ ! -f ${ENCDIR}/0807_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP32.bin $OPTENC > ${ENCDIR}/0807_QP32.log
    echo "[INFO] 0807_QP32 encoded"
    rm -f ${DECDIR}/0807_QP32.log; # force decode
 else
    echo "[CACHED] 0807_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP32.log ]; then
    if [ -f ${ENCDIR}/0807_QP32.bin -a -f ${ENCDIR}/0807_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP32.log; then
        $DEC -b ${ENCDIR}/0807_QP32.bin --DumpBasename=${DUMPDIR}/0807_QP32 $OPTDEC  > ${DECDIR}/0807_QP32.log
        echo "[INFO] 0807_QP32 decoded"
      else
        echo "[INFO] 0807_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP32 already decoded";
 fi
fi

if (( $1 == 66 )); then
 if [ ! -f ${ENCDIR}/0807_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP34.bin $OPTENC > ${ENCDIR}/0807_QP34.log
    echo "[INFO] 0807_QP34 encoded"
    rm -f ${DECDIR}/0807_QP34.log; # force decode
 else
    echo "[CACHED] 0807_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP34.log ]; then
    if [ -f ${ENCDIR}/0807_QP34.bin -a -f ${ENCDIR}/0807_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP34.log; then
        $DEC -b ${ENCDIR}/0807_QP34.bin --DumpBasename=${DUMPDIR}/0807_QP34 $OPTDEC  > ${DECDIR}/0807_QP34.log
        echo "[INFO] 0807_QP34 decoded"
      else
        echo "[INFO] 0807_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP34 already decoded";
 fi
fi

if (( $1 == 67 )); then
 if [ ! -f ${ENCDIR}/0807_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP37.bin $OPTENC > ${ENCDIR}/0807_QP37.log
    echo "[INFO] 0807_QP37 encoded"
    rm -f ${DECDIR}/0807_QP37.log; # force decode
 else
    echo "[CACHED] 0807_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP37.log ]; then
    if [ -f ${ENCDIR}/0807_QP37.bin -a -f ${ENCDIR}/0807_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP37.log; then
        $DEC -b ${ENCDIR}/0807_QP37.bin --DumpBasename=${DUMPDIR}/0807_QP37 $OPTDEC  > ${DECDIR}/0807_QP37.log
        echo "[INFO] 0807_QP37 decoded"
      else
        echo "[INFO] 0807_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP37 already decoded";
 fi
fi

if (( $1 == 68 )); then
 if [ ! -f ${ENCDIR}/0807_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP39.bin $OPTENC > ${ENCDIR}/0807_QP39.log
    echo "[INFO] 0807_QP39 encoded"
    rm -f ${DECDIR}/0807_QP39.log; # force decode
 else
    echo "[CACHED] 0807_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP39.log ]; then
    if [ -f ${ENCDIR}/0807_QP39.bin -a -f ${ENCDIR}/0807_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP39.log; then
        $DEC -b ${ENCDIR}/0807_QP39.bin --DumpBasename=${DUMPDIR}/0807_QP39 $OPTDEC  > ${DECDIR}/0807_QP39.log
        echo "[INFO] 0807_QP39 decoded"
      else
        echo "[INFO] 0807_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP39 already decoded";
 fi
fi

if (( $1 == 69 )); then
 if [ ! -f ${ENCDIR}/0807_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0807.cfg -i ${YUVDIR}/0807.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0807_QP42.bin $OPTENC > ${ENCDIR}/0807_QP42.log
    echo "[INFO] 0807_QP42 encoded"
    rm -f ${DECDIR}/0807_QP42.log; # force decode
 else
    echo "[CACHED] 0807_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0807_QP42.log ]; then
    if [ -f ${ENCDIR}/0807_QP42.bin -a -f ${ENCDIR}/0807_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0807_QP42.log; then
        $DEC -b ${ENCDIR}/0807_QP42.bin --DumpBasename=${DUMPDIR}/0807_QP42 $OPTDEC  > ${DECDIR}/0807_QP42.log
        echo "[INFO] 0807_QP42 decoded"
      else
        echo "[INFO] 0807_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0807_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0807_QP42 already decoded";
 fi
fi

if (( $1 == 70 )); then
 if [ ! -f ${ENCDIR}/0808_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP19.bin $OPTENC > ${ENCDIR}/0808_QP19.log
    echo "[INFO] 0808_QP19 encoded"
    rm -f ${DECDIR}/0808_QP19.log; # force decode
 else
    echo "[CACHED] 0808_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP19.log ]; then
    if [ -f ${ENCDIR}/0808_QP19.bin -a -f ${ENCDIR}/0808_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP19.log; then
        $DEC -b ${ENCDIR}/0808_QP19.bin --DumpBasename=${DUMPDIR}/0808_QP19 $OPTDEC  > ${DECDIR}/0808_QP19.log
        echo "[INFO] 0808_QP19 decoded"
      else
        echo "[INFO] 0808_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP19 already decoded";
 fi
fi

if (( $1 == 71 )); then
 if [ ! -f ${ENCDIR}/0808_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP22.bin $OPTENC > ${ENCDIR}/0808_QP22.log
    echo "[INFO] 0808_QP22 encoded"
    rm -f ${DECDIR}/0808_QP22.log; # force decode
 else
    echo "[CACHED] 0808_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP22.log ]; then
    if [ -f ${ENCDIR}/0808_QP22.bin -a -f ${ENCDIR}/0808_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP22.log; then
        $DEC -b ${ENCDIR}/0808_QP22.bin --DumpBasename=${DUMPDIR}/0808_QP22 $OPTDEC  > ${DECDIR}/0808_QP22.log
        echo "[INFO] 0808_QP22 decoded"
      else
        echo "[INFO] 0808_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP22 already decoded";
 fi
fi

if (( $1 == 72 )); then
 if [ ! -f ${ENCDIR}/0808_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP24.bin $OPTENC > ${ENCDIR}/0808_QP24.log
    echo "[INFO] 0808_QP24 encoded"
    rm -f ${DECDIR}/0808_QP24.log; # force decode
 else
    echo "[CACHED] 0808_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP24.log ]; then
    if [ -f ${ENCDIR}/0808_QP24.bin -a -f ${ENCDIR}/0808_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP24.log; then
        $DEC -b ${ENCDIR}/0808_QP24.bin --DumpBasename=${DUMPDIR}/0808_QP24 $OPTDEC  > ${DECDIR}/0808_QP24.log
        echo "[INFO] 0808_QP24 decoded"
      else
        echo "[INFO] 0808_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP24 already decoded";
 fi
fi

if (( $1 == 73 )); then
 if [ ! -f ${ENCDIR}/0808_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP27.bin $OPTENC > ${ENCDIR}/0808_QP27.log
    echo "[INFO] 0808_QP27 encoded"
    rm -f ${DECDIR}/0808_QP27.log; # force decode
 else
    echo "[CACHED] 0808_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP27.log ]; then
    if [ -f ${ENCDIR}/0808_QP27.bin -a -f ${ENCDIR}/0808_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP27.log; then
        $DEC -b ${ENCDIR}/0808_QP27.bin --DumpBasename=${DUMPDIR}/0808_QP27 $OPTDEC  > ${DECDIR}/0808_QP27.log
        echo "[INFO] 0808_QP27 decoded"
      else
        echo "[INFO] 0808_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP27 already decoded";
 fi
fi

if (( $1 == 74 )); then
 if [ ! -f ${ENCDIR}/0808_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP29.bin $OPTENC > ${ENCDIR}/0808_QP29.log
    echo "[INFO] 0808_QP29 encoded"
    rm -f ${DECDIR}/0808_QP29.log; # force decode
 else
    echo "[CACHED] 0808_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP29.log ]; then
    if [ -f ${ENCDIR}/0808_QP29.bin -a -f ${ENCDIR}/0808_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP29.log; then
        $DEC -b ${ENCDIR}/0808_QP29.bin --DumpBasename=${DUMPDIR}/0808_QP29 $OPTDEC  > ${DECDIR}/0808_QP29.log
        echo "[INFO] 0808_QP29 decoded"
      else
        echo "[INFO] 0808_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP29 already decoded";
 fi
fi

if (( $1 == 75 )); then
 if [ ! -f ${ENCDIR}/0808_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP32.bin $OPTENC > ${ENCDIR}/0808_QP32.log
    echo "[INFO] 0808_QP32 encoded"
    rm -f ${DECDIR}/0808_QP32.log; # force decode
 else
    echo "[CACHED] 0808_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP32.log ]; then
    if [ -f ${ENCDIR}/0808_QP32.bin -a -f ${ENCDIR}/0808_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP32.log; then
        $DEC -b ${ENCDIR}/0808_QP32.bin --DumpBasename=${DUMPDIR}/0808_QP32 $OPTDEC  > ${DECDIR}/0808_QP32.log
        echo "[INFO] 0808_QP32 decoded"
      else
        echo "[INFO] 0808_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP32 already decoded";
 fi
fi

if (( $1 == 76 )); then
 if [ ! -f ${ENCDIR}/0808_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP34.bin $OPTENC > ${ENCDIR}/0808_QP34.log
    echo "[INFO] 0808_QP34 encoded"
    rm -f ${DECDIR}/0808_QP34.log; # force decode
 else
    echo "[CACHED] 0808_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP34.log ]; then
    if [ -f ${ENCDIR}/0808_QP34.bin -a -f ${ENCDIR}/0808_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP34.log; then
        $DEC -b ${ENCDIR}/0808_QP34.bin --DumpBasename=${DUMPDIR}/0808_QP34 $OPTDEC  > ${DECDIR}/0808_QP34.log
        echo "[INFO] 0808_QP34 decoded"
      else
        echo "[INFO] 0808_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP34 already decoded";
 fi
fi

if (( $1 == 77 )); then
 if [ ! -f ${ENCDIR}/0808_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP37.bin $OPTENC > ${ENCDIR}/0808_QP37.log
    echo "[INFO] 0808_QP37 encoded"
    rm -f ${DECDIR}/0808_QP37.log; # force decode
 else
    echo "[CACHED] 0808_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP37.log ]; then
    if [ -f ${ENCDIR}/0808_QP37.bin -a -f ${ENCDIR}/0808_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP37.log; then
        $DEC -b ${ENCDIR}/0808_QP37.bin --DumpBasename=${DUMPDIR}/0808_QP37 $OPTDEC  > ${DECDIR}/0808_QP37.log
        echo "[INFO] 0808_QP37 decoded"
      else
        echo "[INFO] 0808_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP37 already decoded";
 fi
fi

if (( $1 == 78 )); then
 if [ ! -f ${ENCDIR}/0808_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP39.bin $OPTENC > ${ENCDIR}/0808_QP39.log
    echo "[INFO] 0808_QP39 encoded"
    rm -f ${DECDIR}/0808_QP39.log; # force decode
 else
    echo "[CACHED] 0808_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP39.log ]; then
    if [ -f ${ENCDIR}/0808_QP39.bin -a -f ${ENCDIR}/0808_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP39.log; then
        $DEC -b ${ENCDIR}/0808_QP39.bin --DumpBasename=${DUMPDIR}/0808_QP39 $OPTDEC  > ${DECDIR}/0808_QP39.log
        echo "[INFO] 0808_QP39 decoded"
      else
        echo "[INFO] 0808_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP39 already decoded";
 fi
fi

if (( $1 == 79 )); then
 if [ ! -f ${ENCDIR}/0808_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0808.cfg -i ${YUVDIR}/0808.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0808_QP42.bin $OPTENC > ${ENCDIR}/0808_QP42.log
    echo "[INFO] 0808_QP42 encoded"
    rm -f ${DECDIR}/0808_QP42.log; # force decode
 else
    echo "[CACHED] 0808_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0808_QP42.log ]; then
    if [ -f ${ENCDIR}/0808_QP42.bin -a -f ${ENCDIR}/0808_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0808_QP42.log; then
        $DEC -b ${ENCDIR}/0808_QP42.bin --DumpBasename=${DUMPDIR}/0808_QP42 $OPTDEC  > ${DECDIR}/0808_QP42.log
        echo "[INFO] 0808_QP42 decoded"
      else
        echo "[INFO] 0808_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0808_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0808_QP42 already decoded";
 fi
fi

if (( $1 == 80 )); then
 if [ ! -f ${ENCDIR}/0809_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP19.bin $OPTENC > ${ENCDIR}/0809_QP19.log
    echo "[INFO] 0809_QP19 encoded"
    rm -f ${DECDIR}/0809_QP19.log; # force decode
 else
    echo "[CACHED] 0809_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP19.log ]; then
    if [ -f ${ENCDIR}/0809_QP19.bin -a -f ${ENCDIR}/0809_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP19.log; then
        $DEC -b ${ENCDIR}/0809_QP19.bin --DumpBasename=${DUMPDIR}/0809_QP19 $OPTDEC  > ${DECDIR}/0809_QP19.log
        echo "[INFO] 0809_QP19 decoded"
      else
        echo "[INFO] 0809_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP19 already decoded";
 fi
fi

if (( $1 == 81 )); then
 if [ ! -f ${ENCDIR}/0809_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP22.bin $OPTENC > ${ENCDIR}/0809_QP22.log
    echo "[INFO] 0809_QP22 encoded"
    rm -f ${DECDIR}/0809_QP22.log; # force decode
 else
    echo "[CACHED] 0809_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP22.log ]; then
    if [ -f ${ENCDIR}/0809_QP22.bin -a -f ${ENCDIR}/0809_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP22.log; then
        $DEC -b ${ENCDIR}/0809_QP22.bin --DumpBasename=${DUMPDIR}/0809_QP22 $OPTDEC  > ${DECDIR}/0809_QP22.log
        echo "[INFO] 0809_QP22 decoded"
      else
        echo "[INFO] 0809_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP22 already decoded";
 fi
fi

if (( $1 == 82 )); then
 if [ ! -f ${ENCDIR}/0809_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP24.bin $OPTENC > ${ENCDIR}/0809_QP24.log
    echo "[INFO] 0809_QP24 encoded"
    rm -f ${DECDIR}/0809_QP24.log; # force decode
 else
    echo "[CACHED] 0809_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP24.log ]; then
    if [ -f ${ENCDIR}/0809_QP24.bin -a -f ${ENCDIR}/0809_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP24.log; then
        $DEC -b ${ENCDIR}/0809_QP24.bin --DumpBasename=${DUMPDIR}/0809_QP24 $OPTDEC  > ${DECDIR}/0809_QP24.log
        echo "[INFO] 0809_QP24 decoded"
      else
        echo "[INFO] 0809_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP24 already decoded";
 fi
fi

if (( $1 == 83 )); then
 if [ ! -f ${ENCDIR}/0809_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP27.bin $OPTENC > ${ENCDIR}/0809_QP27.log
    echo "[INFO] 0809_QP27 encoded"
    rm -f ${DECDIR}/0809_QP27.log; # force decode
 else
    echo "[CACHED] 0809_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP27.log ]; then
    if [ -f ${ENCDIR}/0809_QP27.bin -a -f ${ENCDIR}/0809_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP27.log; then
        $DEC -b ${ENCDIR}/0809_QP27.bin --DumpBasename=${DUMPDIR}/0809_QP27 $OPTDEC  > ${DECDIR}/0809_QP27.log
        echo "[INFO] 0809_QP27 decoded"
      else
        echo "[INFO] 0809_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP27 already decoded";
 fi
fi

if (( $1 == 84 )); then
 if [ ! -f ${ENCDIR}/0809_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP29.bin $OPTENC > ${ENCDIR}/0809_QP29.log
    echo "[INFO] 0809_QP29 encoded"
    rm -f ${DECDIR}/0809_QP29.log; # force decode
 else
    echo "[CACHED] 0809_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP29.log ]; then
    if [ -f ${ENCDIR}/0809_QP29.bin -a -f ${ENCDIR}/0809_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP29.log; then
        $DEC -b ${ENCDIR}/0809_QP29.bin --DumpBasename=${DUMPDIR}/0809_QP29 $OPTDEC  > ${DECDIR}/0809_QP29.log
        echo "[INFO] 0809_QP29 decoded"
      else
        echo "[INFO] 0809_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP29 already decoded";
 fi
fi

if (( $1 == 85 )); then
 if [ ! -f ${ENCDIR}/0809_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP32.bin $OPTENC > ${ENCDIR}/0809_QP32.log
    echo "[INFO] 0809_QP32 encoded"
    rm -f ${DECDIR}/0809_QP32.log; # force decode
 else
    echo "[CACHED] 0809_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP32.log ]; then
    if [ -f ${ENCDIR}/0809_QP32.bin -a -f ${ENCDIR}/0809_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP32.log; then
        $DEC -b ${ENCDIR}/0809_QP32.bin --DumpBasename=${DUMPDIR}/0809_QP32 $OPTDEC  > ${DECDIR}/0809_QP32.log
        echo "[INFO] 0809_QP32 decoded"
      else
        echo "[INFO] 0809_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP32 already decoded";
 fi
fi

if (( $1 == 86 )); then
 if [ ! -f ${ENCDIR}/0809_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP34.bin $OPTENC > ${ENCDIR}/0809_QP34.log
    echo "[INFO] 0809_QP34 encoded"
    rm -f ${DECDIR}/0809_QP34.log; # force decode
 else
    echo "[CACHED] 0809_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP34.log ]; then
    if [ -f ${ENCDIR}/0809_QP34.bin -a -f ${ENCDIR}/0809_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP34.log; then
        $DEC -b ${ENCDIR}/0809_QP34.bin --DumpBasename=${DUMPDIR}/0809_QP34 $OPTDEC  > ${DECDIR}/0809_QP34.log
        echo "[INFO] 0809_QP34 decoded"
      else
        echo "[INFO] 0809_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP34 already decoded";
 fi
fi

if (( $1 == 87 )); then
 if [ ! -f ${ENCDIR}/0809_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP37.bin $OPTENC > ${ENCDIR}/0809_QP37.log
    echo "[INFO] 0809_QP37 encoded"
    rm -f ${DECDIR}/0809_QP37.log; # force decode
 else
    echo "[CACHED] 0809_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP37.log ]; then
    if [ -f ${ENCDIR}/0809_QP37.bin -a -f ${ENCDIR}/0809_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP37.log; then
        $DEC -b ${ENCDIR}/0809_QP37.bin --DumpBasename=${DUMPDIR}/0809_QP37 $OPTDEC  > ${DECDIR}/0809_QP37.log
        echo "[INFO] 0809_QP37 decoded"
      else
        echo "[INFO] 0809_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP37 already decoded";
 fi
fi

if (( $1 == 88 )); then
 if [ ! -f ${ENCDIR}/0809_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP39.bin $OPTENC > ${ENCDIR}/0809_QP39.log
    echo "[INFO] 0809_QP39 encoded"
    rm -f ${DECDIR}/0809_QP39.log; # force decode
 else
    echo "[CACHED] 0809_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP39.log ]; then
    if [ -f ${ENCDIR}/0809_QP39.bin -a -f ${ENCDIR}/0809_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP39.log; then
        $DEC -b ${ENCDIR}/0809_QP39.bin --DumpBasename=${DUMPDIR}/0809_QP39 $OPTDEC  > ${DECDIR}/0809_QP39.log
        echo "[INFO] 0809_QP39 decoded"
      else
        echo "[INFO] 0809_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP39 already decoded";
 fi
fi

if (( $1 == 89 )); then
 if [ ! -f ${ENCDIR}/0809_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0809.cfg -i ${YUVDIR}/0809.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0809_QP42.bin $OPTENC > ${ENCDIR}/0809_QP42.log
    echo "[INFO] 0809_QP42 encoded"
    rm -f ${DECDIR}/0809_QP42.log; # force decode
 else
    echo "[CACHED] 0809_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0809_QP42.log ]; then
    if [ -f ${ENCDIR}/0809_QP42.bin -a -f ${ENCDIR}/0809_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0809_QP42.log; then
        $DEC -b ${ENCDIR}/0809_QP42.bin --DumpBasename=${DUMPDIR}/0809_QP42 $OPTDEC  > ${DECDIR}/0809_QP42.log
        echo "[INFO] 0809_QP42 decoded"
      else
        echo "[INFO] 0809_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0809_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0809_QP42 already decoded";
 fi
fi

if (( $1 == 90 )); then
 if [ ! -f ${ENCDIR}/0810_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP19.bin $OPTENC > ${ENCDIR}/0810_QP19.log
    echo "[INFO] 0810_QP19 encoded"
    rm -f ${DECDIR}/0810_QP19.log; # force decode
 else
    echo "[CACHED] 0810_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP19.log ]; then
    if [ -f ${ENCDIR}/0810_QP19.bin -a -f ${ENCDIR}/0810_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP19.log; then
        $DEC -b ${ENCDIR}/0810_QP19.bin --DumpBasename=${DUMPDIR}/0810_QP19 $OPTDEC  > ${DECDIR}/0810_QP19.log
        echo "[INFO] 0810_QP19 decoded"
      else
        echo "[INFO] 0810_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP19 already decoded";
 fi
fi

if (( $1 == 91 )); then
 if [ ! -f ${ENCDIR}/0810_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP22.bin $OPTENC > ${ENCDIR}/0810_QP22.log
    echo "[INFO] 0810_QP22 encoded"
    rm -f ${DECDIR}/0810_QP22.log; # force decode
 else
    echo "[CACHED] 0810_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP22.log ]; then
    if [ -f ${ENCDIR}/0810_QP22.bin -a -f ${ENCDIR}/0810_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP22.log; then
        $DEC -b ${ENCDIR}/0810_QP22.bin --DumpBasename=${DUMPDIR}/0810_QP22 $OPTDEC  > ${DECDIR}/0810_QP22.log
        echo "[INFO] 0810_QP22 decoded"
      else
        echo "[INFO] 0810_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP22 already decoded";
 fi
fi

if (( $1 == 92 )); then
 if [ ! -f ${ENCDIR}/0810_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP24.bin $OPTENC > ${ENCDIR}/0810_QP24.log
    echo "[INFO] 0810_QP24 encoded"
    rm -f ${DECDIR}/0810_QP24.log; # force decode
 else
    echo "[CACHED] 0810_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP24.log ]; then
    if [ -f ${ENCDIR}/0810_QP24.bin -a -f ${ENCDIR}/0810_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP24.log; then
        $DEC -b ${ENCDIR}/0810_QP24.bin --DumpBasename=${DUMPDIR}/0810_QP24 $OPTDEC  > ${DECDIR}/0810_QP24.log
        echo "[INFO] 0810_QP24 decoded"
      else
        echo "[INFO] 0810_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP24 already decoded";
 fi
fi

if (( $1 == 93 )); then
 if [ ! -f ${ENCDIR}/0810_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP27.bin $OPTENC > ${ENCDIR}/0810_QP27.log
    echo "[INFO] 0810_QP27 encoded"
    rm -f ${DECDIR}/0810_QP27.log; # force decode
 else
    echo "[CACHED] 0810_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP27.log ]; then
    if [ -f ${ENCDIR}/0810_QP27.bin -a -f ${ENCDIR}/0810_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP27.log; then
        $DEC -b ${ENCDIR}/0810_QP27.bin --DumpBasename=${DUMPDIR}/0810_QP27 $OPTDEC  > ${DECDIR}/0810_QP27.log
        echo "[INFO] 0810_QP27 decoded"
      else
        echo "[INFO] 0810_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP27 already decoded";
 fi
fi

if (( $1 == 94 )); then
 if [ ! -f ${ENCDIR}/0810_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP29.bin $OPTENC > ${ENCDIR}/0810_QP29.log
    echo "[INFO] 0810_QP29 encoded"
    rm -f ${DECDIR}/0810_QP29.log; # force decode
 else
    echo "[CACHED] 0810_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP29.log ]; then
    if [ -f ${ENCDIR}/0810_QP29.bin -a -f ${ENCDIR}/0810_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP29.log; then
        $DEC -b ${ENCDIR}/0810_QP29.bin --DumpBasename=${DUMPDIR}/0810_QP29 $OPTDEC  > ${DECDIR}/0810_QP29.log
        echo "[INFO] 0810_QP29 decoded"
      else
        echo "[INFO] 0810_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP29 already decoded";
 fi
fi

if (( $1 == 95 )); then
 if [ ! -f ${ENCDIR}/0810_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP32.bin $OPTENC > ${ENCDIR}/0810_QP32.log
    echo "[INFO] 0810_QP32 encoded"
    rm -f ${DECDIR}/0810_QP32.log; # force decode
 else
    echo "[CACHED] 0810_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP32.log ]; then
    if [ -f ${ENCDIR}/0810_QP32.bin -a -f ${ENCDIR}/0810_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP32.log; then
        $DEC -b ${ENCDIR}/0810_QP32.bin --DumpBasename=${DUMPDIR}/0810_QP32 $OPTDEC  > ${DECDIR}/0810_QP32.log
        echo "[INFO] 0810_QP32 decoded"
      else
        echo "[INFO] 0810_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP32 already decoded";
 fi
fi

if (( $1 == 96 )); then
 if [ ! -f ${ENCDIR}/0810_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP34.bin $OPTENC > ${ENCDIR}/0810_QP34.log
    echo "[INFO] 0810_QP34 encoded"
    rm -f ${DECDIR}/0810_QP34.log; # force decode
 else
    echo "[CACHED] 0810_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP34.log ]; then
    if [ -f ${ENCDIR}/0810_QP34.bin -a -f ${ENCDIR}/0810_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP34.log; then
        $DEC -b ${ENCDIR}/0810_QP34.bin --DumpBasename=${DUMPDIR}/0810_QP34 $OPTDEC  > ${DECDIR}/0810_QP34.log
        echo "[INFO] 0810_QP34 decoded"
      else
        echo "[INFO] 0810_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP34 already decoded";
 fi
fi

if (( $1 == 97 )); then
 if [ ! -f ${ENCDIR}/0810_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP37.bin $OPTENC > ${ENCDIR}/0810_QP37.log
    echo "[INFO] 0810_QP37 encoded"
    rm -f ${DECDIR}/0810_QP37.log; # force decode
 else
    echo "[CACHED] 0810_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP37.log ]; then
    if [ -f ${ENCDIR}/0810_QP37.bin -a -f ${ENCDIR}/0810_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP37.log; then
        $DEC -b ${ENCDIR}/0810_QP37.bin --DumpBasename=${DUMPDIR}/0810_QP37 $OPTDEC  > ${DECDIR}/0810_QP37.log
        echo "[INFO] 0810_QP37 decoded"
      else
        echo "[INFO] 0810_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP37 already decoded";
 fi
fi

if (( $1 == 98 )); then
 if [ ! -f ${ENCDIR}/0810_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP39.bin $OPTENC > ${ENCDIR}/0810_QP39.log
    echo "[INFO] 0810_QP39 encoded"
    rm -f ${DECDIR}/0810_QP39.log; # force decode
 else
    echo "[CACHED] 0810_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP39.log ]; then
    if [ -f ${ENCDIR}/0810_QP39.bin -a -f ${ENCDIR}/0810_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP39.log; then
        $DEC -b ${ENCDIR}/0810_QP39.bin --DumpBasename=${DUMPDIR}/0810_QP39 $OPTDEC  > ${DECDIR}/0810_QP39.log
        echo "[INFO] 0810_QP39 decoded"
      else
        echo "[INFO] 0810_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP39 already decoded";
 fi
fi

if (( $1 == 99 )); then
 if [ ! -f ${ENCDIR}/0810_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0810.cfg -i ${YUVDIR}/0810.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0810_QP42.bin $OPTENC > ${ENCDIR}/0810_QP42.log
    echo "[INFO] 0810_QP42 encoded"
    rm -f ${DECDIR}/0810_QP42.log; # force decode
 else
    echo "[CACHED] 0810_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0810_QP42.log ]; then
    if [ -f ${ENCDIR}/0810_QP42.bin -a -f ${ENCDIR}/0810_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0810_QP42.log; then
        $DEC -b ${ENCDIR}/0810_QP42.bin --DumpBasename=${DUMPDIR}/0810_QP42 $OPTDEC  > ${DECDIR}/0810_QP42.log
        echo "[INFO] 0810_QP42 decoded"
      else
        echo "[INFO] 0810_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0810_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0810_QP42 already decoded";
 fi
fi

if (( $1 == 100 )); then
 if [ ! -f ${ENCDIR}/0811_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP19.bin $OPTENC > ${ENCDIR}/0811_QP19.log
    echo "[INFO] 0811_QP19 encoded"
    rm -f ${DECDIR}/0811_QP19.log; # force decode
 else
    echo "[CACHED] 0811_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP19.log ]; then
    if [ -f ${ENCDIR}/0811_QP19.bin -a -f ${ENCDIR}/0811_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP19.log; then
        $DEC -b ${ENCDIR}/0811_QP19.bin --DumpBasename=${DUMPDIR}/0811_QP19 $OPTDEC  > ${DECDIR}/0811_QP19.log
        echo "[INFO] 0811_QP19 decoded"
      else
        echo "[INFO] 0811_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP19 already decoded";
 fi
fi

if (( $1 == 101 )); then
 if [ ! -f ${ENCDIR}/0811_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP22.bin $OPTENC > ${ENCDIR}/0811_QP22.log
    echo "[INFO] 0811_QP22 encoded"
    rm -f ${DECDIR}/0811_QP22.log; # force decode
 else
    echo "[CACHED] 0811_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP22.log ]; then
    if [ -f ${ENCDIR}/0811_QP22.bin -a -f ${ENCDIR}/0811_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP22.log; then
        $DEC -b ${ENCDIR}/0811_QP22.bin --DumpBasename=${DUMPDIR}/0811_QP22 $OPTDEC  > ${DECDIR}/0811_QP22.log
        echo "[INFO] 0811_QP22 decoded"
      else
        echo "[INFO] 0811_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP22 already decoded";
 fi
fi

if (( $1 == 102 )); then
 if [ ! -f ${ENCDIR}/0811_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP24.bin $OPTENC > ${ENCDIR}/0811_QP24.log
    echo "[INFO] 0811_QP24 encoded"
    rm -f ${DECDIR}/0811_QP24.log; # force decode
 else
    echo "[CACHED] 0811_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP24.log ]; then
    if [ -f ${ENCDIR}/0811_QP24.bin -a -f ${ENCDIR}/0811_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP24.log; then
        $DEC -b ${ENCDIR}/0811_QP24.bin --DumpBasename=${DUMPDIR}/0811_QP24 $OPTDEC  > ${DECDIR}/0811_QP24.log
        echo "[INFO] 0811_QP24 decoded"
      else
        echo "[INFO] 0811_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP24 already decoded";
 fi
fi

if (( $1 == 103 )); then
 if [ ! -f ${ENCDIR}/0811_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP27.bin $OPTENC > ${ENCDIR}/0811_QP27.log
    echo "[INFO] 0811_QP27 encoded"
    rm -f ${DECDIR}/0811_QP27.log; # force decode
 else
    echo "[CACHED] 0811_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP27.log ]; then
    if [ -f ${ENCDIR}/0811_QP27.bin -a -f ${ENCDIR}/0811_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP27.log; then
        $DEC -b ${ENCDIR}/0811_QP27.bin --DumpBasename=${DUMPDIR}/0811_QP27 $OPTDEC  > ${DECDIR}/0811_QP27.log
        echo "[INFO] 0811_QP27 decoded"
      else
        echo "[INFO] 0811_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP27 already decoded";
 fi
fi

if (( $1 == 104 )); then
 if [ ! -f ${ENCDIR}/0811_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP29.bin $OPTENC > ${ENCDIR}/0811_QP29.log
    echo "[INFO] 0811_QP29 encoded"
    rm -f ${DECDIR}/0811_QP29.log; # force decode
 else
    echo "[CACHED] 0811_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP29.log ]; then
    if [ -f ${ENCDIR}/0811_QP29.bin -a -f ${ENCDIR}/0811_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP29.log; then
        $DEC -b ${ENCDIR}/0811_QP29.bin --DumpBasename=${DUMPDIR}/0811_QP29 $OPTDEC  > ${DECDIR}/0811_QP29.log
        echo "[INFO] 0811_QP29 decoded"
      else
        echo "[INFO] 0811_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP29 already decoded";
 fi
fi

if (( $1 == 105 )); then
 if [ ! -f ${ENCDIR}/0811_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP32.bin $OPTENC > ${ENCDIR}/0811_QP32.log
    echo "[INFO] 0811_QP32 encoded"
    rm -f ${DECDIR}/0811_QP32.log; # force decode
 else
    echo "[CACHED] 0811_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP32.log ]; then
    if [ -f ${ENCDIR}/0811_QP32.bin -a -f ${ENCDIR}/0811_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP32.log; then
        $DEC -b ${ENCDIR}/0811_QP32.bin --DumpBasename=${DUMPDIR}/0811_QP32 $OPTDEC  > ${DECDIR}/0811_QP32.log
        echo "[INFO] 0811_QP32 decoded"
      else
        echo "[INFO] 0811_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP32 already decoded";
 fi
fi

if (( $1 == 106 )); then
 if [ ! -f ${ENCDIR}/0811_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP34.bin $OPTENC > ${ENCDIR}/0811_QP34.log
    echo "[INFO] 0811_QP34 encoded"
    rm -f ${DECDIR}/0811_QP34.log; # force decode
 else
    echo "[CACHED] 0811_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP34.log ]; then
    if [ -f ${ENCDIR}/0811_QP34.bin -a -f ${ENCDIR}/0811_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP34.log; then
        $DEC -b ${ENCDIR}/0811_QP34.bin --DumpBasename=${DUMPDIR}/0811_QP34 $OPTDEC  > ${DECDIR}/0811_QP34.log
        echo "[INFO] 0811_QP34 decoded"
      else
        echo "[INFO] 0811_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP34 already decoded";
 fi
fi

if (( $1 == 107 )); then
 if [ ! -f ${ENCDIR}/0811_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP37.bin $OPTENC > ${ENCDIR}/0811_QP37.log
    echo "[INFO] 0811_QP37 encoded"
    rm -f ${DECDIR}/0811_QP37.log; # force decode
 else
    echo "[CACHED] 0811_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP37.log ]; then
    if [ -f ${ENCDIR}/0811_QP37.bin -a -f ${ENCDIR}/0811_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP37.log; then
        $DEC -b ${ENCDIR}/0811_QP37.bin --DumpBasename=${DUMPDIR}/0811_QP37 $OPTDEC  > ${DECDIR}/0811_QP37.log
        echo "[INFO] 0811_QP37 decoded"
      else
        echo "[INFO] 0811_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP37 already decoded";
 fi
fi

if (( $1 == 108 )); then
 if [ ! -f ${ENCDIR}/0811_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP39.bin $OPTENC > ${ENCDIR}/0811_QP39.log
    echo "[INFO] 0811_QP39 encoded"
    rm -f ${DECDIR}/0811_QP39.log; # force decode
 else
    echo "[CACHED] 0811_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP39.log ]; then
    if [ -f ${ENCDIR}/0811_QP39.bin -a -f ${ENCDIR}/0811_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP39.log; then
        $DEC -b ${ENCDIR}/0811_QP39.bin --DumpBasename=${DUMPDIR}/0811_QP39 $OPTDEC  > ${DECDIR}/0811_QP39.log
        echo "[INFO] 0811_QP39 decoded"
      else
        echo "[INFO] 0811_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP39 already decoded";
 fi
fi

if (( $1 == 109 )); then
 if [ ! -f ${ENCDIR}/0811_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0811.cfg -i ${YUVDIR}/0811.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0811_QP42.bin $OPTENC > ${ENCDIR}/0811_QP42.log
    echo "[INFO] 0811_QP42 encoded"
    rm -f ${DECDIR}/0811_QP42.log; # force decode
 else
    echo "[CACHED] 0811_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0811_QP42.log ]; then
    if [ -f ${ENCDIR}/0811_QP42.bin -a -f ${ENCDIR}/0811_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0811_QP42.log; then
        $DEC -b ${ENCDIR}/0811_QP42.bin --DumpBasename=${DUMPDIR}/0811_QP42 $OPTDEC  > ${DECDIR}/0811_QP42.log
        echo "[INFO] 0811_QP42 decoded"
      else
        echo "[INFO] 0811_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0811_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0811_QP42 already decoded";
 fi
fi

if (( $1 == 110 )); then
 if [ ! -f ${ENCDIR}/0812_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP19.bin $OPTENC > ${ENCDIR}/0812_QP19.log
    echo "[INFO] 0812_QP19 encoded"
    rm -f ${DECDIR}/0812_QP19.log; # force decode
 else
    echo "[CACHED] 0812_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP19.log ]; then
    if [ -f ${ENCDIR}/0812_QP19.bin -a -f ${ENCDIR}/0812_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP19.log; then
        $DEC -b ${ENCDIR}/0812_QP19.bin --DumpBasename=${DUMPDIR}/0812_QP19 $OPTDEC  > ${DECDIR}/0812_QP19.log
        echo "[INFO] 0812_QP19 decoded"
      else
        echo "[INFO] 0812_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP19 already decoded";
 fi
fi

if (( $1 == 111 )); then
 if [ ! -f ${ENCDIR}/0812_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP22.bin $OPTENC > ${ENCDIR}/0812_QP22.log
    echo "[INFO] 0812_QP22 encoded"
    rm -f ${DECDIR}/0812_QP22.log; # force decode
 else
    echo "[CACHED] 0812_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP22.log ]; then
    if [ -f ${ENCDIR}/0812_QP22.bin -a -f ${ENCDIR}/0812_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP22.log; then
        $DEC -b ${ENCDIR}/0812_QP22.bin --DumpBasename=${DUMPDIR}/0812_QP22 $OPTDEC  > ${DECDIR}/0812_QP22.log
        echo "[INFO] 0812_QP22 decoded"
      else
        echo "[INFO] 0812_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP22 already decoded";
 fi
fi

if (( $1 == 112 )); then
 if [ ! -f ${ENCDIR}/0812_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP24.bin $OPTENC > ${ENCDIR}/0812_QP24.log
    echo "[INFO] 0812_QP24 encoded"
    rm -f ${DECDIR}/0812_QP24.log; # force decode
 else
    echo "[CACHED] 0812_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP24.log ]; then
    if [ -f ${ENCDIR}/0812_QP24.bin -a -f ${ENCDIR}/0812_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP24.log; then
        $DEC -b ${ENCDIR}/0812_QP24.bin --DumpBasename=${DUMPDIR}/0812_QP24 $OPTDEC  > ${DECDIR}/0812_QP24.log
        echo "[INFO] 0812_QP24 decoded"
      else
        echo "[INFO] 0812_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP24 already decoded";
 fi
fi

if (( $1 == 113 )); then
 if [ ! -f ${ENCDIR}/0812_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP27.bin $OPTENC > ${ENCDIR}/0812_QP27.log
    echo "[INFO] 0812_QP27 encoded"
    rm -f ${DECDIR}/0812_QP27.log; # force decode
 else
    echo "[CACHED] 0812_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP27.log ]; then
    if [ -f ${ENCDIR}/0812_QP27.bin -a -f ${ENCDIR}/0812_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP27.log; then
        $DEC -b ${ENCDIR}/0812_QP27.bin --DumpBasename=${DUMPDIR}/0812_QP27 $OPTDEC  > ${DECDIR}/0812_QP27.log
        echo "[INFO] 0812_QP27 decoded"
      else
        echo "[INFO] 0812_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP27 already decoded";
 fi
fi

if (( $1 == 114 )); then
 if [ ! -f ${ENCDIR}/0812_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP29.bin $OPTENC > ${ENCDIR}/0812_QP29.log
    echo "[INFO] 0812_QP29 encoded"
    rm -f ${DECDIR}/0812_QP29.log; # force decode
 else
    echo "[CACHED] 0812_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP29.log ]; then
    if [ -f ${ENCDIR}/0812_QP29.bin -a -f ${ENCDIR}/0812_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP29.log; then
        $DEC -b ${ENCDIR}/0812_QP29.bin --DumpBasename=${DUMPDIR}/0812_QP29 $OPTDEC  > ${DECDIR}/0812_QP29.log
        echo "[INFO] 0812_QP29 decoded"
      else
        echo "[INFO] 0812_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP29 already decoded";
 fi
fi

if (( $1 == 115 )); then
 if [ ! -f ${ENCDIR}/0812_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP32.bin $OPTENC > ${ENCDIR}/0812_QP32.log
    echo "[INFO] 0812_QP32 encoded"
    rm -f ${DECDIR}/0812_QP32.log; # force decode
 else
    echo "[CACHED] 0812_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP32.log ]; then
    if [ -f ${ENCDIR}/0812_QP32.bin -a -f ${ENCDIR}/0812_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP32.log; then
        $DEC -b ${ENCDIR}/0812_QP32.bin --DumpBasename=${DUMPDIR}/0812_QP32 $OPTDEC  > ${DECDIR}/0812_QP32.log
        echo "[INFO] 0812_QP32 decoded"
      else
        echo "[INFO] 0812_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP32 already decoded";
 fi
fi

if (( $1 == 116 )); then
 if [ ! -f ${ENCDIR}/0812_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP34.bin $OPTENC > ${ENCDIR}/0812_QP34.log
    echo "[INFO] 0812_QP34 encoded"
    rm -f ${DECDIR}/0812_QP34.log; # force decode
 else
    echo "[CACHED] 0812_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP34.log ]; then
    if [ -f ${ENCDIR}/0812_QP34.bin -a -f ${ENCDIR}/0812_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP34.log; then
        $DEC -b ${ENCDIR}/0812_QP34.bin --DumpBasename=${DUMPDIR}/0812_QP34 $OPTDEC  > ${DECDIR}/0812_QP34.log
        echo "[INFO] 0812_QP34 decoded"
      else
        echo "[INFO] 0812_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP34 already decoded";
 fi
fi

if (( $1 == 117 )); then
 if [ ! -f ${ENCDIR}/0812_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP37.bin $OPTENC > ${ENCDIR}/0812_QP37.log
    echo "[INFO] 0812_QP37 encoded"
    rm -f ${DECDIR}/0812_QP37.log; # force decode
 else
    echo "[CACHED] 0812_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP37.log ]; then
    if [ -f ${ENCDIR}/0812_QP37.bin -a -f ${ENCDIR}/0812_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP37.log; then
        $DEC -b ${ENCDIR}/0812_QP37.bin --DumpBasename=${DUMPDIR}/0812_QP37 $OPTDEC  > ${DECDIR}/0812_QP37.log
        echo "[INFO] 0812_QP37 decoded"
      else
        echo "[INFO] 0812_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP37 already decoded";
 fi
fi

if (( $1 == 118 )); then
 if [ ! -f ${ENCDIR}/0812_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP39.bin $OPTENC > ${ENCDIR}/0812_QP39.log
    echo "[INFO] 0812_QP39 encoded"
    rm -f ${DECDIR}/0812_QP39.log; # force decode
 else
    echo "[CACHED] 0812_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP39.log ]; then
    if [ -f ${ENCDIR}/0812_QP39.bin -a -f ${ENCDIR}/0812_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP39.log; then
        $DEC -b ${ENCDIR}/0812_QP39.bin --DumpBasename=${DUMPDIR}/0812_QP39 $OPTDEC  > ${DECDIR}/0812_QP39.log
        echo "[INFO] 0812_QP39 decoded"
      else
        echo "[INFO] 0812_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP39 already decoded";
 fi
fi

if (( $1 == 119 )); then
 if [ ! -f ${ENCDIR}/0812_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0812.cfg -i ${YUVDIR}/0812.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0812_QP42.bin $OPTENC > ${ENCDIR}/0812_QP42.log
    echo "[INFO] 0812_QP42 encoded"
    rm -f ${DECDIR}/0812_QP42.log; # force decode
 else
    echo "[CACHED] 0812_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0812_QP42.log ]; then
    if [ -f ${ENCDIR}/0812_QP42.bin -a -f ${ENCDIR}/0812_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0812_QP42.log; then
        $DEC -b ${ENCDIR}/0812_QP42.bin --DumpBasename=${DUMPDIR}/0812_QP42 $OPTDEC  > ${DECDIR}/0812_QP42.log
        echo "[INFO] 0812_QP42 decoded"
      else
        echo "[INFO] 0812_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0812_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0812_QP42 already decoded";
 fi
fi

if (( $1 == 120 )); then
 if [ ! -f ${ENCDIR}/0813_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP19.bin $OPTENC > ${ENCDIR}/0813_QP19.log
    echo "[INFO] 0813_QP19 encoded"
    rm -f ${DECDIR}/0813_QP19.log; # force decode
 else
    echo "[CACHED] 0813_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP19.log ]; then
    if [ -f ${ENCDIR}/0813_QP19.bin -a -f ${ENCDIR}/0813_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP19.log; then
        $DEC -b ${ENCDIR}/0813_QP19.bin --DumpBasename=${DUMPDIR}/0813_QP19 $OPTDEC  > ${DECDIR}/0813_QP19.log
        echo "[INFO] 0813_QP19 decoded"
      else
        echo "[INFO] 0813_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP19 already decoded";
 fi
fi

if (( $1 == 121 )); then
 if [ ! -f ${ENCDIR}/0813_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP22.bin $OPTENC > ${ENCDIR}/0813_QP22.log
    echo "[INFO] 0813_QP22 encoded"
    rm -f ${DECDIR}/0813_QP22.log; # force decode
 else
    echo "[CACHED] 0813_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP22.log ]; then
    if [ -f ${ENCDIR}/0813_QP22.bin -a -f ${ENCDIR}/0813_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP22.log; then
        $DEC -b ${ENCDIR}/0813_QP22.bin --DumpBasename=${DUMPDIR}/0813_QP22 $OPTDEC  > ${DECDIR}/0813_QP22.log
        echo "[INFO] 0813_QP22 decoded"
      else
        echo "[INFO] 0813_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP22 already decoded";
 fi
fi

if (( $1 == 122 )); then
 if [ ! -f ${ENCDIR}/0813_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP24.bin $OPTENC > ${ENCDIR}/0813_QP24.log
    echo "[INFO] 0813_QP24 encoded"
    rm -f ${DECDIR}/0813_QP24.log; # force decode
 else
    echo "[CACHED] 0813_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP24.log ]; then
    if [ -f ${ENCDIR}/0813_QP24.bin -a -f ${ENCDIR}/0813_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP24.log; then
        $DEC -b ${ENCDIR}/0813_QP24.bin --DumpBasename=${DUMPDIR}/0813_QP24 $OPTDEC  > ${DECDIR}/0813_QP24.log
        echo "[INFO] 0813_QP24 decoded"
      else
        echo "[INFO] 0813_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP24 already decoded";
 fi
fi

if (( $1 == 123 )); then
 if [ ! -f ${ENCDIR}/0813_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP27.bin $OPTENC > ${ENCDIR}/0813_QP27.log
    echo "[INFO] 0813_QP27 encoded"
    rm -f ${DECDIR}/0813_QP27.log; # force decode
 else
    echo "[CACHED] 0813_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP27.log ]; then
    if [ -f ${ENCDIR}/0813_QP27.bin -a -f ${ENCDIR}/0813_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP27.log; then
        $DEC -b ${ENCDIR}/0813_QP27.bin --DumpBasename=${DUMPDIR}/0813_QP27 $OPTDEC  > ${DECDIR}/0813_QP27.log
        echo "[INFO] 0813_QP27 decoded"
      else
        echo "[INFO] 0813_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP27 already decoded";
 fi
fi

if (( $1 == 124 )); then
 if [ ! -f ${ENCDIR}/0813_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP29.bin $OPTENC > ${ENCDIR}/0813_QP29.log
    echo "[INFO] 0813_QP29 encoded"
    rm -f ${DECDIR}/0813_QP29.log; # force decode
 else
    echo "[CACHED] 0813_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP29.log ]; then
    if [ -f ${ENCDIR}/0813_QP29.bin -a -f ${ENCDIR}/0813_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP29.log; then
        $DEC -b ${ENCDIR}/0813_QP29.bin --DumpBasename=${DUMPDIR}/0813_QP29 $OPTDEC  > ${DECDIR}/0813_QP29.log
        echo "[INFO] 0813_QP29 decoded"
      else
        echo "[INFO] 0813_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP29 already decoded";
 fi
fi

if (( $1 == 125 )); then
 if [ ! -f ${ENCDIR}/0813_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP32.bin $OPTENC > ${ENCDIR}/0813_QP32.log
    echo "[INFO] 0813_QP32 encoded"
    rm -f ${DECDIR}/0813_QP32.log; # force decode
 else
    echo "[CACHED] 0813_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP32.log ]; then
    if [ -f ${ENCDIR}/0813_QP32.bin -a -f ${ENCDIR}/0813_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP32.log; then
        $DEC -b ${ENCDIR}/0813_QP32.bin --DumpBasename=${DUMPDIR}/0813_QP32 $OPTDEC  > ${DECDIR}/0813_QP32.log
        echo "[INFO] 0813_QP32 decoded"
      else
        echo "[INFO] 0813_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP32 already decoded";
 fi
fi

if (( $1 == 126 )); then
 if [ ! -f ${ENCDIR}/0813_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP34.bin $OPTENC > ${ENCDIR}/0813_QP34.log
    echo "[INFO] 0813_QP34 encoded"
    rm -f ${DECDIR}/0813_QP34.log; # force decode
 else
    echo "[CACHED] 0813_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP34.log ]; then
    if [ -f ${ENCDIR}/0813_QP34.bin -a -f ${ENCDIR}/0813_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP34.log; then
        $DEC -b ${ENCDIR}/0813_QP34.bin --DumpBasename=${DUMPDIR}/0813_QP34 $OPTDEC  > ${DECDIR}/0813_QP34.log
        echo "[INFO] 0813_QP34 decoded"
      else
        echo "[INFO] 0813_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP34 already decoded";
 fi
fi

if (( $1 == 127 )); then
 if [ ! -f ${ENCDIR}/0813_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP37.bin $OPTENC > ${ENCDIR}/0813_QP37.log
    echo "[INFO] 0813_QP37 encoded"
    rm -f ${DECDIR}/0813_QP37.log; # force decode
 else
    echo "[CACHED] 0813_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP37.log ]; then
    if [ -f ${ENCDIR}/0813_QP37.bin -a -f ${ENCDIR}/0813_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP37.log; then
        $DEC -b ${ENCDIR}/0813_QP37.bin --DumpBasename=${DUMPDIR}/0813_QP37 $OPTDEC  > ${DECDIR}/0813_QP37.log
        echo "[INFO] 0813_QP37 decoded"
      else
        echo "[INFO] 0813_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP37 already decoded";
 fi
fi

if (( $1 == 128 )); then
 if [ ! -f ${ENCDIR}/0813_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP39.bin $OPTENC > ${ENCDIR}/0813_QP39.log
    echo "[INFO] 0813_QP39 encoded"
    rm -f ${DECDIR}/0813_QP39.log; # force decode
 else
    echo "[CACHED] 0813_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP39.log ]; then
    if [ -f ${ENCDIR}/0813_QP39.bin -a -f ${ENCDIR}/0813_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP39.log; then
        $DEC -b ${ENCDIR}/0813_QP39.bin --DumpBasename=${DUMPDIR}/0813_QP39 $OPTDEC  > ${DECDIR}/0813_QP39.log
        echo "[INFO] 0813_QP39 decoded"
      else
        echo "[INFO] 0813_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP39 already decoded";
 fi
fi

if (( $1 == 129 )); then
 if [ ! -f ${ENCDIR}/0813_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0813.cfg -i ${YUVDIR}/0813.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0813_QP42.bin $OPTENC > ${ENCDIR}/0813_QP42.log
    echo "[INFO] 0813_QP42 encoded"
    rm -f ${DECDIR}/0813_QP42.log; # force decode
 else
    echo "[CACHED] 0813_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0813_QP42.log ]; then
    if [ -f ${ENCDIR}/0813_QP42.bin -a -f ${ENCDIR}/0813_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0813_QP42.log; then
        $DEC -b ${ENCDIR}/0813_QP42.bin --DumpBasename=${DUMPDIR}/0813_QP42 $OPTDEC  > ${DECDIR}/0813_QP42.log
        echo "[INFO] 0813_QP42 decoded"
      else
        echo "[INFO] 0813_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0813_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0813_QP42 already decoded";
 fi
fi

if (( $1 == 130 )); then
 if [ ! -f ${ENCDIR}/0814_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP19.bin $OPTENC > ${ENCDIR}/0814_QP19.log
    echo "[INFO] 0814_QP19 encoded"
    rm -f ${DECDIR}/0814_QP19.log; # force decode
 else
    echo "[CACHED] 0814_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP19.log ]; then
    if [ -f ${ENCDIR}/0814_QP19.bin -a -f ${ENCDIR}/0814_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP19.log; then
        $DEC -b ${ENCDIR}/0814_QP19.bin --DumpBasename=${DUMPDIR}/0814_QP19 $OPTDEC  > ${DECDIR}/0814_QP19.log
        echo "[INFO] 0814_QP19 decoded"
      else
        echo "[INFO] 0814_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP19 already decoded";
 fi
fi

if (( $1 == 131 )); then
 if [ ! -f ${ENCDIR}/0814_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP22.bin $OPTENC > ${ENCDIR}/0814_QP22.log
    echo "[INFO] 0814_QP22 encoded"
    rm -f ${DECDIR}/0814_QP22.log; # force decode
 else
    echo "[CACHED] 0814_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP22.log ]; then
    if [ -f ${ENCDIR}/0814_QP22.bin -a -f ${ENCDIR}/0814_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP22.log; then
        $DEC -b ${ENCDIR}/0814_QP22.bin --DumpBasename=${DUMPDIR}/0814_QP22 $OPTDEC  > ${DECDIR}/0814_QP22.log
        echo "[INFO] 0814_QP22 decoded"
      else
        echo "[INFO] 0814_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP22 already decoded";
 fi
fi

if (( $1 == 132 )); then
 if [ ! -f ${ENCDIR}/0814_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP24.bin $OPTENC > ${ENCDIR}/0814_QP24.log
    echo "[INFO] 0814_QP24 encoded"
    rm -f ${DECDIR}/0814_QP24.log; # force decode
 else
    echo "[CACHED] 0814_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP24.log ]; then
    if [ -f ${ENCDIR}/0814_QP24.bin -a -f ${ENCDIR}/0814_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP24.log; then
        $DEC -b ${ENCDIR}/0814_QP24.bin --DumpBasename=${DUMPDIR}/0814_QP24 $OPTDEC  > ${DECDIR}/0814_QP24.log
        echo "[INFO] 0814_QP24 decoded"
      else
        echo "[INFO] 0814_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP24 already decoded";
 fi
fi

if (( $1 == 133 )); then
 if [ ! -f ${ENCDIR}/0814_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP27.bin $OPTENC > ${ENCDIR}/0814_QP27.log
    echo "[INFO] 0814_QP27 encoded"
    rm -f ${DECDIR}/0814_QP27.log; # force decode
 else
    echo "[CACHED] 0814_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP27.log ]; then
    if [ -f ${ENCDIR}/0814_QP27.bin -a -f ${ENCDIR}/0814_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP27.log; then
        $DEC -b ${ENCDIR}/0814_QP27.bin --DumpBasename=${DUMPDIR}/0814_QP27 $OPTDEC  > ${DECDIR}/0814_QP27.log
        echo "[INFO] 0814_QP27 decoded"
      else
        echo "[INFO] 0814_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP27 already decoded";
 fi
fi

if (( $1 == 134 )); then
 if [ ! -f ${ENCDIR}/0814_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP29.bin $OPTENC > ${ENCDIR}/0814_QP29.log
    echo "[INFO] 0814_QP29 encoded"
    rm -f ${DECDIR}/0814_QP29.log; # force decode
 else
    echo "[CACHED] 0814_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP29.log ]; then
    if [ -f ${ENCDIR}/0814_QP29.bin -a -f ${ENCDIR}/0814_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP29.log; then
        $DEC -b ${ENCDIR}/0814_QP29.bin --DumpBasename=${DUMPDIR}/0814_QP29 $OPTDEC  > ${DECDIR}/0814_QP29.log
        echo "[INFO] 0814_QP29 decoded"
      else
        echo "[INFO] 0814_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP29 already decoded";
 fi
fi

if (( $1 == 135 )); then
 if [ ! -f ${ENCDIR}/0814_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP32.bin $OPTENC > ${ENCDIR}/0814_QP32.log
    echo "[INFO] 0814_QP32 encoded"
    rm -f ${DECDIR}/0814_QP32.log; # force decode
 else
    echo "[CACHED] 0814_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP32.log ]; then
    if [ -f ${ENCDIR}/0814_QP32.bin -a -f ${ENCDIR}/0814_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP32.log; then
        $DEC -b ${ENCDIR}/0814_QP32.bin --DumpBasename=${DUMPDIR}/0814_QP32 $OPTDEC  > ${DECDIR}/0814_QP32.log
        echo "[INFO] 0814_QP32 decoded"
      else
        echo "[INFO] 0814_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP32 already decoded";
 fi
fi

if (( $1 == 136 )); then
 if [ ! -f ${ENCDIR}/0814_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP34.bin $OPTENC > ${ENCDIR}/0814_QP34.log
    echo "[INFO] 0814_QP34 encoded"
    rm -f ${DECDIR}/0814_QP34.log; # force decode
 else
    echo "[CACHED] 0814_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP34.log ]; then
    if [ -f ${ENCDIR}/0814_QP34.bin -a -f ${ENCDIR}/0814_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP34.log; then
        $DEC -b ${ENCDIR}/0814_QP34.bin --DumpBasename=${DUMPDIR}/0814_QP34 $OPTDEC  > ${DECDIR}/0814_QP34.log
        echo "[INFO] 0814_QP34 decoded"
      else
        echo "[INFO] 0814_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP34 already decoded";
 fi
fi

if (( $1 == 137 )); then
 if [ ! -f ${ENCDIR}/0814_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP37.bin $OPTENC > ${ENCDIR}/0814_QP37.log
    echo "[INFO] 0814_QP37 encoded"
    rm -f ${DECDIR}/0814_QP37.log; # force decode
 else
    echo "[CACHED] 0814_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP37.log ]; then
    if [ -f ${ENCDIR}/0814_QP37.bin -a -f ${ENCDIR}/0814_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP37.log; then
        $DEC -b ${ENCDIR}/0814_QP37.bin --DumpBasename=${DUMPDIR}/0814_QP37 $OPTDEC  > ${DECDIR}/0814_QP37.log
        echo "[INFO] 0814_QP37 decoded"
      else
        echo "[INFO] 0814_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP37 already decoded";
 fi
fi

if (( $1 == 138 )); then
 if [ ! -f ${ENCDIR}/0814_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP39.bin $OPTENC > ${ENCDIR}/0814_QP39.log
    echo "[INFO] 0814_QP39 encoded"
    rm -f ${DECDIR}/0814_QP39.log; # force decode
 else
    echo "[CACHED] 0814_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP39.log ]; then
    if [ -f ${ENCDIR}/0814_QP39.bin -a -f ${ENCDIR}/0814_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP39.log; then
        $DEC -b ${ENCDIR}/0814_QP39.bin --DumpBasename=${DUMPDIR}/0814_QP39 $OPTDEC  > ${DECDIR}/0814_QP39.log
        echo "[INFO] 0814_QP39 decoded"
      else
        echo "[INFO] 0814_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP39 already decoded";
 fi
fi

if (( $1 == 139 )); then
 if [ ! -f ${ENCDIR}/0814_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0814.cfg -i ${YUVDIR}/0814.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0814_QP42.bin $OPTENC > ${ENCDIR}/0814_QP42.log
    echo "[INFO] 0814_QP42 encoded"
    rm -f ${DECDIR}/0814_QP42.log; # force decode
 else
    echo "[CACHED] 0814_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0814_QP42.log ]; then
    if [ -f ${ENCDIR}/0814_QP42.bin -a -f ${ENCDIR}/0814_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0814_QP42.log; then
        $DEC -b ${ENCDIR}/0814_QP42.bin --DumpBasename=${DUMPDIR}/0814_QP42 $OPTDEC  > ${DECDIR}/0814_QP42.log
        echo "[INFO] 0814_QP42 decoded"
      else
        echo "[INFO] 0814_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0814_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0814_QP42 already decoded";
 fi
fi

if (( $1 == 140 )); then
 if [ ! -f ${ENCDIR}/0815_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP19.bin $OPTENC > ${ENCDIR}/0815_QP19.log
    echo "[INFO] 0815_QP19 encoded"
    rm -f ${DECDIR}/0815_QP19.log; # force decode
 else
    echo "[CACHED] 0815_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP19.log ]; then
    if [ -f ${ENCDIR}/0815_QP19.bin -a -f ${ENCDIR}/0815_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP19.log; then
        $DEC -b ${ENCDIR}/0815_QP19.bin --DumpBasename=${DUMPDIR}/0815_QP19 $OPTDEC  > ${DECDIR}/0815_QP19.log
        echo "[INFO] 0815_QP19 decoded"
      else
        echo "[INFO] 0815_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP19 already decoded";
 fi
fi

if (( $1 == 141 )); then
 if [ ! -f ${ENCDIR}/0815_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP22.bin $OPTENC > ${ENCDIR}/0815_QP22.log
    echo "[INFO] 0815_QP22 encoded"
    rm -f ${DECDIR}/0815_QP22.log; # force decode
 else
    echo "[CACHED] 0815_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP22.log ]; then
    if [ -f ${ENCDIR}/0815_QP22.bin -a -f ${ENCDIR}/0815_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP22.log; then
        $DEC -b ${ENCDIR}/0815_QP22.bin --DumpBasename=${DUMPDIR}/0815_QP22 $OPTDEC  > ${DECDIR}/0815_QP22.log
        echo "[INFO] 0815_QP22 decoded"
      else
        echo "[INFO] 0815_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP22 already decoded";
 fi
fi

if (( $1 == 142 )); then
 if [ ! -f ${ENCDIR}/0815_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP24.bin $OPTENC > ${ENCDIR}/0815_QP24.log
    echo "[INFO] 0815_QP24 encoded"
    rm -f ${DECDIR}/0815_QP24.log; # force decode
 else
    echo "[CACHED] 0815_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP24.log ]; then
    if [ -f ${ENCDIR}/0815_QP24.bin -a -f ${ENCDIR}/0815_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP24.log; then
        $DEC -b ${ENCDIR}/0815_QP24.bin --DumpBasename=${DUMPDIR}/0815_QP24 $OPTDEC  > ${DECDIR}/0815_QP24.log
        echo "[INFO] 0815_QP24 decoded"
      else
        echo "[INFO] 0815_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP24 already decoded";
 fi
fi

if (( $1 == 143 )); then
 if [ ! -f ${ENCDIR}/0815_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP27.bin $OPTENC > ${ENCDIR}/0815_QP27.log
    echo "[INFO] 0815_QP27 encoded"
    rm -f ${DECDIR}/0815_QP27.log; # force decode
 else
    echo "[CACHED] 0815_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP27.log ]; then
    if [ -f ${ENCDIR}/0815_QP27.bin -a -f ${ENCDIR}/0815_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP27.log; then
        $DEC -b ${ENCDIR}/0815_QP27.bin --DumpBasename=${DUMPDIR}/0815_QP27 $OPTDEC  > ${DECDIR}/0815_QP27.log
        echo "[INFO] 0815_QP27 decoded"
      else
        echo "[INFO] 0815_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP27 already decoded";
 fi
fi

if (( $1 == 144 )); then
 if [ ! -f ${ENCDIR}/0815_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP29.bin $OPTENC > ${ENCDIR}/0815_QP29.log
    echo "[INFO] 0815_QP29 encoded"
    rm -f ${DECDIR}/0815_QP29.log; # force decode
 else
    echo "[CACHED] 0815_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP29.log ]; then
    if [ -f ${ENCDIR}/0815_QP29.bin -a -f ${ENCDIR}/0815_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP29.log; then
        $DEC -b ${ENCDIR}/0815_QP29.bin --DumpBasename=${DUMPDIR}/0815_QP29 $OPTDEC  > ${DECDIR}/0815_QP29.log
        echo "[INFO] 0815_QP29 decoded"
      else
        echo "[INFO] 0815_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP29 already decoded";
 fi
fi

if (( $1 == 145 )); then
 if [ ! -f ${ENCDIR}/0815_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP32.bin $OPTENC > ${ENCDIR}/0815_QP32.log
    echo "[INFO] 0815_QP32 encoded"
    rm -f ${DECDIR}/0815_QP32.log; # force decode
 else
    echo "[CACHED] 0815_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP32.log ]; then
    if [ -f ${ENCDIR}/0815_QP32.bin -a -f ${ENCDIR}/0815_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP32.log; then
        $DEC -b ${ENCDIR}/0815_QP32.bin --DumpBasename=${DUMPDIR}/0815_QP32 $OPTDEC  > ${DECDIR}/0815_QP32.log
        echo "[INFO] 0815_QP32 decoded"
      else
        echo "[INFO] 0815_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP32 already decoded";
 fi
fi

if (( $1 == 146 )); then
 if [ ! -f ${ENCDIR}/0815_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP34.bin $OPTENC > ${ENCDIR}/0815_QP34.log
    echo "[INFO] 0815_QP34 encoded"
    rm -f ${DECDIR}/0815_QP34.log; # force decode
 else
    echo "[CACHED] 0815_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP34.log ]; then
    if [ -f ${ENCDIR}/0815_QP34.bin -a -f ${ENCDIR}/0815_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP34.log; then
        $DEC -b ${ENCDIR}/0815_QP34.bin --DumpBasename=${DUMPDIR}/0815_QP34 $OPTDEC  > ${DECDIR}/0815_QP34.log
        echo "[INFO] 0815_QP34 decoded"
      else
        echo "[INFO] 0815_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP34 already decoded";
 fi
fi

if (( $1 == 147 )); then
 if [ ! -f ${ENCDIR}/0815_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP37.bin $OPTENC > ${ENCDIR}/0815_QP37.log
    echo "[INFO] 0815_QP37 encoded"
    rm -f ${DECDIR}/0815_QP37.log; # force decode
 else
    echo "[CACHED] 0815_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP37.log ]; then
    if [ -f ${ENCDIR}/0815_QP37.bin -a -f ${ENCDIR}/0815_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP37.log; then
        $DEC -b ${ENCDIR}/0815_QP37.bin --DumpBasename=${DUMPDIR}/0815_QP37 $OPTDEC  > ${DECDIR}/0815_QP37.log
        echo "[INFO] 0815_QP37 decoded"
      else
        echo "[INFO] 0815_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP37 already decoded";
 fi
fi

if (( $1 == 148 )); then
 if [ ! -f ${ENCDIR}/0815_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP39.bin $OPTENC > ${ENCDIR}/0815_QP39.log
    echo "[INFO] 0815_QP39 encoded"
    rm -f ${DECDIR}/0815_QP39.log; # force decode
 else
    echo "[CACHED] 0815_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP39.log ]; then
    if [ -f ${ENCDIR}/0815_QP39.bin -a -f ${ENCDIR}/0815_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP39.log; then
        $DEC -b ${ENCDIR}/0815_QP39.bin --DumpBasename=${DUMPDIR}/0815_QP39 $OPTDEC  > ${DECDIR}/0815_QP39.log
        echo "[INFO] 0815_QP39 decoded"
      else
        echo "[INFO] 0815_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP39 already decoded";
 fi
fi

if (( $1 == 149 )); then
 if [ ! -f ${ENCDIR}/0815_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0815.cfg -i ${YUVDIR}/0815.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0815_QP42.bin $OPTENC > ${ENCDIR}/0815_QP42.log
    echo "[INFO] 0815_QP42 encoded"
    rm -f ${DECDIR}/0815_QP42.log; # force decode
 else
    echo "[CACHED] 0815_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0815_QP42.log ]; then
    if [ -f ${ENCDIR}/0815_QP42.bin -a -f ${ENCDIR}/0815_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0815_QP42.log; then
        $DEC -b ${ENCDIR}/0815_QP42.bin --DumpBasename=${DUMPDIR}/0815_QP42 $OPTDEC  > ${DECDIR}/0815_QP42.log
        echo "[INFO] 0815_QP42 decoded"
      else
        echo "[INFO] 0815_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0815_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0815_QP42 already decoded";
 fi
fi

if (( $1 == 150 )); then
 if [ ! -f ${ENCDIR}/0816_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP19.bin $OPTENC > ${ENCDIR}/0816_QP19.log
    echo "[INFO] 0816_QP19 encoded"
    rm -f ${DECDIR}/0816_QP19.log; # force decode
 else
    echo "[CACHED] 0816_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP19.log ]; then
    if [ -f ${ENCDIR}/0816_QP19.bin -a -f ${ENCDIR}/0816_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP19.log; then
        $DEC -b ${ENCDIR}/0816_QP19.bin --DumpBasename=${DUMPDIR}/0816_QP19 $OPTDEC  > ${DECDIR}/0816_QP19.log
        echo "[INFO] 0816_QP19 decoded"
      else
        echo "[INFO] 0816_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP19 already decoded";
 fi
fi

if (( $1 == 151 )); then
 if [ ! -f ${ENCDIR}/0816_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP22.bin $OPTENC > ${ENCDIR}/0816_QP22.log
    echo "[INFO] 0816_QP22 encoded"
    rm -f ${DECDIR}/0816_QP22.log; # force decode
 else
    echo "[CACHED] 0816_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP22.log ]; then
    if [ -f ${ENCDIR}/0816_QP22.bin -a -f ${ENCDIR}/0816_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP22.log; then
        $DEC -b ${ENCDIR}/0816_QP22.bin --DumpBasename=${DUMPDIR}/0816_QP22 $OPTDEC  > ${DECDIR}/0816_QP22.log
        echo "[INFO] 0816_QP22 decoded"
      else
        echo "[INFO] 0816_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP22 already decoded";
 fi
fi

if (( $1 == 152 )); then
 if [ ! -f ${ENCDIR}/0816_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP24.bin $OPTENC > ${ENCDIR}/0816_QP24.log
    echo "[INFO] 0816_QP24 encoded"
    rm -f ${DECDIR}/0816_QP24.log; # force decode
 else
    echo "[CACHED] 0816_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP24.log ]; then
    if [ -f ${ENCDIR}/0816_QP24.bin -a -f ${ENCDIR}/0816_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP24.log; then
        $DEC -b ${ENCDIR}/0816_QP24.bin --DumpBasename=${DUMPDIR}/0816_QP24 $OPTDEC  > ${DECDIR}/0816_QP24.log
        echo "[INFO] 0816_QP24 decoded"
      else
        echo "[INFO] 0816_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP24 already decoded";
 fi
fi

if (( $1 == 153 )); then
 if [ ! -f ${ENCDIR}/0816_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP27.bin $OPTENC > ${ENCDIR}/0816_QP27.log
    echo "[INFO] 0816_QP27 encoded"
    rm -f ${DECDIR}/0816_QP27.log; # force decode
 else
    echo "[CACHED] 0816_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP27.log ]; then
    if [ -f ${ENCDIR}/0816_QP27.bin -a -f ${ENCDIR}/0816_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP27.log; then
        $DEC -b ${ENCDIR}/0816_QP27.bin --DumpBasename=${DUMPDIR}/0816_QP27 $OPTDEC  > ${DECDIR}/0816_QP27.log
        echo "[INFO] 0816_QP27 decoded"
      else
        echo "[INFO] 0816_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP27 already decoded";
 fi
fi

if (( $1 == 154 )); then
 if [ ! -f ${ENCDIR}/0816_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP29.bin $OPTENC > ${ENCDIR}/0816_QP29.log
    echo "[INFO] 0816_QP29 encoded"
    rm -f ${DECDIR}/0816_QP29.log; # force decode
 else
    echo "[CACHED] 0816_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP29.log ]; then
    if [ -f ${ENCDIR}/0816_QP29.bin -a -f ${ENCDIR}/0816_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP29.log; then
        $DEC -b ${ENCDIR}/0816_QP29.bin --DumpBasename=${DUMPDIR}/0816_QP29 $OPTDEC  > ${DECDIR}/0816_QP29.log
        echo "[INFO] 0816_QP29 decoded"
      else
        echo "[INFO] 0816_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP29 already decoded";
 fi
fi

if (( $1 == 155 )); then
 if [ ! -f ${ENCDIR}/0816_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP32.bin $OPTENC > ${ENCDIR}/0816_QP32.log
    echo "[INFO] 0816_QP32 encoded"
    rm -f ${DECDIR}/0816_QP32.log; # force decode
 else
    echo "[CACHED] 0816_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP32.log ]; then
    if [ -f ${ENCDIR}/0816_QP32.bin -a -f ${ENCDIR}/0816_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP32.log; then
        $DEC -b ${ENCDIR}/0816_QP32.bin --DumpBasename=${DUMPDIR}/0816_QP32 $OPTDEC  > ${DECDIR}/0816_QP32.log
        echo "[INFO] 0816_QP32 decoded"
      else
        echo "[INFO] 0816_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP32 already decoded";
 fi
fi

if (( $1 == 156 )); then
 if [ ! -f ${ENCDIR}/0816_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP34.bin $OPTENC > ${ENCDIR}/0816_QP34.log
    echo "[INFO] 0816_QP34 encoded"
    rm -f ${DECDIR}/0816_QP34.log; # force decode
 else
    echo "[CACHED] 0816_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP34.log ]; then
    if [ -f ${ENCDIR}/0816_QP34.bin -a -f ${ENCDIR}/0816_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP34.log; then
        $DEC -b ${ENCDIR}/0816_QP34.bin --DumpBasename=${DUMPDIR}/0816_QP34 $OPTDEC  > ${DECDIR}/0816_QP34.log
        echo "[INFO] 0816_QP34 decoded"
      else
        echo "[INFO] 0816_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP34 already decoded";
 fi
fi

if (( $1 == 157 )); then
 if [ ! -f ${ENCDIR}/0816_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP37.bin $OPTENC > ${ENCDIR}/0816_QP37.log
    echo "[INFO] 0816_QP37 encoded"
    rm -f ${DECDIR}/0816_QP37.log; # force decode
 else
    echo "[CACHED] 0816_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP37.log ]; then
    if [ -f ${ENCDIR}/0816_QP37.bin -a -f ${ENCDIR}/0816_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP37.log; then
        $DEC -b ${ENCDIR}/0816_QP37.bin --DumpBasename=${DUMPDIR}/0816_QP37 $OPTDEC  > ${DECDIR}/0816_QP37.log
        echo "[INFO] 0816_QP37 decoded"
      else
        echo "[INFO] 0816_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP37 already decoded";
 fi
fi

if (( $1 == 158 )); then
 if [ ! -f ${ENCDIR}/0816_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP39.bin $OPTENC > ${ENCDIR}/0816_QP39.log
    echo "[INFO] 0816_QP39 encoded"
    rm -f ${DECDIR}/0816_QP39.log; # force decode
 else
    echo "[CACHED] 0816_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP39.log ]; then
    if [ -f ${ENCDIR}/0816_QP39.bin -a -f ${ENCDIR}/0816_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP39.log; then
        $DEC -b ${ENCDIR}/0816_QP39.bin --DumpBasename=${DUMPDIR}/0816_QP39 $OPTDEC  > ${DECDIR}/0816_QP39.log
        echo "[INFO] 0816_QP39 decoded"
      else
        echo "[INFO] 0816_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP39 already decoded";
 fi
fi

if (( $1 == 159 )); then
 if [ ! -f ${ENCDIR}/0816_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0816.cfg -i ${YUVDIR}/0816.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0816_QP42.bin $OPTENC > ${ENCDIR}/0816_QP42.log
    echo "[INFO] 0816_QP42 encoded"
    rm -f ${DECDIR}/0816_QP42.log; # force decode
 else
    echo "[CACHED] 0816_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0816_QP42.log ]; then
    if [ -f ${ENCDIR}/0816_QP42.bin -a -f ${ENCDIR}/0816_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0816_QP42.log; then
        $DEC -b ${ENCDIR}/0816_QP42.bin --DumpBasename=${DUMPDIR}/0816_QP42 $OPTDEC  > ${DECDIR}/0816_QP42.log
        echo "[INFO] 0816_QP42 decoded"
      else
        echo "[INFO] 0816_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0816_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0816_QP42 already decoded";
 fi
fi

if (( $1 == 160 )); then
 if [ ! -f ${ENCDIR}/0817_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP19.bin $OPTENC > ${ENCDIR}/0817_QP19.log
    echo "[INFO] 0817_QP19 encoded"
    rm -f ${DECDIR}/0817_QP19.log; # force decode
 else
    echo "[CACHED] 0817_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP19.log ]; then
    if [ -f ${ENCDIR}/0817_QP19.bin -a -f ${ENCDIR}/0817_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP19.log; then
        $DEC -b ${ENCDIR}/0817_QP19.bin --DumpBasename=${DUMPDIR}/0817_QP19 $OPTDEC  > ${DECDIR}/0817_QP19.log
        echo "[INFO] 0817_QP19 decoded"
      else
        echo "[INFO] 0817_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP19 already decoded";
 fi
fi

if (( $1 == 161 )); then
 if [ ! -f ${ENCDIR}/0817_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP22.bin $OPTENC > ${ENCDIR}/0817_QP22.log
    echo "[INFO] 0817_QP22 encoded"
    rm -f ${DECDIR}/0817_QP22.log; # force decode
 else
    echo "[CACHED] 0817_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP22.log ]; then
    if [ -f ${ENCDIR}/0817_QP22.bin -a -f ${ENCDIR}/0817_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP22.log; then
        $DEC -b ${ENCDIR}/0817_QP22.bin --DumpBasename=${DUMPDIR}/0817_QP22 $OPTDEC  > ${DECDIR}/0817_QP22.log
        echo "[INFO] 0817_QP22 decoded"
      else
        echo "[INFO] 0817_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP22 already decoded";
 fi
fi

if (( $1 == 162 )); then
 if [ ! -f ${ENCDIR}/0817_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP24.bin $OPTENC > ${ENCDIR}/0817_QP24.log
    echo "[INFO] 0817_QP24 encoded"
    rm -f ${DECDIR}/0817_QP24.log; # force decode
 else
    echo "[CACHED] 0817_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP24.log ]; then
    if [ -f ${ENCDIR}/0817_QP24.bin -a -f ${ENCDIR}/0817_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP24.log; then
        $DEC -b ${ENCDIR}/0817_QP24.bin --DumpBasename=${DUMPDIR}/0817_QP24 $OPTDEC  > ${DECDIR}/0817_QP24.log
        echo "[INFO] 0817_QP24 decoded"
      else
        echo "[INFO] 0817_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP24 already decoded";
 fi
fi

if (( $1 == 163 )); then
 if [ ! -f ${ENCDIR}/0817_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP27.bin $OPTENC > ${ENCDIR}/0817_QP27.log
    echo "[INFO] 0817_QP27 encoded"
    rm -f ${DECDIR}/0817_QP27.log; # force decode
 else
    echo "[CACHED] 0817_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP27.log ]; then
    if [ -f ${ENCDIR}/0817_QP27.bin -a -f ${ENCDIR}/0817_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP27.log; then
        $DEC -b ${ENCDIR}/0817_QP27.bin --DumpBasename=${DUMPDIR}/0817_QP27 $OPTDEC  > ${DECDIR}/0817_QP27.log
        echo "[INFO] 0817_QP27 decoded"
      else
        echo "[INFO] 0817_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP27 already decoded";
 fi
fi

if (( $1 == 164 )); then
 if [ ! -f ${ENCDIR}/0817_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP29.bin $OPTENC > ${ENCDIR}/0817_QP29.log
    echo "[INFO] 0817_QP29 encoded"
    rm -f ${DECDIR}/0817_QP29.log; # force decode
 else
    echo "[CACHED] 0817_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP29.log ]; then
    if [ -f ${ENCDIR}/0817_QP29.bin -a -f ${ENCDIR}/0817_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP29.log; then
        $DEC -b ${ENCDIR}/0817_QP29.bin --DumpBasename=${DUMPDIR}/0817_QP29 $OPTDEC  > ${DECDIR}/0817_QP29.log
        echo "[INFO] 0817_QP29 decoded"
      else
        echo "[INFO] 0817_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP29 already decoded";
 fi
fi

if (( $1 == 165 )); then
 if [ ! -f ${ENCDIR}/0817_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP32.bin $OPTENC > ${ENCDIR}/0817_QP32.log
    echo "[INFO] 0817_QP32 encoded"
    rm -f ${DECDIR}/0817_QP32.log; # force decode
 else
    echo "[CACHED] 0817_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP32.log ]; then
    if [ -f ${ENCDIR}/0817_QP32.bin -a -f ${ENCDIR}/0817_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP32.log; then
        $DEC -b ${ENCDIR}/0817_QP32.bin --DumpBasename=${DUMPDIR}/0817_QP32 $OPTDEC  > ${DECDIR}/0817_QP32.log
        echo "[INFO] 0817_QP32 decoded"
      else
        echo "[INFO] 0817_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP32 already decoded";
 fi
fi

if (( $1 == 166 )); then
 if [ ! -f ${ENCDIR}/0817_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP34.bin $OPTENC > ${ENCDIR}/0817_QP34.log
    echo "[INFO] 0817_QP34 encoded"
    rm -f ${DECDIR}/0817_QP34.log; # force decode
 else
    echo "[CACHED] 0817_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP34.log ]; then
    if [ -f ${ENCDIR}/0817_QP34.bin -a -f ${ENCDIR}/0817_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP34.log; then
        $DEC -b ${ENCDIR}/0817_QP34.bin --DumpBasename=${DUMPDIR}/0817_QP34 $OPTDEC  > ${DECDIR}/0817_QP34.log
        echo "[INFO] 0817_QP34 decoded"
      else
        echo "[INFO] 0817_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP34 already decoded";
 fi
fi

if (( $1 == 167 )); then
 if [ ! -f ${ENCDIR}/0817_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP37.bin $OPTENC > ${ENCDIR}/0817_QP37.log
    echo "[INFO] 0817_QP37 encoded"
    rm -f ${DECDIR}/0817_QP37.log; # force decode
 else
    echo "[CACHED] 0817_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP37.log ]; then
    if [ -f ${ENCDIR}/0817_QP37.bin -a -f ${ENCDIR}/0817_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP37.log; then
        $DEC -b ${ENCDIR}/0817_QP37.bin --DumpBasename=${DUMPDIR}/0817_QP37 $OPTDEC  > ${DECDIR}/0817_QP37.log
        echo "[INFO] 0817_QP37 decoded"
      else
        echo "[INFO] 0817_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP37 already decoded";
 fi
fi

if (( $1 == 168 )); then
 if [ ! -f ${ENCDIR}/0817_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP39.bin $OPTENC > ${ENCDIR}/0817_QP39.log
    echo "[INFO] 0817_QP39 encoded"
    rm -f ${DECDIR}/0817_QP39.log; # force decode
 else
    echo "[CACHED] 0817_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP39.log ]; then
    if [ -f ${ENCDIR}/0817_QP39.bin -a -f ${ENCDIR}/0817_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP39.log; then
        $DEC -b ${ENCDIR}/0817_QP39.bin --DumpBasename=${DUMPDIR}/0817_QP39 $OPTDEC  > ${DECDIR}/0817_QP39.log
        echo "[INFO] 0817_QP39 decoded"
      else
        echo "[INFO] 0817_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP39 already decoded";
 fi
fi

if (( $1 == 169 )); then
 if [ ! -f ${ENCDIR}/0817_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0817.cfg -i ${YUVDIR}/0817.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0817_QP42.bin $OPTENC > ${ENCDIR}/0817_QP42.log
    echo "[INFO] 0817_QP42 encoded"
    rm -f ${DECDIR}/0817_QP42.log; # force decode
 else
    echo "[CACHED] 0817_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0817_QP42.log ]; then
    if [ -f ${ENCDIR}/0817_QP42.bin -a -f ${ENCDIR}/0817_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0817_QP42.log; then
        $DEC -b ${ENCDIR}/0817_QP42.bin --DumpBasename=${DUMPDIR}/0817_QP42 $OPTDEC  > ${DECDIR}/0817_QP42.log
        echo "[INFO] 0817_QP42 decoded"
      else
        echo "[INFO] 0817_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0817_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0817_QP42 already decoded";
 fi
fi

if (( $1 == 170 )); then
 if [ ! -f ${ENCDIR}/0818_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP19.bin $OPTENC > ${ENCDIR}/0818_QP19.log
    echo "[INFO] 0818_QP19 encoded"
    rm -f ${DECDIR}/0818_QP19.log; # force decode
 else
    echo "[CACHED] 0818_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP19.log ]; then
    if [ -f ${ENCDIR}/0818_QP19.bin -a -f ${ENCDIR}/0818_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP19.log; then
        $DEC -b ${ENCDIR}/0818_QP19.bin --DumpBasename=${DUMPDIR}/0818_QP19 $OPTDEC  > ${DECDIR}/0818_QP19.log
        echo "[INFO] 0818_QP19 decoded"
      else
        echo "[INFO] 0818_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP19 already decoded";
 fi
fi

if (( $1 == 171 )); then
 if [ ! -f ${ENCDIR}/0818_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP22.bin $OPTENC > ${ENCDIR}/0818_QP22.log
    echo "[INFO] 0818_QP22 encoded"
    rm -f ${DECDIR}/0818_QP22.log; # force decode
 else
    echo "[CACHED] 0818_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP22.log ]; then
    if [ -f ${ENCDIR}/0818_QP22.bin -a -f ${ENCDIR}/0818_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP22.log; then
        $DEC -b ${ENCDIR}/0818_QP22.bin --DumpBasename=${DUMPDIR}/0818_QP22 $OPTDEC  > ${DECDIR}/0818_QP22.log
        echo "[INFO] 0818_QP22 decoded"
      else
        echo "[INFO] 0818_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP22 already decoded";
 fi
fi

if (( $1 == 172 )); then
 if [ ! -f ${ENCDIR}/0818_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP24.bin $OPTENC > ${ENCDIR}/0818_QP24.log
    echo "[INFO] 0818_QP24 encoded"
    rm -f ${DECDIR}/0818_QP24.log; # force decode
 else
    echo "[CACHED] 0818_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP24.log ]; then
    if [ -f ${ENCDIR}/0818_QP24.bin -a -f ${ENCDIR}/0818_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP24.log; then
        $DEC -b ${ENCDIR}/0818_QP24.bin --DumpBasename=${DUMPDIR}/0818_QP24 $OPTDEC  > ${DECDIR}/0818_QP24.log
        echo "[INFO] 0818_QP24 decoded"
      else
        echo "[INFO] 0818_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP24 already decoded";
 fi
fi

if (( $1 == 173 )); then
 if [ ! -f ${ENCDIR}/0818_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP27.bin $OPTENC > ${ENCDIR}/0818_QP27.log
    echo "[INFO] 0818_QP27 encoded"
    rm -f ${DECDIR}/0818_QP27.log; # force decode
 else
    echo "[CACHED] 0818_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP27.log ]; then
    if [ -f ${ENCDIR}/0818_QP27.bin -a -f ${ENCDIR}/0818_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP27.log; then
        $DEC -b ${ENCDIR}/0818_QP27.bin --DumpBasename=${DUMPDIR}/0818_QP27 $OPTDEC  > ${DECDIR}/0818_QP27.log
        echo "[INFO] 0818_QP27 decoded"
      else
        echo "[INFO] 0818_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP27 already decoded";
 fi
fi

if (( $1 == 174 )); then
 if [ ! -f ${ENCDIR}/0818_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP29.bin $OPTENC > ${ENCDIR}/0818_QP29.log
    echo "[INFO] 0818_QP29 encoded"
    rm -f ${DECDIR}/0818_QP29.log; # force decode
 else
    echo "[CACHED] 0818_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP29.log ]; then
    if [ -f ${ENCDIR}/0818_QP29.bin -a -f ${ENCDIR}/0818_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP29.log; then
        $DEC -b ${ENCDIR}/0818_QP29.bin --DumpBasename=${DUMPDIR}/0818_QP29 $OPTDEC  > ${DECDIR}/0818_QP29.log
        echo "[INFO] 0818_QP29 decoded"
      else
        echo "[INFO] 0818_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP29 already decoded";
 fi
fi

if (( $1 == 175 )); then
 if [ ! -f ${ENCDIR}/0818_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP32.bin $OPTENC > ${ENCDIR}/0818_QP32.log
    echo "[INFO] 0818_QP32 encoded"
    rm -f ${DECDIR}/0818_QP32.log; # force decode
 else
    echo "[CACHED] 0818_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP32.log ]; then
    if [ -f ${ENCDIR}/0818_QP32.bin -a -f ${ENCDIR}/0818_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP32.log; then
        $DEC -b ${ENCDIR}/0818_QP32.bin --DumpBasename=${DUMPDIR}/0818_QP32 $OPTDEC  > ${DECDIR}/0818_QP32.log
        echo "[INFO] 0818_QP32 decoded"
      else
        echo "[INFO] 0818_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP32 already decoded";
 fi
fi

if (( $1 == 176 )); then
 if [ ! -f ${ENCDIR}/0818_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP34.bin $OPTENC > ${ENCDIR}/0818_QP34.log
    echo "[INFO] 0818_QP34 encoded"
    rm -f ${DECDIR}/0818_QP34.log; # force decode
 else
    echo "[CACHED] 0818_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP34.log ]; then
    if [ -f ${ENCDIR}/0818_QP34.bin -a -f ${ENCDIR}/0818_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP34.log; then
        $DEC -b ${ENCDIR}/0818_QP34.bin --DumpBasename=${DUMPDIR}/0818_QP34 $OPTDEC  > ${DECDIR}/0818_QP34.log
        echo "[INFO] 0818_QP34 decoded"
      else
        echo "[INFO] 0818_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP34 already decoded";
 fi
fi

if (( $1 == 177 )); then
 if [ ! -f ${ENCDIR}/0818_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP37.bin $OPTENC > ${ENCDIR}/0818_QP37.log
    echo "[INFO] 0818_QP37 encoded"
    rm -f ${DECDIR}/0818_QP37.log; # force decode
 else
    echo "[CACHED] 0818_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP37.log ]; then
    if [ -f ${ENCDIR}/0818_QP37.bin -a -f ${ENCDIR}/0818_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP37.log; then
        $DEC -b ${ENCDIR}/0818_QP37.bin --DumpBasename=${DUMPDIR}/0818_QP37 $OPTDEC  > ${DECDIR}/0818_QP37.log
        echo "[INFO] 0818_QP37 decoded"
      else
        echo "[INFO] 0818_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP37 already decoded";
 fi
fi

if (( $1 == 178 )); then
 if [ ! -f ${ENCDIR}/0818_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP39.bin $OPTENC > ${ENCDIR}/0818_QP39.log
    echo "[INFO] 0818_QP39 encoded"
    rm -f ${DECDIR}/0818_QP39.log; # force decode
 else
    echo "[CACHED] 0818_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP39.log ]; then
    if [ -f ${ENCDIR}/0818_QP39.bin -a -f ${ENCDIR}/0818_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP39.log; then
        $DEC -b ${ENCDIR}/0818_QP39.bin --DumpBasename=${DUMPDIR}/0818_QP39 $OPTDEC  > ${DECDIR}/0818_QP39.log
        echo "[INFO] 0818_QP39 decoded"
      else
        echo "[INFO] 0818_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP39 already decoded";
 fi
fi

if (( $1 == 179 )); then
 if [ ! -f ${ENCDIR}/0818_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0818.cfg -i ${YUVDIR}/0818.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0818_QP42.bin $OPTENC > ${ENCDIR}/0818_QP42.log
    echo "[INFO] 0818_QP42 encoded"
    rm -f ${DECDIR}/0818_QP42.log; # force decode
 else
    echo "[CACHED] 0818_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0818_QP42.log ]; then
    if [ -f ${ENCDIR}/0818_QP42.bin -a -f ${ENCDIR}/0818_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0818_QP42.log; then
        $DEC -b ${ENCDIR}/0818_QP42.bin --DumpBasename=${DUMPDIR}/0818_QP42 $OPTDEC  > ${DECDIR}/0818_QP42.log
        echo "[INFO] 0818_QP42 decoded"
      else
        echo "[INFO] 0818_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0818_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0818_QP42 already decoded";
 fi
fi

if (( $1 == 180 )); then
 if [ ! -f ${ENCDIR}/0819_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP19.bin $OPTENC > ${ENCDIR}/0819_QP19.log
    echo "[INFO] 0819_QP19 encoded"
    rm -f ${DECDIR}/0819_QP19.log; # force decode
 else
    echo "[CACHED] 0819_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP19.log ]; then
    if [ -f ${ENCDIR}/0819_QP19.bin -a -f ${ENCDIR}/0819_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP19.log; then
        $DEC -b ${ENCDIR}/0819_QP19.bin --DumpBasename=${DUMPDIR}/0819_QP19 $OPTDEC  > ${DECDIR}/0819_QP19.log
        echo "[INFO] 0819_QP19 decoded"
      else
        echo "[INFO] 0819_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP19 already decoded";
 fi
fi

if (( $1 == 181 )); then
 if [ ! -f ${ENCDIR}/0819_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP22.bin $OPTENC > ${ENCDIR}/0819_QP22.log
    echo "[INFO] 0819_QP22 encoded"
    rm -f ${DECDIR}/0819_QP22.log; # force decode
 else
    echo "[CACHED] 0819_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP22.log ]; then
    if [ -f ${ENCDIR}/0819_QP22.bin -a -f ${ENCDIR}/0819_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP22.log; then
        $DEC -b ${ENCDIR}/0819_QP22.bin --DumpBasename=${DUMPDIR}/0819_QP22 $OPTDEC  > ${DECDIR}/0819_QP22.log
        echo "[INFO] 0819_QP22 decoded"
      else
        echo "[INFO] 0819_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP22 already decoded";
 fi
fi

if (( $1 == 182 )); then
 if [ ! -f ${ENCDIR}/0819_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP24.bin $OPTENC > ${ENCDIR}/0819_QP24.log
    echo "[INFO] 0819_QP24 encoded"
    rm -f ${DECDIR}/0819_QP24.log; # force decode
 else
    echo "[CACHED] 0819_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP24.log ]; then
    if [ -f ${ENCDIR}/0819_QP24.bin -a -f ${ENCDIR}/0819_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP24.log; then
        $DEC -b ${ENCDIR}/0819_QP24.bin --DumpBasename=${DUMPDIR}/0819_QP24 $OPTDEC  > ${DECDIR}/0819_QP24.log
        echo "[INFO] 0819_QP24 decoded"
      else
        echo "[INFO] 0819_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP24 already decoded";
 fi
fi

if (( $1 == 183 )); then
 if [ ! -f ${ENCDIR}/0819_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP27.bin $OPTENC > ${ENCDIR}/0819_QP27.log
    echo "[INFO] 0819_QP27 encoded"
    rm -f ${DECDIR}/0819_QP27.log; # force decode
 else
    echo "[CACHED] 0819_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP27.log ]; then
    if [ -f ${ENCDIR}/0819_QP27.bin -a -f ${ENCDIR}/0819_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP27.log; then
        $DEC -b ${ENCDIR}/0819_QP27.bin --DumpBasename=${DUMPDIR}/0819_QP27 $OPTDEC  > ${DECDIR}/0819_QP27.log
        echo "[INFO] 0819_QP27 decoded"
      else
        echo "[INFO] 0819_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP27 already decoded";
 fi
fi

if (( $1 == 184 )); then
 if [ ! -f ${ENCDIR}/0819_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP29.bin $OPTENC > ${ENCDIR}/0819_QP29.log
    echo "[INFO] 0819_QP29 encoded"
    rm -f ${DECDIR}/0819_QP29.log; # force decode
 else
    echo "[CACHED] 0819_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP29.log ]; then
    if [ -f ${ENCDIR}/0819_QP29.bin -a -f ${ENCDIR}/0819_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP29.log; then
        $DEC -b ${ENCDIR}/0819_QP29.bin --DumpBasename=${DUMPDIR}/0819_QP29 $OPTDEC  > ${DECDIR}/0819_QP29.log
        echo "[INFO] 0819_QP29 decoded"
      else
        echo "[INFO] 0819_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP29 already decoded";
 fi
fi

if (( $1 == 185 )); then
 if [ ! -f ${ENCDIR}/0819_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP32.bin $OPTENC > ${ENCDIR}/0819_QP32.log
    echo "[INFO] 0819_QP32 encoded"
    rm -f ${DECDIR}/0819_QP32.log; # force decode
 else
    echo "[CACHED] 0819_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP32.log ]; then
    if [ -f ${ENCDIR}/0819_QP32.bin -a -f ${ENCDIR}/0819_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP32.log; then
        $DEC -b ${ENCDIR}/0819_QP32.bin --DumpBasename=${DUMPDIR}/0819_QP32 $OPTDEC  > ${DECDIR}/0819_QP32.log
        echo "[INFO] 0819_QP32 decoded"
      else
        echo "[INFO] 0819_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP32 already decoded";
 fi
fi

if (( $1 == 186 )); then
 if [ ! -f ${ENCDIR}/0819_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP34.bin $OPTENC > ${ENCDIR}/0819_QP34.log
    echo "[INFO] 0819_QP34 encoded"
    rm -f ${DECDIR}/0819_QP34.log; # force decode
 else
    echo "[CACHED] 0819_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP34.log ]; then
    if [ -f ${ENCDIR}/0819_QP34.bin -a -f ${ENCDIR}/0819_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP34.log; then
        $DEC -b ${ENCDIR}/0819_QP34.bin --DumpBasename=${DUMPDIR}/0819_QP34 $OPTDEC  > ${DECDIR}/0819_QP34.log
        echo "[INFO] 0819_QP34 decoded"
      else
        echo "[INFO] 0819_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP34 already decoded";
 fi
fi

if (( $1 == 187 )); then
 if [ ! -f ${ENCDIR}/0819_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP37.bin $OPTENC > ${ENCDIR}/0819_QP37.log
    echo "[INFO] 0819_QP37 encoded"
    rm -f ${DECDIR}/0819_QP37.log; # force decode
 else
    echo "[CACHED] 0819_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP37.log ]; then
    if [ -f ${ENCDIR}/0819_QP37.bin -a -f ${ENCDIR}/0819_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP37.log; then
        $DEC -b ${ENCDIR}/0819_QP37.bin --DumpBasename=${DUMPDIR}/0819_QP37 $OPTDEC  > ${DECDIR}/0819_QP37.log
        echo "[INFO] 0819_QP37 decoded"
      else
        echo "[INFO] 0819_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP37 already decoded";
 fi
fi

if (( $1 == 188 )); then
 if [ ! -f ${ENCDIR}/0819_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP39.bin $OPTENC > ${ENCDIR}/0819_QP39.log
    echo "[INFO] 0819_QP39 encoded"
    rm -f ${DECDIR}/0819_QP39.log; # force decode
 else
    echo "[CACHED] 0819_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP39.log ]; then
    if [ -f ${ENCDIR}/0819_QP39.bin -a -f ${ENCDIR}/0819_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP39.log; then
        $DEC -b ${ENCDIR}/0819_QP39.bin --DumpBasename=${DUMPDIR}/0819_QP39 $OPTDEC  > ${DECDIR}/0819_QP39.log
        echo "[INFO] 0819_QP39 decoded"
      else
        echo "[INFO] 0819_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP39 already decoded";
 fi
fi

if (( $1 == 189 )); then
 if [ ! -f ${ENCDIR}/0819_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0819.cfg -i ${YUVDIR}/0819.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0819_QP42.bin $OPTENC > ${ENCDIR}/0819_QP42.log
    echo "[INFO] 0819_QP42 encoded"
    rm -f ${DECDIR}/0819_QP42.log; # force decode
 else
    echo "[CACHED] 0819_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0819_QP42.log ]; then
    if [ -f ${ENCDIR}/0819_QP42.bin -a -f ${ENCDIR}/0819_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0819_QP42.log; then
        $DEC -b ${ENCDIR}/0819_QP42.bin --DumpBasename=${DUMPDIR}/0819_QP42 $OPTDEC  > ${DECDIR}/0819_QP42.log
        echo "[INFO] 0819_QP42 decoded"
      else
        echo "[INFO] 0819_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0819_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0819_QP42 already decoded";
 fi
fi

if (( $1 == 190 )); then
 if [ ! -f ${ENCDIR}/0820_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP19.bin $OPTENC > ${ENCDIR}/0820_QP19.log
    echo "[INFO] 0820_QP19 encoded"
    rm -f ${DECDIR}/0820_QP19.log; # force decode
 else
    echo "[CACHED] 0820_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP19.log ]; then
    if [ -f ${ENCDIR}/0820_QP19.bin -a -f ${ENCDIR}/0820_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP19.log; then
        $DEC -b ${ENCDIR}/0820_QP19.bin --DumpBasename=${DUMPDIR}/0820_QP19 $OPTDEC  > ${DECDIR}/0820_QP19.log
        echo "[INFO] 0820_QP19 decoded"
      else
        echo "[INFO] 0820_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP19 already decoded";
 fi
fi

if (( $1 == 191 )); then
 if [ ! -f ${ENCDIR}/0820_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP22.bin $OPTENC > ${ENCDIR}/0820_QP22.log
    echo "[INFO] 0820_QP22 encoded"
    rm -f ${DECDIR}/0820_QP22.log; # force decode
 else
    echo "[CACHED] 0820_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP22.log ]; then
    if [ -f ${ENCDIR}/0820_QP22.bin -a -f ${ENCDIR}/0820_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP22.log; then
        $DEC -b ${ENCDIR}/0820_QP22.bin --DumpBasename=${DUMPDIR}/0820_QP22 $OPTDEC  > ${DECDIR}/0820_QP22.log
        echo "[INFO] 0820_QP22 decoded"
      else
        echo "[INFO] 0820_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP22 already decoded";
 fi
fi

if (( $1 == 192 )); then
 if [ ! -f ${ENCDIR}/0820_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP24.bin $OPTENC > ${ENCDIR}/0820_QP24.log
    echo "[INFO] 0820_QP24 encoded"
    rm -f ${DECDIR}/0820_QP24.log; # force decode
 else
    echo "[CACHED] 0820_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP24.log ]; then
    if [ -f ${ENCDIR}/0820_QP24.bin -a -f ${ENCDIR}/0820_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP24.log; then
        $DEC -b ${ENCDIR}/0820_QP24.bin --DumpBasename=${DUMPDIR}/0820_QP24 $OPTDEC  > ${DECDIR}/0820_QP24.log
        echo "[INFO] 0820_QP24 decoded"
      else
        echo "[INFO] 0820_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP24 already decoded";
 fi
fi

if (( $1 == 193 )); then
 if [ ! -f ${ENCDIR}/0820_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP27.bin $OPTENC > ${ENCDIR}/0820_QP27.log
    echo "[INFO] 0820_QP27 encoded"
    rm -f ${DECDIR}/0820_QP27.log; # force decode
 else
    echo "[CACHED] 0820_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP27.log ]; then
    if [ -f ${ENCDIR}/0820_QP27.bin -a -f ${ENCDIR}/0820_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP27.log; then
        $DEC -b ${ENCDIR}/0820_QP27.bin --DumpBasename=${DUMPDIR}/0820_QP27 $OPTDEC  > ${DECDIR}/0820_QP27.log
        echo "[INFO] 0820_QP27 decoded"
      else
        echo "[INFO] 0820_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP27 already decoded";
 fi
fi

if (( $1 == 194 )); then
 if [ ! -f ${ENCDIR}/0820_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP29.bin $OPTENC > ${ENCDIR}/0820_QP29.log
    echo "[INFO] 0820_QP29 encoded"
    rm -f ${DECDIR}/0820_QP29.log; # force decode
 else
    echo "[CACHED] 0820_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP29.log ]; then
    if [ -f ${ENCDIR}/0820_QP29.bin -a -f ${ENCDIR}/0820_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP29.log; then
        $DEC -b ${ENCDIR}/0820_QP29.bin --DumpBasename=${DUMPDIR}/0820_QP29 $OPTDEC  > ${DECDIR}/0820_QP29.log
        echo "[INFO] 0820_QP29 decoded"
      else
        echo "[INFO] 0820_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP29 already decoded";
 fi
fi

if (( $1 == 195 )); then
 if [ ! -f ${ENCDIR}/0820_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP32.bin $OPTENC > ${ENCDIR}/0820_QP32.log
    echo "[INFO] 0820_QP32 encoded"
    rm -f ${DECDIR}/0820_QP32.log; # force decode
 else
    echo "[CACHED] 0820_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP32.log ]; then
    if [ -f ${ENCDIR}/0820_QP32.bin -a -f ${ENCDIR}/0820_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP32.log; then
        $DEC -b ${ENCDIR}/0820_QP32.bin --DumpBasename=${DUMPDIR}/0820_QP32 $OPTDEC  > ${DECDIR}/0820_QP32.log
        echo "[INFO] 0820_QP32 decoded"
      else
        echo "[INFO] 0820_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP32 already decoded";
 fi
fi

if (( $1 == 196 )); then
 if [ ! -f ${ENCDIR}/0820_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP34.bin $OPTENC > ${ENCDIR}/0820_QP34.log
    echo "[INFO] 0820_QP34 encoded"
    rm -f ${DECDIR}/0820_QP34.log; # force decode
 else
    echo "[CACHED] 0820_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP34.log ]; then
    if [ -f ${ENCDIR}/0820_QP34.bin -a -f ${ENCDIR}/0820_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP34.log; then
        $DEC -b ${ENCDIR}/0820_QP34.bin --DumpBasename=${DUMPDIR}/0820_QP34 $OPTDEC  > ${DECDIR}/0820_QP34.log
        echo "[INFO] 0820_QP34 decoded"
      else
        echo "[INFO] 0820_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP34 already decoded";
 fi
fi

if (( $1 == 197 )); then
 if [ ! -f ${ENCDIR}/0820_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP37.bin $OPTENC > ${ENCDIR}/0820_QP37.log
    echo "[INFO] 0820_QP37 encoded"
    rm -f ${DECDIR}/0820_QP37.log; # force decode
 else
    echo "[CACHED] 0820_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP37.log ]; then
    if [ -f ${ENCDIR}/0820_QP37.bin -a -f ${ENCDIR}/0820_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP37.log; then
        $DEC -b ${ENCDIR}/0820_QP37.bin --DumpBasename=${DUMPDIR}/0820_QP37 $OPTDEC  > ${DECDIR}/0820_QP37.log
        echo "[INFO] 0820_QP37 decoded"
      else
        echo "[INFO] 0820_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP37 already decoded";
 fi
fi

if (( $1 == 198 )); then
 if [ ! -f ${ENCDIR}/0820_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP39.bin $OPTENC > ${ENCDIR}/0820_QP39.log
    echo "[INFO] 0820_QP39 encoded"
    rm -f ${DECDIR}/0820_QP39.log; # force decode
 else
    echo "[CACHED] 0820_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP39.log ]; then
    if [ -f ${ENCDIR}/0820_QP39.bin -a -f ${ENCDIR}/0820_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP39.log; then
        $DEC -b ${ENCDIR}/0820_QP39.bin --DumpBasename=${DUMPDIR}/0820_QP39 $OPTDEC  > ${DECDIR}/0820_QP39.log
        echo "[INFO] 0820_QP39 decoded"
      else
        echo "[INFO] 0820_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP39 already decoded";
 fi
fi

if (( $1 == 199 )); then
 if [ ! -f ${ENCDIR}/0820_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0820.cfg -i ${YUVDIR}/0820.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0820_QP42.bin $OPTENC > ${ENCDIR}/0820_QP42.log
    echo "[INFO] 0820_QP42 encoded"
    rm -f ${DECDIR}/0820_QP42.log; # force decode
 else
    echo "[CACHED] 0820_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0820_QP42.log ]; then
    if [ -f ${ENCDIR}/0820_QP42.bin -a -f ${ENCDIR}/0820_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0820_QP42.log; then
        $DEC -b ${ENCDIR}/0820_QP42.bin --DumpBasename=${DUMPDIR}/0820_QP42 $OPTDEC  > ${DECDIR}/0820_QP42.log
        echo "[INFO] 0820_QP42 decoded"
      else
        echo "[INFO] 0820_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0820_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0820_QP42 already decoded";
 fi
fi

if (( $1 == 200 )); then
 if [ ! -f ${ENCDIR}/0821_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP19.bin $OPTENC > ${ENCDIR}/0821_QP19.log
    echo "[INFO] 0821_QP19 encoded"
    rm -f ${DECDIR}/0821_QP19.log; # force decode
 else
    echo "[CACHED] 0821_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP19.log ]; then
    if [ -f ${ENCDIR}/0821_QP19.bin -a -f ${ENCDIR}/0821_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP19.log; then
        $DEC -b ${ENCDIR}/0821_QP19.bin --DumpBasename=${DUMPDIR}/0821_QP19 $OPTDEC  > ${DECDIR}/0821_QP19.log
        echo "[INFO] 0821_QP19 decoded"
      else
        echo "[INFO] 0821_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP19 already decoded";
 fi
fi

if (( $1 == 201 )); then
 if [ ! -f ${ENCDIR}/0821_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP22.bin $OPTENC > ${ENCDIR}/0821_QP22.log
    echo "[INFO] 0821_QP22 encoded"
    rm -f ${DECDIR}/0821_QP22.log; # force decode
 else
    echo "[CACHED] 0821_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP22.log ]; then
    if [ -f ${ENCDIR}/0821_QP22.bin -a -f ${ENCDIR}/0821_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP22.log; then
        $DEC -b ${ENCDIR}/0821_QP22.bin --DumpBasename=${DUMPDIR}/0821_QP22 $OPTDEC  > ${DECDIR}/0821_QP22.log
        echo "[INFO] 0821_QP22 decoded"
      else
        echo "[INFO] 0821_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP22 already decoded";
 fi
fi

if (( $1 == 202 )); then
 if [ ! -f ${ENCDIR}/0821_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP24.bin $OPTENC > ${ENCDIR}/0821_QP24.log
    echo "[INFO] 0821_QP24 encoded"
    rm -f ${DECDIR}/0821_QP24.log; # force decode
 else
    echo "[CACHED] 0821_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP24.log ]; then
    if [ -f ${ENCDIR}/0821_QP24.bin -a -f ${ENCDIR}/0821_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP24.log; then
        $DEC -b ${ENCDIR}/0821_QP24.bin --DumpBasename=${DUMPDIR}/0821_QP24 $OPTDEC  > ${DECDIR}/0821_QP24.log
        echo "[INFO] 0821_QP24 decoded"
      else
        echo "[INFO] 0821_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP24 already decoded";
 fi
fi

if (( $1 == 203 )); then
 if [ ! -f ${ENCDIR}/0821_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP27.bin $OPTENC > ${ENCDIR}/0821_QP27.log
    echo "[INFO] 0821_QP27 encoded"
    rm -f ${DECDIR}/0821_QP27.log; # force decode
 else
    echo "[CACHED] 0821_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP27.log ]; then
    if [ -f ${ENCDIR}/0821_QP27.bin -a -f ${ENCDIR}/0821_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP27.log; then
        $DEC -b ${ENCDIR}/0821_QP27.bin --DumpBasename=${DUMPDIR}/0821_QP27 $OPTDEC  > ${DECDIR}/0821_QP27.log
        echo "[INFO] 0821_QP27 decoded"
      else
        echo "[INFO] 0821_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP27 already decoded";
 fi
fi

if (( $1 == 204 )); then
 if [ ! -f ${ENCDIR}/0821_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP29.bin $OPTENC > ${ENCDIR}/0821_QP29.log
    echo "[INFO] 0821_QP29 encoded"
    rm -f ${DECDIR}/0821_QP29.log; # force decode
 else
    echo "[CACHED] 0821_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP29.log ]; then
    if [ -f ${ENCDIR}/0821_QP29.bin -a -f ${ENCDIR}/0821_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP29.log; then
        $DEC -b ${ENCDIR}/0821_QP29.bin --DumpBasename=${DUMPDIR}/0821_QP29 $OPTDEC  > ${DECDIR}/0821_QP29.log
        echo "[INFO] 0821_QP29 decoded"
      else
        echo "[INFO] 0821_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP29 already decoded";
 fi
fi

if (( $1 == 205 )); then
 if [ ! -f ${ENCDIR}/0821_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP32.bin $OPTENC > ${ENCDIR}/0821_QP32.log
    echo "[INFO] 0821_QP32 encoded"
    rm -f ${DECDIR}/0821_QP32.log; # force decode
 else
    echo "[CACHED] 0821_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP32.log ]; then
    if [ -f ${ENCDIR}/0821_QP32.bin -a -f ${ENCDIR}/0821_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP32.log; then
        $DEC -b ${ENCDIR}/0821_QP32.bin --DumpBasename=${DUMPDIR}/0821_QP32 $OPTDEC  > ${DECDIR}/0821_QP32.log
        echo "[INFO] 0821_QP32 decoded"
      else
        echo "[INFO] 0821_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP32 already decoded";
 fi
fi

if (( $1 == 206 )); then
 if [ ! -f ${ENCDIR}/0821_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP34.bin $OPTENC > ${ENCDIR}/0821_QP34.log
    echo "[INFO] 0821_QP34 encoded"
    rm -f ${DECDIR}/0821_QP34.log; # force decode
 else
    echo "[CACHED] 0821_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP34.log ]; then
    if [ -f ${ENCDIR}/0821_QP34.bin -a -f ${ENCDIR}/0821_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP34.log; then
        $DEC -b ${ENCDIR}/0821_QP34.bin --DumpBasename=${DUMPDIR}/0821_QP34 $OPTDEC  > ${DECDIR}/0821_QP34.log
        echo "[INFO] 0821_QP34 decoded"
      else
        echo "[INFO] 0821_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP34 already decoded";
 fi
fi

if (( $1 == 207 )); then
 if [ ! -f ${ENCDIR}/0821_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP37.bin $OPTENC > ${ENCDIR}/0821_QP37.log
    echo "[INFO] 0821_QP37 encoded"
    rm -f ${DECDIR}/0821_QP37.log; # force decode
 else
    echo "[CACHED] 0821_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP37.log ]; then
    if [ -f ${ENCDIR}/0821_QP37.bin -a -f ${ENCDIR}/0821_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP37.log; then
        $DEC -b ${ENCDIR}/0821_QP37.bin --DumpBasename=${DUMPDIR}/0821_QP37 $OPTDEC  > ${DECDIR}/0821_QP37.log
        echo "[INFO] 0821_QP37 decoded"
      else
        echo "[INFO] 0821_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP37 already decoded";
 fi
fi

if (( $1 == 208 )); then
 if [ ! -f ${ENCDIR}/0821_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP39.bin $OPTENC > ${ENCDIR}/0821_QP39.log
    echo "[INFO] 0821_QP39 encoded"
    rm -f ${DECDIR}/0821_QP39.log; # force decode
 else
    echo "[CACHED] 0821_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP39.log ]; then
    if [ -f ${ENCDIR}/0821_QP39.bin -a -f ${ENCDIR}/0821_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP39.log; then
        $DEC -b ${ENCDIR}/0821_QP39.bin --DumpBasename=${DUMPDIR}/0821_QP39 $OPTDEC  > ${DECDIR}/0821_QP39.log
        echo "[INFO] 0821_QP39 decoded"
      else
        echo "[INFO] 0821_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP39 already decoded";
 fi
fi

if (( $1 == 209 )); then
 if [ ! -f ${ENCDIR}/0821_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0821.cfg -i ${YUVDIR}/0821.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0821_QP42.bin $OPTENC > ${ENCDIR}/0821_QP42.log
    echo "[INFO] 0821_QP42 encoded"
    rm -f ${DECDIR}/0821_QP42.log; # force decode
 else
    echo "[CACHED] 0821_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0821_QP42.log ]; then
    if [ -f ${ENCDIR}/0821_QP42.bin -a -f ${ENCDIR}/0821_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0821_QP42.log; then
        $DEC -b ${ENCDIR}/0821_QP42.bin --DumpBasename=${DUMPDIR}/0821_QP42 $OPTDEC  > ${DECDIR}/0821_QP42.log
        echo "[INFO] 0821_QP42 decoded"
      else
        echo "[INFO] 0821_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0821_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0821_QP42 already decoded";
 fi
fi

if (( $1 == 210 )); then
 if [ ! -f ${ENCDIR}/0822_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP19.bin $OPTENC > ${ENCDIR}/0822_QP19.log
    echo "[INFO] 0822_QP19 encoded"
    rm -f ${DECDIR}/0822_QP19.log; # force decode
 else
    echo "[CACHED] 0822_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP19.log ]; then
    if [ -f ${ENCDIR}/0822_QP19.bin -a -f ${ENCDIR}/0822_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP19.log; then
        $DEC -b ${ENCDIR}/0822_QP19.bin --DumpBasename=${DUMPDIR}/0822_QP19 $OPTDEC  > ${DECDIR}/0822_QP19.log
        echo "[INFO] 0822_QP19 decoded"
      else
        echo "[INFO] 0822_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP19 already decoded";
 fi
fi

if (( $1 == 211 )); then
 if [ ! -f ${ENCDIR}/0822_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP22.bin $OPTENC > ${ENCDIR}/0822_QP22.log
    echo "[INFO] 0822_QP22 encoded"
    rm -f ${DECDIR}/0822_QP22.log; # force decode
 else
    echo "[CACHED] 0822_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP22.log ]; then
    if [ -f ${ENCDIR}/0822_QP22.bin -a -f ${ENCDIR}/0822_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP22.log; then
        $DEC -b ${ENCDIR}/0822_QP22.bin --DumpBasename=${DUMPDIR}/0822_QP22 $OPTDEC  > ${DECDIR}/0822_QP22.log
        echo "[INFO] 0822_QP22 decoded"
      else
        echo "[INFO] 0822_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP22 already decoded";
 fi
fi

if (( $1 == 212 )); then
 if [ ! -f ${ENCDIR}/0822_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP24.bin $OPTENC > ${ENCDIR}/0822_QP24.log
    echo "[INFO] 0822_QP24 encoded"
    rm -f ${DECDIR}/0822_QP24.log; # force decode
 else
    echo "[CACHED] 0822_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP24.log ]; then
    if [ -f ${ENCDIR}/0822_QP24.bin -a -f ${ENCDIR}/0822_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP24.log; then
        $DEC -b ${ENCDIR}/0822_QP24.bin --DumpBasename=${DUMPDIR}/0822_QP24 $OPTDEC  > ${DECDIR}/0822_QP24.log
        echo "[INFO] 0822_QP24 decoded"
      else
        echo "[INFO] 0822_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP24 already decoded";
 fi
fi

if (( $1 == 213 )); then
 if [ ! -f ${ENCDIR}/0822_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP27.bin $OPTENC > ${ENCDIR}/0822_QP27.log
    echo "[INFO] 0822_QP27 encoded"
    rm -f ${DECDIR}/0822_QP27.log; # force decode
 else
    echo "[CACHED] 0822_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP27.log ]; then
    if [ -f ${ENCDIR}/0822_QP27.bin -a -f ${ENCDIR}/0822_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP27.log; then
        $DEC -b ${ENCDIR}/0822_QP27.bin --DumpBasename=${DUMPDIR}/0822_QP27 $OPTDEC  > ${DECDIR}/0822_QP27.log
        echo "[INFO] 0822_QP27 decoded"
      else
        echo "[INFO] 0822_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP27 already decoded";
 fi
fi

if (( $1 == 214 )); then
 if [ ! -f ${ENCDIR}/0822_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP29.bin $OPTENC > ${ENCDIR}/0822_QP29.log
    echo "[INFO] 0822_QP29 encoded"
    rm -f ${DECDIR}/0822_QP29.log; # force decode
 else
    echo "[CACHED] 0822_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP29.log ]; then
    if [ -f ${ENCDIR}/0822_QP29.bin -a -f ${ENCDIR}/0822_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP29.log; then
        $DEC -b ${ENCDIR}/0822_QP29.bin --DumpBasename=${DUMPDIR}/0822_QP29 $OPTDEC  > ${DECDIR}/0822_QP29.log
        echo "[INFO] 0822_QP29 decoded"
      else
        echo "[INFO] 0822_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP29 already decoded";
 fi
fi

if (( $1 == 215 )); then
 if [ ! -f ${ENCDIR}/0822_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP32.bin $OPTENC > ${ENCDIR}/0822_QP32.log
    echo "[INFO] 0822_QP32 encoded"
    rm -f ${DECDIR}/0822_QP32.log; # force decode
 else
    echo "[CACHED] 0822_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP32.log ]; then
    if [ -f ${ENCDIR}/0822_QP32.bin -a -f ${ENCDIR}/0822_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP32.log; then
        $DEC -b ${ENCDIR}/0822_QP32.bin --DumpBasename=${DUMPDIR}/0822_QP32 $OPTDEC  > ${DECDIR}/0822_QP32.log
        echo "[INFO] 0822_QP32 decoded"
      else
        echo "[INFO] 0822_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP32 already decoded";
 fi
fi

if (( $1 == 216 )); then
 if [ ! -f ${ENCDIR}/0822_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP34.bin $OPTENC > ${ENCDIR}/0822_QP34.log
    echo "[INFO] 0822_QP34 encoded"
    rm -f ${DECDIR}/0822_QP34.log; # force decode
 else
    echo "[CACHED] 0822_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP34.log ]; then
    if [ -f ${ENCDIR}/0822_QP34.bin -a -f ${ENCDIR}/0822_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP34.log; then
        $DEC -b ${ENCDIR}/0822_QP34.bin --DumpBasename=${DUMPDIR}/0822_QP34 $OPTDEC  > ${DECDIR}/0822_QP34.log
        echo "[INFO] 0822_QP34 decoded"
      else
        echo "[INFO] 0822_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP34 already decoded";
 fi
fi

if (( $1 == 217 )); then
 if [ ! -f ${ENCDIR}/0822_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP37.bin $OPTENC > ${ENCDIR}/0822_QP37.log
    echo "[INFO] 0822_QP37 encoded"
    rm -f ${DECDIR}/0822_QP37.log; # force decode
 else
    echo "[CACHED] 0822_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP37.log ]; then
    if [ -f ${ENCDIR}/0822_QP37.bin -a -f ${ENCDIR}/0822_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP37.log; then
        $DEC -b ${ENCDIR}/0822_QP37.bin --DumpBasename=${DUMPDIR}/0822_QP37 $OPTDEC  > ${DECDIR}/0822_QP37.log
        echo "[INFO] 0822_QP37 decoded"
      else
        echo "[INFO] 0822_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP37 already decoded";
 fi
fi

if (( $1 == 218 )); then
 if [ ! -f ${ENCDIR}/0822_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP39.bin $OPTENC > ${ENCDIR}/0822_QP39.log
    echo "[INFO] 0822_QP39 encoded"
    rm -f ${DECDIR}/0822_QP39.log; # force decode
 else
    echo "[CACHED] 0822_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP39.log ]; then
    if [ -f ${ENCDIR}/0822_QP39.bin -a -f ${ENCDIR}/0822_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP39.log; then
        $DEC -b ${ENCDIR}/0822_QP39.bin --DumpBasename=${DUMPDIR}/0822_QP39 $OPTDEC  > ${DECDIR}/0822_QP39.log
        echo "[INFO] 0822_QP39 decoded"
      else
        echo "[INFO] 0822_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP39 already decoded";
 fi
fi

if (( $1 == 219 )); then
 if [ ! -f ${ENCDIR}/0822_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0822.cfg -i ${YUVDIR}/0822.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0822_QP42.bin $OPTENC > ${ENCDIR}/0822_QP42.log
    echo "[INFO] 0822_QP42 encoded"
    rm -f ${DECDIR}/0822_QP42.log; # force decode
 else
    echo "[CACHED] 0822_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0822_QP42.log ]; then
    if [ -f ${ENCDIR}/0822_QP42.bin -a -f ${ENCDIR}/0822_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0822_QP42.log; then
        $DEC -b ${ENCDIR}/0822_QP42.bin --DumpBasename=${DUMPDIR}/0822_QP42 $OPTDEC  > ${DECDIR}/0822_QP42.log
        echo "[INFO] 0822_QP42 decoded"
      else
        echo "[INFO] 0822_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0822_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0822_QP42 already decoded";
 fi
fi

if (( $1 == 220 )); then
 if [ ! -f ${ENCDIR}/0823_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP19.bin $OPTENC > ${ENCDIR}/0823_QP19.log
    echo "[INFO] 0823_QP19 encoded"
    rm -f ${DECDIR}/0823_QP19.log; # force decode
 else
    echo "[CACHED] 0823_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP19.log ]; then
    if [ -f ${ENCDIR}/0823_QP19.bin -a -f ${ENCDIR}/0823_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP19.log; then
        $DEC -b ${ENCDIR}/0823_QP19.bin --DumpBasename=${DUMPDIR}/0823_QP19 $OPTDEC  > ${DECDIR}/0823_QP19.log
        echo "[INFO] 0823_QP19 decoded"
      else
        echo "[INFO] 0823_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP19 already decoded";
 fi
fi

if (( $1 == 221 )); then
 if [ ! -f ${ENCDIR}/0823_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP22.bin $OPTENC > ${ENCDIR}/0823_QP22.log
    echo "[INFO] 0823_QP22 encoded"
    rm -f ${DECDIR}/0823_QP22.log; # force decode
 else
    echo "[CACHED] 0823_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP22.log ]; then
    if [ -f ${ENCDIR}/0823_QP22.bin -a -f ${ENCDIR}/0823_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP22.log; then
        $DEC -b ${ENCDIR}/0823_QP22.bin --DumpBasename=${DUMPDIR}/0823_QP22 $OPTDEC  > ${DECDIR}/0823_QP22.log
        echo "[INFO] 0823_QP22 decoded"
      else
        echo "[INFO] 0823_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP22 already decoded";
 fi
fi

if (( $1 == 222 )); then
 if [ ! -f ${ENCDIR}/0823_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP24.bin $OPTENC > ${ENCDIR}/0823_QP24.log
    echo "[INFO] 0823_QP24 encoded"
    rm -f ${DECDIR}/0823_QP24.log; # force decode
 else
    echo "[CACHED] 0823_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP24.log ]; then
    if [ -f ${ENCDIR}/0823_QP24.bin -a -f ${ENCDIR}/0823_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP24.log; then
        $DEC -b ${ENCDIR}/0823_QP24.bin --DumpBasename=${DUMPDIR}/0823_QP24 $OPTDEC  > ${DECDIR}/0823_QP24.log
        echo "[INFO] 0823_QP24 decoded"
      else
        echo "[INFO] 0823_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP24 already decoded";
 fi
fi

if (( $1 == 223 )); then
 if [ ! -f ${ENCDIR}/0823_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP27.bin $OPTENC > ${ENCDIR}/0823_QP27.log
    echo "[INFO] 0823_QP27 encoded"
    rm -f ${DECDIR}/0823_QP27.log; # force decode
 else
    echo "[CACHED] 0823_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP27.log ]; then
    if [ -f ${ENCDIR}/0823_QP27.bin -a -f ${ENCDIR}/0823_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP27.log; then
        $DEC -b ${ENCDIR}/0823_QP27.bin --DumpBasename=${DUMPDIR}/0823_QP27 $OPTDEC  > ${DECDIR}/0823_QP27.log
        echo "[INFO] 0823_QP27 decoded"
      else
        echo "[INFO] 0823_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP27 already decoded";
 fi
fi

if (( $1 == 224 )); then
 if [ ! -f ${ENCDIR}/0823_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP29.bin $OPTENC > ${ENCDIR}/0823_QP29.log
    echo "[INFO] 0823_QP29 encoded"
    rm -f ${DECDIR}/0823_QP29.log; # force decode
 else
    echo "[CACHED] 0823_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP29.log ]; then
    if [ -f ${ENCDIR}/0823_QP29.bin -a -f ${ENCDIR}/0823_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP29.log; then
        $DEC -b ${ENCDIR}/0823_QP29.bin --DumpBasename=${DUMPDIR}/0823_QP29 $OPTDEC  > ${DECDIR}/0823_QP29.log
        echo "[INFO] 0823_QP29 decoded"
      else
        echo "[INFO] 0823_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP29 already decoded";
 fi
fi

if (( $1 == 225 )); then
 if [ ! -f ${ENCDIR}/0823_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP32.bin $OPTENC > ${ENCDIR}/0823_QP32.log
    echo "[INFO] 0823_QP32 encoded"
    rm -f ${DECDIR}/0823_QP32.log; # force decode
 else
    echo "[CACHED] 0823_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP32.log ]; then
    if [ -f ${ENCDIR}/0823_QP32.bin -a -f ${ENCDIR}/0823_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP32.log; then
        $DEC -b ${ENCDIR}/0823_QP32.bin --DumpBasename=${DUMPDIR}/0823_QP32 $OPTDEC  > ${DECDIR}/0823_QP32.log
        echo "[INFO] 0823_QP32 decoded"
      else
        echo "[INFO] 0823_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP32 already decoded";
 fi
fi

if (( $1 == 226 )); then
 if [ ! -f ${ENCDIR}/0823_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP34.bin $OPTENC > ${ENCDIR}/0823_QP34.log
    echo "[INFO] 0823_QP34 encoded"
    rm -f ${DECDIR}/0823_QP34.log; # force decode
 else
    echo "[CACHED] 0823_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP34.log ]; then
    if [ -f ${ENCDIR}/0823_QP34.bin -a -f ${ENCDIR}/0823_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP34.log; then
        $DEC -b ${ENCDIR}/0823_QP34.bin --DumpBasename=${DUMPDIR}/0823_QP34 $OPTDEC  > ${DECDIR}/0823_QP34.log
        echo "[INFO] 0823_QP34 decoded"
      else
        echo "[INFO] 0823_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP34 already decoded";
 fi
fi

if (( $1 == 227 )); then
 if [ ! -f ${ENCDIR}/0823_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP37.bin $OPTENC > ${ENCDIR}/0823_QP37.log
    echo "[INFO] 0823_QP37 encoded"
    rm -f ${DECDIR}/0823_QP37.log; # force decode
 else
    echo "[CACHED] 0823_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP37.log ]; then
    if [ -f ${ENCDIR}/0823_QP37.bin -a -f ${ENCDIR}/0823_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP37.log; then
        $DEC -b ${ENCDIR}/0823_QP37.bin --DumpBasename=${DUMPDIR}/0823_QP37 $OPTDEC  > ${DECDIR}/0823_QP37.log
        echo "[INFO] 0823_QP37 decoded"
      else
        echo "[INFO] 0823_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP37 already decoded";
 fi
fi

if (( $1 == 228 )); then
 if [ ! -f ${ENCDIR}/0823_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP39.bin $OPTENC > ${ENCDIR}/0823_QP39.log
    echo "[INFO] 0823_QP39 encoded"
    rm -f ${DECDIR}/0823_QP39.log; # force decode
 else
    echo "[CACHED] 0823_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP39.log ]; then
    if [ -f ${ENCDIR}/0823_QP39.bin -a -f ${ENCDIR}/0823_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP39.log; then
        $DEC -b ${ENCDIR}/0823_QP39.bin --DumpBasename=${DUMPDIR}/0823_QP39 $OPTDEC  > ${DECDIR}/0823_QP39.log
        echo "[INFO] 0823_QP39 decoded"
      else
        echo "[INFO] 0823_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP39 already decoded";
 fi
fi

if (( $1 == 229 )); then
 if [ ! -f ${ENCDIR}/0823_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0823.cfg -i ${YUVDIR}/0823.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0823_QP42.bin $OPTENC > ${ENCDIR}/0823_QP42.log
    echo "[INFO] 0823_QP42 encoded"
    rm -f ${DECDIR}/0823_QP42.log; # force decode
 else
    echo "[CACHED] 0823_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0823_QP42.log ]; then
    if [ -f ${ENCDIR}/0823_QP42.bin -a -f ${ENCDIR}/0823_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0823_QP42.log; then
        $DEC -b ${ENCDIR}/0823_QP42.bin --DumpBasename=${DUMPDIR}/0823_QP42 $OPTDEC  > ${DECDIR}/0823_QP42.log
        echo "[INFO] 0823_QP42 decoded"
      else
        echo "[INFO] 0823_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0823_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0823_QP42 already decoded";
 fi
fi

if (( $1 == 230 )); then
 if [ ! -f ${ENCDIR}/0824_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP19.bin $OPTENC > ${ENCDIR}/0824_QP19.log
    echo "[INFO] 0824_QP19 encoded"
    rm -f ${DECDIR}/0824_QP19.log; # force decode
 else
    echo "[CACHED] 0824_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP19.log ]; then
    if [ -f ${ENCDIR}/0824_QP19.bin -a -f ${ENCDIR}/0824_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP19.log; then
        $DEC -b ${ENCDIR}/0824_QP19.bin --DumpBasename=${DUMPDIR}/0824_QP19 $OPTDEC  > ${DECDIR}/0824_QP19.log
        echo "[INFO] 0824_QP19 decoded"
      else
        echo "[INFO] 0824_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP19 already decoded";
 fi
fi

if (( $1 == 231 )); then
 if [ ! -f ${ENCDIR}/0824_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP22.bin $OPTENC > ${ENCDIR}/0824_QP22.log
    echo "[INFO] 0824_QP22 encoded"
    rm -f ${DECDIR}/0824_QP22.log; # force decode
 else
    echo "[CACHED] 0824_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP22.log ]; then
    if [ -f ${ENCDIR}/0824_QP22.bin -a -f ${ENCDIR}/0824_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP22.log; then
        $DEC -b ${ENCDIR}/0824_QP22.bin --DumpBasename=${DUMPDIR}/0824_QP22 $OPTDEC  > ${DECDIR}/0824_QP22.log
        echo "[INFO] 0824_QP22 decoded"
      else
        echo "[INFO] 0824_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP22 already decoded";
 fi
fi

if (( $1 == 232 )); then
 if [ ! -f ${ENCDIR}/0824_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP24.bin $OPTENC > ${ENCDIR}/0824_QP24.log
    echo "[INFO] 0824_QP24 encoded"
    rm -f ${DECDIR}/0824_QP24.log; # force decode
 else
    echo "[CACHED] 0824_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP24.log ]; then
    if [ -f ${ENCDIR}/0824_QP24.bin -a -f ${ENCDIR}/0824_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP24.log; then
        $DEC -b ${ENCDIR}/0824_QP24.bin --DumpBasename=${DUMPDIR}/0824_QP24 $OPTDEC  > ${DECDIR}/0824_QP24.log
        echo "[INFO] 0824_QP24 decoded"
      else
        echo "[INFO] 0824_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP24 already decoded";
 fi
fi

if (( $1 == 233 )); then
 if [ ! -f ${ENCDIR}/0824_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP27.bin $OPTENC > ${ENCDIR}/0824_QP27.log
    echo "[INFO] 0824_QP27 encoded"
    rm -f ${DECDIR}/0824_QP27.log; # force decode
 else
    echo "[CACHED] 0824_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP27.log ]; then
    if [ -f ${ENCDIR}/0824_QP27.bin -a -f ${ENCDIR}/0824_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP27.log; then
        $DEC -b ${ENCDIR}/0824_QP27.bin --DumpBasename=${DUMPDIR}/0824_QP27 $OPTDEC  > ${DECDIR}/0824_QP27.log
        echo "[INFO] 0824_QP27 decoded"
      else
        echo "[INFO] 0824_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP27 already decoded";
 fi
fi

if (( $1 == 234 )); then
 if [ ! -f ${ENCDIR}/0824_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP29.bin $OPTENC > ${ENCDIR}/0824_QP29.log
    echo "[INFO] 0824_QP29 encoded"
    rm -f ${DECDIR}/0824_QP29.log; # force decode
 else
    echo "[CACHED] 0824_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP29.log ]; then
    if [ -f ${ENCDIR}/0824_QP29.bin -a -f ${ENCDIR}/0824_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP29.log; then
        $DEC -b ${ENCDIR}/0824_QP29.bin --DumpBasename=${DUMPDIR}/0824_QP29 $OPTDEC  > ${DECDIR}/0824_QP29.log
        echo "[INFO] 0824_QP29 decoded"
      else
        echo "[INFO] 0824_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP29 already decoded";
 fi
fi

if (( $1 == 235 )); then
 if [ ! -f ${ENCDIR}/0824_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP32.bin $OPTENC > ${ENCDIR}/0824_QP32.log
    echo "[INFO] 0824_QP32 encoded"
    rm -f ${DECDIR}/0824_QP32.log; # force decode
 else
    echo "[CACHED] 0824_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP32.log ]; then
    if [ -f ${ENCDIR}/0824_QP32.bin -a -f ${ENCDIR}/0824_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP32.log; then
        $DEC -b ${ENCDIR}/0824_QP32.bin --DumpBasename=${DUMPDIR}/0824_QP32 $OPTDEC  > ${DECDIR}/0824_QP32.log
        echo "[INFO] 0824_QP32 decoded"
      else
        echo "[INFO] 0824_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP32 already decoded";
 fi
fi

if (( $1 == 236 )); then
 if [ ! -f ${ENCDIR}/0824_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP34.bin $OPTENC > ${ENCDIR}/0824_QP34.log
    echo "[INFO] 0824_QP34 encoded"
    rm -f ${DECDIR}/0824_QP34.log; # force decode
 else
    echo "[CACHED] 0824_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP34.log ]; then
    if [ -f ${ENCDIR}/0824_QP34.bin -a -f ${ENCDIR}/0824_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP34.log; then
        $DEC -b ${ENCDIR}/0824_QP34.bin --DumpBasename=${DUMPDIR}/0824_QP34 $OPTDEC  > ${DECDIR}/0824_QP34.log
        echo "[INFO] 0824_QP34 decoded"
      else
        echo "[INFO] 0824_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP34 already decoded";
 fi
fi

if (( $1 == 237 )); then
 if [ ! -f ${ENCDIR}/0824_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP37.bin $OPTENC > ${ENCDIR}/0824_QP37.log
    echo "[INFO] 0824_QP37 encoded"
    rm -f ${DECDIR}/0824_QP37.log; # force decode
 else
    echo "[CACHED] 0824_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP37.log ]; then
    if [ -f ${ENCDIR}/0824_QP37.bin -a -f ${ENCDIR}/0824_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP37.log; then
        $DEC -b ${ENCDIR}/0824_QP37.bin --DumpBasename=${DUMPDIR}/0824_QP37 $OPTDEC  > ${DECDIR}/0824_QP37.log
        echo "[INFO] 0824_QP37 decoded"
      else
        echo "[INFO] 0824_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP37 already decoded";
 fi
fi

if (( $1 == 238 )); then
 if [ ! -f ${ENCDIR}/0824_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP39.bin $OPTENC > ${ENCDIR}/0824_QP39.log
    echo "[INFO] 0824_QP39 encoded"
    rm -f ${DECDIR}/0824_QP39.log; # force decode
 else
    echo "[CACHED] 0824_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP39.log ]; then
    if [ -f ${ENCDIR}/0824_QP39.bin -a -f ${ENCDIR}/0824_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP39.log; then
        $DEC -b ${ENCDIR}/0824_QP39.bin --DumpBasename=${DUMPDIR}/0824_QP39 $OPTDEC  > ${DECDIR}/0824_QP39.log
        echo "[INFO] 0824_QP39 decoded"
      else
        echo "[INFO] 0824_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP39 already decoded";
 fi
fi

if (( $1 == 239 )); then
 if [ ! -f ${ENCDIR}/0824_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0824.cfg -i ${YUVDIR}/0824.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0824_QP42.bin $OPTENC > ${ENCDIR}/0824_QP42.log
    echo "[INFO] 0824_QP42 encoded"
    rm -f ${DECDIR}/0824_QP42.log; # force decode
 else
    echo "[CACHED] 0824_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0824_QP42.log ]; then
    if [ -f ${ENCDIR}/0824_QP42.bin -a -f ${ENCDIR}/0824_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0824_QP42.log; then
        $DEC -b ${ENCDIR}/0824_QP42.bin --DumpBasename=${DUMPDIR}/0824_QP42 $OPTDEC  > ${DECDIR}/0824_QP42.log
        echo "[INFO] 0824_QP42 decoded"
      else
        echo "[INFO] 0824_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0824_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0824_QP42 already decoded";
 fi
fi

if (( $1 == 240 )); then
 if [ ! -f ${ENCDIR}/0825_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP19.bin $OPTENC > ${ENCDIR}/0825_QP19.log
    echo "[INFO] 0825_QP19 encoded"
    rm -f ${DECDIR}/0825_QP19.log; # force decode
 else
    echo "[CACHED] 0825_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP19.log ]; then
    if [ -f ${ENCDIR}/0825_QP19.bin -a -f ${ENCDIR}/0825_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP19.log; then
        $DEC -b ${ENCDIR}/0825_QP19.bin --DumpBasename=${DUMPDIR}/0825_QP19 $OPTDEC  > ${DECDIR}/0825_QP19.log
        echo "[INFO] 0825_QP19 decoded"
      else
        echo "[INFO] 0825_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP19 already decoded";
 fi
fi

if (( $1 == 241 )); then
 if [ ! -f ${ENCDIR}/0825_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP22.bin $OPTENC > ${ENCDIR}/0825_QP22.log
    echo "[INFO] 0825_QP22 encoded"
    rm -f ${DECDIR}/0825_QP22.log; # force decode
 else
    echo "[CACHED] 0825_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP22.log ]; then
    if [ -f ${ENCDIR}/0825_QP22.bin -a -f ${ENCDIR}/0825_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP22.log; then
        $DEC -b ${ENCDIR}/0825_QP22.bin --DumpBasename=${DUMPDIR}/0825_QP22 $OPTDEC  > ${DECDIR}/0825_QP22.log
        echo "[INFO] 0825_QP22 decoded"
      else
        echo "[INFO] 0825_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP22 already decoded";
 fi
fi

if (( $1 == 242 )); then
 if [ ! -f ${ENCDIR}/0825_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP24.bin $OPTENC > ${ENCDIR}/0825_QP24.log
    echo "[INFO] 0825_QP24 encoded"
    rm -f ${DECDIR}/0825_QP24.log; # force decode
 else
    echo "[CACHED] 0825_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP24.log ]; then
    if [ -f ${ENCDIR}/0825_QP24.bin -a -f ${ENCDIR}/0825_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP24.log; then
        $DEC -b ${ENCDIR}/0825_QP24.bin --DumpBasename=${DUMPDIR}/0825_QP24 $OPTDEC  > ${DECDIR}/0825_QP24.log
        echo "[INFO] 0825_QP24 decoded"
      else
        echo "[INFO] 0825_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP24 already decoded";
 fi
fi

if (( $1 == 243 )); then
 if [ ! -f ${ENCDIR}/0825_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP27.bin $OPTENC > ${ENCDIR}/0825_QP27.log
    echo "[INFO] 0825_QP27 encoded"
    rm -f ${DECDIR}/0825_QP27.log; # force decode
 else
    echo "[CACHED] 0825_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP27.log ]; then
    if [ -f ${ENCDIR}/0825_QP27.bin -a -f ${ENCDIR}/0825_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP27.log; then
        $DEC -b ${ENCDIR}/0825_QP27.bin --DumpBasename=${DUMPDIR}/0825_QP27 $OPTDEC  > ${DECDIR}/0825_QP27.log
        echo "[INFO] 0825_QP27 decoded"
      else
        echo "[INFO] 0825_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP27 already decoded";
 fi
fi

if (( $1 == 244 )); then
 if [ ! -f ${ENCDIR}/0825_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP29.bin $OPTENC > ${ENCDIR}/0825_QP29.log
    echo "[INFO] 0825_QP29 encoded"
    rm -f ${DECDIR}/0825_QP29.log; # force decode
 else
    echo "[CACHED] 0825_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP29.log ]; then
    if [ -f ${ENCDIR}/0825_QP29.bin -a -f ${ENCDIR}/0825_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP29.log; then
        $DEC -b ${ENCDIR}/0825_QP29.bin --DumpBasename=${DUMPDIR}/0825_QP29 $OPTDEC  > ${DECDIR}/0825_QP29.log
        echo "[INFO] 0825_QP29 decoded"
      else
        echo "[INFO] 0825_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP29 already decoded";
 fi
fi

if (( $1 == 245 )); then
 if [ ! -f ${ENCDIR}/0825_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP32.bin $OPTENC > ${ENCDIR}/0825_QP32.log
    echo "[INFO] 0825_QP32 encoded"
    rm -f ${DECDIR}/0825_QP32.log; # force decode
 else
    echo "[CACHED] 0825_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP32.log ]; then
    if [ -f ${ENCDIR}/0825_QP32.bin -a -f ${ENCDIR}/0825_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP32.log; then
        $DEC -b ${ENCDIR}/0825_QP32.bin --DumpBasename=${DUMPDIR}/0825_QP32 $OPTDEC  > ${DECDIR}/0825_QP32.log
        echo "[INFO] 0825_QP32 decoded"
      else
        echo "[INFO] 0825_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP32 already decoded";
 fi
fi

if (( $1 == 246 )); then
 if [ ! -f ${ENCDIR}/0825_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP34.bin $OPTENC > ${ENCDIR}/0825_QP34.log
    echo "[INFO] 0825_QP34 encoded"
    rm -f ${DECDIR}/0825_QP34.log; # force decode
 else
    echo "[CACHED] 0825_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP34.log ]; then
    if [ -f ${ENCDIR}/0825_QP34.bin -a -f ${ENCDIR}/0825_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP34.log; then
        $DEC -b ${ENCDIR}/0825_QP34.bin --DumpBasename=${DUMPDIR}/0825_QP34 $OPTDEC  > ${DECDIR}/0825_QP34.log
        echo "[INFO] 0825_QP34 decoded"
      else
        echo "[INFO] 0825_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP34 already decoded";
 fi
fi

if (( $1 == 247 )); then
 if [ ! -f ${ENCDIR}/0825_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP37.bin $OPTENC > ${ENCDIR}/0825_QP37.log
    echo "[INFO] 0825_QP37 encoded"
    rm -f ${DECDIR}/0825_QP37.log; # force decode
 else
    echo "[CACHED] 0825_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP37.log ]; then
    if [ -f ${ENCDIR}/0825_QP37.bin -a -f ${ENCDIR}/0825_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP37.log; then
        $DEC -b ${ENCDIR}/0825_QP37.bin --DumpBasename=${DUMPDIR}/0825_QP37 $OPTDEC  > ${DECDIR}/0825_QP37.log
        echo "[INFO] 0825_QP37 decoded"
      else
        echo "[INFO] 0825_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP37 already decoded";
 fi
fi

if (( $1 == 248 )); then
 if [ ! -f ${ENCDIR}/0825_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP39.bin $OPTENC > ${ENCDIR}/0825_QP39.log
    echo "[INFO] 0825_QP39 encoded"
    rm -f ${DECDIR}/0825_QP39.log; # force decode
 else
    echo "[CACHED] 0825_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP39.log ]; then
    if [ -f ${ENCDIR}/0825_QP39.bin -a -f ${ENCDIR}/0825_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP39.log; then
        $DEC -b ${ENCDIR}/0825_QP39.bin --DumpBasename=${DUMPDIR}/0825_QP39 $OPTDEC  > ${DECDIR}/0825_QP39.log
        echo "[INFO] 0825_QP39 decoded"
      else
        echo "[INFO] 0825_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP39 already decoded";
 fi
fi

if (( $1 == 249 )); then
 if [ ! -f ${ENCDIR}/0825_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0825.cfg -i ${YUVDIR}/0825.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0825_QP42.bin $OPTENC > ${ENCDIR}/0825_QP42.log
    echo "[INFO] 0825_QP42 encoded"
    rm -f ${DECDIR}/0825_QP42.log; # force decode
 else
    echo "[CACHED] 0825_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0825_QP42.log ]; then
    if [ -f ${ENCDIR}/0825_QP42.bin -a -f ${ENCDIR}/0825_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0825_QP42.log; then
        $DEC -b ${ENCDIR}/0825_QP42.bin --DumpBasename=${DUMPDIR}/0825_QP42 $OPTDEC  > ${DECDIR}/0825_QP42.log
        echo "[INFO] 0825_QP42 decoded"
      else
        echo "[INFO] 0825_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0825_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0825_QP42 already decoded";
 fi
fi

if (( $1 == 250 )); then
 if [ ! -f ${ENCDIR}/0826_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP19.bin $OPTENC > ${ENCDIR}/0826_QP19.log
    echo "[INFO] 0826_QP19 encoded"
    rm -f ${DECDIR}/0826_QP19.log; # force decode
 else
    echo "[CACHED] 0826_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP19.log ]; then
    if [ -f ${ENCDIR}/0826_QP19.bin -a -f ${ENCDIR}/0826_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP19.log; then
        $DEC -b ${ENCDIR}/0826_QP19.bin --DumpBasename=${DUMPDIR}/0826_QP19 $OPTDEC  > ${DECDIR}/0826_QP19.log
        echo "[INFO] 0826_QP19 decoded"
      else
        echo "[INFO] 0826_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP19 already decoded";
 fi
fi

if (( $1 == 251 )); then
 if [ ! -f ${ENCDIR}/0826_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP22.bin $OPTENC > ${ENCDIR}/0826_QP22.log
    echo "[INFO] 0826_QP22 encoded"
    rm -f ${DECDIR}/0826_QP22.log; # force decode
 else
    echo "[CACHED] 0826_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP22.log ]; then
    if [ -f ${ENCDIR}/0826_QP22.bin -a -f ${ENCDIR}/0826_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP22.log; then
        $DEC -b ${ENCDIR}/0826_QP22.bin --DumpBasename=${DUMPDIR}/0826_QP22 $OPTDEC  > ${DECDIR}/0826_QP22.log
        echo "[INFO] 0826_QP22 decoded"
      else
        echo "[INFO] 0826_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP22 already decoded";
 fi
fi

if (( $1 == 252 )); then
 if [ ! -f ${ENCDIR}/0826_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP24.bin $OPTENC > ${ENCDIR}/0826_QP24.log
    echo "[INFO] 0826_QP24 encoded"
    rm -f ${DECDIR}/0826_QP24.log; # force decode
 else
    echo "[CACHED] 0826_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP24.log ]; then
    if [ -f ${ENCDIR}/0826_QP24.bin -a -f ${ENCDIR}/0826_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP24.log; then
        $DEC -b ${ENCDIR}/0826_QP24.bin --DumpBasename=${DUMPDIR}/0826_QP24 $OPTDEC  > ${DECDIR}/0826_QP24.log
        echo "[INFO] 0826_QP24 decoded"
      else
        echo "[INFO] 0826_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP24 already decoded";
 fi
fi

if (( $1 == 253 )); then
 if [ ! -f ${ENCDIR}/0826_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP27.bin $OPTENC > ${ENCDIR}/0826_QP27.log
    echo "[INFO] 0826_QP27 encoded"
    rm -f ${DECDIR}/0826_QP27.log; # force decode
 else
    echo "[CACHED] 0826_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP27.log ]; then
    if [ -f ${ENCDIR}/0826_QP27.bin -a -f ${ENCDIR}/0826_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP27.log; then
        $DEC -b ${ENCDIR}/0826_QP27.bin --DumpBasename=${DUMPDIR}/0826_QP27 $OPTDEC  > ${DECDIR}/0826_QP27.log
        echo "[INFO] 0826_QP27 decoded"
      else
        echo "[INFO] 0826_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP27 already decoded";
 fi
fi

if (( $1 == 254 )); then
 if [ ! -f ${ENCDIR}/0826_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP29.bin $OPTENC > ${ENCDIR}/0826_QP29.log
    echo "[INFO] 0826_QP29 encoded"
    rm -f ${DECDIR}/0826_QP29.log; # force decode
 else
    echo "[CACHED] 0826_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP29.log ]; then
    if [ -f ${ENCDIR}/0826_QP29.bin -a -f ${ENCDIR}/0826_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP29.log; then
        $DEC -b ${ENCDIR}/0826_QP29.bin --DumpBasename=${DUMPDIR}/0826_QP29 $OPTDEC  > ${DECDIR}/0826_QP29.log
        echo "[INFO] 0826_QP29 decoded"
      else
        echo "[INFO] 0826_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP29 already decoded";
 fi
fi

if (( $1 == 255 )); then
 if [ ! -f ${ENCDIR}/0826_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP32.bin $OPTENC > ${ENCDIR}/0826_QP32.log
    echo "[INFO] 0826_QP32 encoded"
    rm -f ${DECDIR}/0826_QP32.log; # force decode
 else
    echo "[CACHED] 0826_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP32.log ]; then
    if [ -f ${ENCDIR}/0826_QP32.bin -a -f ${ENCDIR}/0826_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP32.log; then
        $DEC -b ${ENCDIR}/0826_QP32.bin --DumpBasename=${DUMPDIR}/0826_QP32 $OPTDEC  > ${DECDIR}/0826_QP32.log
        echo "[INFO] 0826_QP32 decoded"
      else
        echo "[INFO] 0826_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP32 already decoded";
 fi
fi

if (( $1 == 256 )); then
 if [ ! -f ${ENCDIR}/0826_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP34.bin $OPTENC > ${ENCDIR}/0826_QP34.log
    echo "[INFO] 0826_QP34 encoded"
    rm -f ${DECDIR}/0826_QP34.log; # force decode
 else
    echo "[CACHED] 0826_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP34.log ]; then
    if [ -f ${ENCDIR}/0826_QP34.bin -a -f ${ENCDIR}/0826_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP34.log; then
        $DEC -b ${ENCDIR}/0826_QP34.bin --DumpBasename=${DUMPDIR}/0826_QP34 $OPTDEC  > ${DECDIR}/0826_QP34.log
        echo "[INFO] 0826_QP34 decoded"
      else
        echo "[INFO] 0826_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP34 already decoded";
 fi
fi

if (( $1 == 257 )); then
 if [ ! -f ${ENCDIR}/0826_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP37.bin $OPTENC > ${ENCDIR}/0826_QP37.log
    echo "[INFO] 0826_QP37 encoded"
    rm -f ${DECDIR}/0826_QP37.log; # force decode
 else
    echo "[CACHED] 0826_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP37.log ]; then
    if [ -f ${ENCDIR}/0826_QP37.bin -a -f ${ENCDIR}/0826_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP37.log; then
        $DEC -b ${ENCDIR}/0826_QP37.bin --DumpBasename=${DUMPDIR}/0826_QP37 $OPTDEC  > ${DECDIR}/0826_QP37.log
        echo "[INFO] 0826_QP37 decoded"
      else
        echo "[INFO] 0826_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP37 already decoded";
 fi
fi

if (( $1 == 258 )); then
 if [ ! -f ${ENCDIR}/0826_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP39.bin $OPTENC > ${ENCDIR}/0826_QP39.log
    echo "[INFO] 0826_QP39 encoded"
    rm -f ${DECDIR}/0826_QP39.log; # force decode
 else
    echo "[CACHED] 0826_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP39.log ]; then
    if [ -f ${ENCDIR}/0826_QP39.bin -a -f ${ENCDIR}/0826_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP39.log; then
        $DEC -b ${ENCDIR}/0826_QP39.bin --DumpBasename=${DUMPDIR}/0826_QP39 $OPTDEC  > ${DECDIR}/0826_QP39.log
        echo "[INFO] 0826_QP39 decoded"
      else
        echo "[INFO] 0826_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP39 already decoded";
 fi
fi

if (( $1 == 259 )); then
 if [ ! -f ${ENCDIR}/0826_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0826.cfg -i ${YUVDIR}/0826.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0826_QP42.bin $OPTENC > ${ENCDIR}/0826_QP42.log
    echo "[INFO] 0826_QP42 encoded"
    rm -f ${DECDIR}/0826_QP42.log; # force decode
 else
    echo "[CACHED] 0826_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0826_QP42.log ]; then
    if [ -f ${ENCDIR}/0826_QP42.bin -a -f ${ENCDIR}/0826_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0826_QP42.log; then
        $DEC -b ${ENCDIR}/0826_QP42.bin --DumpBasename=${DUMPDIR}/0826_QP42 $OPTDEC  > ${DECDIR}/0826_QP42.log
        echo "[INFO] 0826_QP42 decoded"
      else
        echo "[INFO] 0826_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0826_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0826_QP42 already decoded";
 fi
fi

if (( $1 == 260 )); then
 if [ ! -f ${ENCDIR}/0827_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP19.bin $OPTENC > ${ENCDIR}/0827_QP19.log
    echo "[INFO] 0827_QP19 encoded"
    rm -f ${DECDIR}/0827_QP19.log; # force decode
 else
    echo "[CACHED] 0827_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP19.log ]; then
    if [ -f ${ENCDIR}/0827_QP19.bin -a -f ${ENCDIR}/0827_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP19.log; then
        $DEC -b ${ENCDIR}/0827_QP19.bin --DumpBasename=${DUMPDIR}/0827_QP19 $OPTDEC  > ${DECDIR}/0827_QP19.log
        echo "[INFO] 0827_QP19 decoded"
      else
        echo "[INFO] 0827_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP19 already decoded";
 fi
fi

if (( $1 == 261 )); then
 if [ ! -f ${ENCDIR}/0827_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP22.bin $OPTENC > ${ENCDIR}/0827_QP22.log
    echo "[INFO] 0827_QP22 encoded"
    rm -f ${DECDIR}/0827_QP22.log; # force decode
 else
    echo "[CACHED] 0827_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP22.log ]; then
    if [ -f ${ENCDIR}/0827_QP22.bin -a -f ${ENCDIR}/0827_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP22.log; then
        $DEC -b ${ENCDIR}/0827_QP22.bin --DumpBasename=${DUMPDIR}/0827_QP22 $OPTDEC  > ${DECDIR}/0827_QP22.log
        echo "[INFO] 0827_QP22 decoded"
      else
        echo "[INFO] 0827_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP22 already decoded";
 fi
fi

if (( $1 == 262 )); then
 if [ ! -f ${ENCDIR}/0827_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP24.bin $OPTENC > ${ENCDIR}/0827_QP24.log
    echo "[INFO] 0827_QP24 encoded"
    rm -f ${DECDIR}/0827_QP24.log; # force decode
 else
    echo "[CACHED] 0827_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP24.log ]; then
    if [ -f ${ENCDIR}/0827_QP24.bin -a -f ${ENCDIR}/0827_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP24.log; then
        $DEC -b ${ENCDIR}/0827_QP24.bin --DumpBasename=${DUMPDIR}/0827_QP24 $OPTDEC  > ${DECDIR}/0827_QP24.log
        echo "[INFO] 0827_QP24 decoded"
      else
        echo "[INFO] 0827_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP24 already decoded";
 fi
fi

if (( $1 == 263 )); then
 if [ ! -f ${ENCDIR}/0827_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP27.bin $OPTENC > ${ENCDIR}/0827_QP27.log
    echo "[INFO] 0827_QP27 encoded"
    rm -f ${DECDIR}/0827_QP27.log; # force decode
 else
    echo "[CACHED] 0827_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP27.log ]; then
    if [ -f ${ENCDIR}/0827_QP27.bin -a -f ${ENCDIR}/0827_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP27.log; then
        $DEC -b ${ENCDIR}/0827_QP27.bin --DumpBasename=${DUMPDIR}/0827_QP27 $OPTDEC  > ${DECDIR}/0827_QP27.log
        echo "[INFO] 0827_QP27 decoded"
      else
        echo "[INFO] 0827_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP27 already decoded";
 fi
fi

if (( $1 == 264 )); then
 if [ ! -f ${ENCDIR}/0827_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP29.bin $OPTENC > ${ENCDIR}/0827_QP29.log
    echo "[INFO] 0827_QP29 encoded"
    rm -f ${DECDIR}/0827_QP29.log; # force decode
 else
    echo "[CACHED] 0827_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP29.log ]; then
    if [ -f ${ENCDIR}/0827_QP29.bin -a -f ${ENCDIR}/0827_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP29.log; then
        $DEC -b ${ENCDIR}/0827_QP29.bin --DumpBasename=${DUMPDIR}/0827_QP29 $OPTDEC  > ${DECDIR}/0827_QP29.log
        echo "[INFO] 0827_QP29 decoded"
      else
        echo "[INFO] 0827_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP29 already decoded";
 fi
fi

if (( $1 == 265 )); then
 if [ ! -f ${ENCDIR}/0827_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP32.bin $OPTENC > ${ENCDIR}/0827_QP32.log
    echo "[INFO] 0827_QP32 encoded"
    rm -f ${DECDIR}/0827_QP32.log; # force decode
 else
    echo "[CACHED] 0827_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP32.log ]; then
    if [ -f ${ENCDIR}/0827_QP32.bin -a -f ${ENCDIR}/0827_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP32.log; then
        $DEC -b ${ENCDIR}/0827_QP32.bin --DumpBasename=${DUMPDIR}/0827_QP32 $OPTDEC  > ${DECDIR}/0827_QP32.log
        echo "[INFO] 0827_QP32 decoded"
      else
        echo "[INFO] 0827_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP32 already decoded";
 fi
fi

if (( $1 == 266 )); then
 if [ ! -f ${ENCDIR}/0827_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP34.bin $OPTENC > ${ENCDIR}/0827_QP34.log
    echo "[INFO] 0827_QP34 encoded"
    rm -f ${DECDIR}/0827_QP34.log; # force decode
 else
    echo "[CACHED] 0827_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP34.log ]; then
    if [ -f ${ENCDIR}/0827_QP34.bin -a -f ${ENCDIR}/0827_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP34.log; then
        $DEC -b ${ENCDIR}/0827_QP34.bin --DumpBasename=${DUMPDIR}/0827_QP34 $OPTDEC  > ${DECDIR}/0827_QP34.log
        echo "[INFO] 0827_QP34 decoded"
      else
        echo "[INFO] 0827_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP34 already decoded";
 fi
fi

if (( $1 == 267 )); then
 if [ ! -f ${ENCDIR}/0827_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP37.bin $OPTENC > ${ENCDIR}/0827_QP37.log
    echo "[INFO] 0827_QP37 encoded"
    rm -f ${DECDIR}/0827_QP37.log; # force decode
 else
    echo "[CACHED] 0827_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP37.log ]; then
    if [ -f ${ENCDIR}/0827_QP37.bin -a -f ${ENCDIR}/0827_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP37.log; then
        $DEC -b ${ENCDIR}/0827_QP37.bin --DumpBasename=${DUMPDIR}/0827_QP37 $OPTDEC  > ${DECDIR}/0827_QP37.log
        echo "[INFO] 0827_QP37 decoded"
      else
        echo "[INFO] 0827_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP37 already decoded";
 fi
fi

if (( $1 == 268 )); then
 if [ ! -f ${ENCDIR}/0827_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP39.bin $OPTENC > ${ENCDIR}/0827_QP39.log
    echo "[INFO] 0827_QP39 encoded"
    rm -f ${DECDIR}/0827_QP39.log; # force decode
 else
    echo "[CACHED] 0827_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP39.log ]; then
    if [ -f ${ENCDIR}/0827_QP39.bin -a -f ${ENCDIR}/0827_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP39.log; then
        $DEC -b ${ENCDIR}/0827_QP39.bin --DumpBasename=${DUMPDIR}/0827_QP39 $OPTDEC  > ${DECDIR}/0827_QP39.log
        echo "[INFO] 0827_QP39 decoded"
      else
        echo "[INFO] 0827_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP39 already decoded";
 fi
fi

if (( $1 == 269 )); then
 if [ ! -f ${ENCDIR}/0827_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0827.cfg -i ${YUVDIR}/0827.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0827_QP42.bin $OPTENC > ${ENCDIR}/0827_QP42.log
    echo "[INFO] 0827_QP42 encoded"
    rm -f ${DECDIR}/0827_QP42.log; # force decode
 else
    echo "[CACHED] 0827_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0827_QP42.log ]; then
    if [ -f ${ENCDIR}/0827_QP42.bin -a -f ${ENCDIR}/0827_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0827_QP42.log; then
        $DEC -b ${ENCDIR}/0827_QP42.bin --DumpBasename=${DUMPDIR}/0827_QP42 $OPTDEC  > ${DECDIR}/0827_QP42.log
        echo "[INFO] 0827_QP42 decoded"
      else
        echo "[INFO] 0827_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0827_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0827_QP42 already decoded";
 fi
fi

if (( $1 == 270 )); then
 if [ ! -f ${ENCDIR}/0828_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP19.bin $OPTENC > ${ENCDIR}/0828_QP19.log
    echo "[INFO] 0828_QP19 encoded"
    rm -f ${DECDIR}/0828_QP19.log; # force decode
 else
    echo "[CACHED] 0828_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP19.log ]; then
    if [ -f ${ENCDIR}/0828_QP19.bin -a -f ${ENCDIR}/0828_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP19.log; then
        $DEC -b ${ENCDIR}/0828_QP19.bin --DumpBasename=${DUMPDIR}/0828_QP19 $OPTDEC  > ${DECDIR}/0828_QP19.log
        echo "[INFO] 0828_QP19 decoded"
      else
        echo "[INFO] 0828_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP19 already decoded";
 fi
fi

if (( $1 == 271 )); then
 if [ ! -f ${ENCDIR}/0828_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP22.bin $OPTENC > ${ENCDIR}/0828_QP22.log
    echo "[INFO] 0828_QP22 encoded"
    rm -f ${DECDIR}/0828_QP22.log; # force decode
 else
    echo "[CACHED] 0828_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP22.log ]; then
    if [ -f ${ENCDIR}/0828_QP22.bin -a -f ${ENCDIR}/0828_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP22.log; then
        $DEC -b ${ENCDIR}/0828_QP22.bin --DumpBasename=${DUMPDIR}/0828_QP22 $OPTDEC  > ${DECDIR}/0828_QP22.log
        echo "[INFO] 0828_QP22 decoded"
      else
        echo "[INFO] 0828_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP22 already decoded";
 fi
fi

if (( $1 == 272 )); then
 if [ ! -f ${ENCDIR}/0828_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP24.bin $OPTENC > ${ENCDIR}/0828_QP24.log
    echo "[INFO] 0828_QP24 encoded"
    rm -f ${DECDIR}/0828_QP24.log; # force decode
 else
    echo "[CACHED] 0828_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP24.log ]; then
    if [ -f ${ENCDIR}/0828_QP24.bin -a -f ${ENCDIR}/0828_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP24.log; then
        $DEC -b ${ENCDIR}/0828_QP24.bin --DumpBasename=${DUMPDIR}/0828_QP24 $OPTDEC  > ${DECDIR}/0828_QP24.log
        echo "[INFO] 0828_QP24 decoded"
      else
        echo "[INFO] 0828_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP24 already decoded";
 fi
fi

if (( $1 == 273 )); then
 if [ ! -f ${ENCDIR}/0828_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP27.bin $OPTENC > ${ENCDIR}/0828_QP27.log
    echo "[INFO] 0828_QP27 encoded"
    rm -f ${DECDIR}/0828_QP27.log; # force decode
 else
    echo "[CACHED] 0828_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP27.log ]; then
    if [ -f ${ENCDIR}/0828_QP27.bin -a -f ${ENCDIR}/0828_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP27.log; then
        $DEC -b ${ENCDIR}/0828_QP27.bin --DumpBasename=${DUMPDIR}/0828_QP27 $OPTDEC  > ${DECDIR}/0828_QP27.log
        echo "[INFO] 0828_QP27 decoded"
      else
        echo "[INFO] 0828_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP27 already decoded";
 fi
fi

if (( $1 == 274 )); then
 if [ ! -f ${ENCDIR}/0828_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP29.bin $OPTENC > ${ENCDIR}/0828_QP29.log
    echo "[INFO] 0828_QP29 encoded"
    rm -f ${DECDIR}/0828_QP29.log; # force decode
 else
    echo "[CACHED] 0828_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP29.log ]; then
    if [ -f ${ENCDIR}/0828_QP29.bin -a -f ${ENCDIR}/0828_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP29.log; then
        $DEC -b ${ENCDIR}/0828_QP29.bin --DumpBasename=${DUMPDIR}/0828_QP29 $OPTDEC  > ${DECDIR}/0828_QP29.log
        echo "[INFO] 0828_QP29 decoded"
      else
        echo "[INFO] 0828_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP29 already decoded";
 fi
fi

if (( $1 == 275 )); then
 if [ ! -f ${ENCDIR}/0828_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP32.bin $OPTENC > ${ENCDIR}/0828_QP32.log
    echo "[INFO] 0828_QP32 encoded"
    rm -f ${DECDIR}/0828_QP32.log; # force decode
 else
    echo "[CACHED] 0828_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP32.log ]; then
    if [ -f ${ENCDIR}/0828_QP32.bin -a -f ${ENCDIR}/0828_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP32.log; then
        $DEC -b ${ENCDIR}/0828_QP32.bin --DumpBasename=${DUMPDIR}/0828_QP32 $OPTDEC  > ${DECDIR}/0828_QP32.log
        echo "[INFO] 0828_QP32 decoded"
      else
        echo "[INFO] 0828_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP32 already decoded";
 fi
fi

if (( $1 == 276 )); then
 if [ ! -f ${ENCDIR}/0828_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP34.bin $OPTENC > ${ENCDIR}/0828_QP34.log
    echo "[INFO] 0828_QP34 encoded"
    rm -f ${DECDIR}/0828_QP34.log; # force decode
 else
    echo "[CACHED] 0828_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP34.log ]; then
    if [ -f ${ENCDIR}/0828_QP34.bin -a -f ${ENCDIR}/0828_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP34.log; then
        $DEC -b ${ENCDIR}/0828_QP34.bin --DumpBasename=${DUMPDIR}/0828_QP34 $OPTDEC  > ${DECDIR}/0828_QP34.log
        echo "[INFO] 0828_QP34 decoded"
      else
        echo "[INFO] 0828_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP34 already decoded";
 fi
fi

if (( $1 == 277 )); then
 if [ ! -f ${ENCDIR}/0828_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP37.bin $OPTENC > ${ENCDIR}/0828_QP37.log
    echo "[INFO] 0828_QP37 encoded"
    rm -f ${DECDIR}/0828_QP37.log; # force decode
 else
    echo "[CACHED] 0828_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP37.log ]; then
    if [ -f ${ENCDIR}/0828_QP37.bin -a -f ${ENCDIR}/0828_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP37.log; then
        $DEC -b ${ENCDIR}/0828_QP37.bin --DumpBasename=${DUMPDIR}/0828_QP37 $OPTDEC  > ${DECDIR}/0828_QP37.log
        echo "[INFO] 0828_QP37 decoded"
      else
        echo "[INFO] 0828_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP37 already decoded";
 fi
fi

if (( $1 == 278 )); then
 if [ ! -f ${ENCDIR}/0828_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP39.bin $OPTENC > ${ENCDIR}/0828_QP39.log
    echo "[INFO] 0828_QP39 encoded"
    rm -f ${DECDIR}/0828_QP39.log; # force decode
 else
    echo "[CACHED] 0828_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP39.log ]; then
    if [ -f ${ENCDIR}/0828_QP39.bin -a -f ${ENCDIR}/0828_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP39.log; then
        $DEC -b ${ENCDIR}/0828_QP39.bin --DumpBasename=${DUMPDIR}/0828_QP39 $OPTDEC  > ${DECDIR}/0828_QP39.log
        echo "[INFO] 0828_QP39 decoded"
      else
        echo "[INFO] 0828_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP39 already decoded";
 fi
fi

if (( $1 == 279 )); then
 if [ ! -f ${ENCDIR}/0828_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0828.cfg -i ${YUVDIR}/0828.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0828_QP42.bin $OPTENC > ${ENCDIR}/0828_QP42.log
    echo "[INFO] 0828_QP42 encoded"
    rm -f ${DECDIR}/0828_QP42.log; # force decode
 else
    echo "[CACHED] 0828_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0828_QP42.log ]; then
    if [ -f ${ENCDIR}/0828_QP42.bin -a -f ${ENCDIR}/0828_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0828_QP42.log; then
        $DEC -b ${ENCDIR}/0828_QP42.bin --DumpBasename=${DUMPDIR}/0828_QP42 $OPTDEC  > ${DECDIR}/0828_QP42.log
        echo "[INFO] 0828_QP42 decoded"
      else
        echo "[INFO] 0828_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0828_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0828_QP42 already decoded";
 fi
fi

if (( $1 == 280 )); then
 if [ ! -f ${ENCDIR}/0829_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP19.bin $OPTENC > ${ENCDIR}/0829_QP19.log
    echo "[INFO] 0829_QP19 encoded"
    rm -f ${DECDIR}/0829_QP19.log; # force decode
 else
    echo "[CACHED] 0829_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP19.log ]; then
    if [ -f ${ENCDIR}/0829_QP19.bin -a -f ${ENCDIR}/0829_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP19.log; then
        $DEC -b ${ENCDIR}/0829_QP19.bin --DumpBasename=${DUMPDIR}/0829_QP19 $OPTDEC  > ${DECDIR}/0829_QP19.log
        echo "[INFO] 0829_QP19 decoded"
      else
        echo "[INFO] 0829_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP19 already decoded";
 fi
fi

if (( $1 == 281 )); then
 if [ ! -f ${ENCDIR}/0829_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP22.bin $OPTENC > ${ENCDIR}/0829_QP22.log
    echo "[INFO] 0829_QP22 encoded"
    rm -f ${DECDIR}/0829_QP22.log; # force decode
 else
    echo "[CACHED] 0829_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP22.log ]; then
    if [ -f ${ENCDIR}/0829_QP22.bin -a -f ${ENCDIR}/0829_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP22.log; then
        $DEC -b ${ENCDIR}/0829_QP22.bin --DumpBasename=${DUMPDIR}/0829_QP22 $OPTDEC  > ${DECDIR}/0829_QP22.log
        echo "[INFO] 0829_QP22 decoded"
      else
        echo "[INFO] 0829_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP22 already decoded";
 fi
fi

if (( $1 == 282 )); then
 if [ ! -f ${ENCDIR}/0829_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP24.bin $OPTENC > ${ENCDIR}/0829_QP24.log
    echo "[INFO] 0829_QP24 encoded"
    rm -f ${DECDIR}/0829_QP24.log; # force decode
 else
    echo "[CACHED] 0829_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP24.log ]; then
    if [ -f ${ENCDIR}/0829_QP24.bin -a -f ${ENCDIR}/0829_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP24.log; then
        $DEC -b ${ENCDIR}/0829_QP24.bin --DumpBasename=${DUMPDIR}/0829_QP24 $OPTDEC  > ${DECDIR}/0829_QP24.log
        echo "[INFO] 0829_QP24 decoded"
      else
        echo "[INFO] 0829_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP24 already decoded";
 fi
fi

if (( $1 == 283 )); then
 if [ ! -f ${ENCDIR}/0829_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP27.bin $OPTENC > ${ENCDIR}/0829_QP27.log
    echo "[INFO] 0829_QP27 encoded"
    rm -f ${DECDIR}/0829_QP27.log; # force decode
 else
    echo "[CACHED] 0829_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP27.log ]; then
    if [ -f ${ENCDIR}/0829_QP27.bin -a -f ${ENCDIR}/0829_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP27.log; then
        $DEC -b ${ENCDIR}/0829_QP27.bin --DumpBasename=${DUMPDIR}/0829_QP27 $OPTDEC  > ${DECDIR}/0829_QP27.log
        echo "[INFO] 0829_QP27 decoded"
      else
        echo "[INFO] 0829_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP27 already decoded";
 fi
fi

if (( $1 == 284 )); then
 if [ ! -f ${ENCDIR}/0829_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP29.bin $OPTENC > ${ENCDIR}/0829_QP29.log
    echo "[INFO] 0829_QP29 encoded"
    rm -f ${DECDIR}/0829_QP29.log; # force decode
 else
    echo "[CACHED] 0829_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP29.log ]; then
    if [ -f ${ENCDIR}/0829_QP29.bin -a -f ${ENCDIR}/0829_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP29.log; then
        $DEC -b ${ENCDIR}/0829_QP29.bin --DumpBasename=${DUMPDIR}/0829_QP29 $OPTDEC  > ${DECDIR}/0829_QP29.log
        echo "[INFO] 0829_QP29 decoded"
      else
        echo "[INFO] 0829_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP29 already decoded";
 fi
fi

if (( $1 == 285 )); then
 if [ ! -f ${ENCDIR}/0829_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP32.bin $OPTENC > ${ENCDIR}/0829_QP32.log
    echo "[INFO] 0829_QP32 encoded"
    rm -f ${DECDIR}/0829_QP32.log; # force decode
 else
    echo "[CACHED] 0829_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP32.log ]; then
    if [ -f ${ENCDIR}/0829_QP32.bin -a -f ${ENCDIR}/0829_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP32.log; then
        $DEC -b ${ENCDIR}/0829_QP32.bin --DumpBasename=${DUMPDIR}/0829_QP32 $OPTDEC  > ${DECDIR}/0829_QP32.log
        echo "[INFO] 0829_QP32 decoded"
      else
        echo "[INFO] 0829_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP32 already decoded";
 fi
fi

if (( $1 == 286 )); then
 if [ ! -f ${ENCDIR}/0829_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP34.bin $OPTENC > ${ENCDIR}/0829_QP34.log
    echo "[INFO] 0829_QP34 encoded"
    rm -f ${DECDIR}/0829_QP34.log; # force decode
 else
    echo "[CACHED] 0829_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP34.log ]; then
    if [ -f ${ENCDIR}/0829_QP34.bin -a -f ${ENCDIR}/0829_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP34.log; then
        $DEC -b ${ENCDIR}/0829_QP34.bin --DumpBasename=${DUMPDIR}/0829_QP34 $OPTDEC  > ${DECDIR}/0829_QP34.log
        echo "[INFO] 0829_QP34 decoded"
      else
        echo "[INFO] 0829_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP34 already decoded";
 fi
fi

if (( $1 == 287 )); then
 if [ ! -f ${ENCDIR}/0829_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP37.bin $OPTENC > ${ENCDIR}/0829_QP37.log
    echo "[INFO] 0829_QP37 encoded"
    rm -f ${DECDIR}/0829_QP37.log; # force decode
 else
    echo "[CACHED] 0829_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP37.log ]; then
    if [ -f ${ENCDIR}/0829_QP37.bin -a -f ${ENCDIR}/0829_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP37.log; then
        $DEC -b ${ENCDIR}/0829_QP37.bin --DumpBasename=${DUMPDIR}/0829_QP37 $OPTDEC  > ${DECDIR}/0829_QP37.log
        echo "[INFO] 0829_QP37 decoded"
      else
        echo "[INFO] 0829_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP37 already decoded";
 fi
fi

if (( $1 == 288 )); then
 if [ ! -f ${ENCDIR}/0829_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP39.bin $OPTENC > ${ENCDIR}/0829_QP39.log
    echo "[INFO] 0829_QP39 encoded"
    rm -f ${DECDIR}/0829_QP39.log; # force decode
 else
    echo "[CACHED] 0829_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP39.log ]; then
    if [ -f ${ENCDIR}/0829_QP39.bin -a -f ${ENCDIR}/0829_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP39.log; then
        $DEC -b ${ENCDIR}/0829_QP39.bin --DumpBasename=${DUMPDIR}/0829_QP39 $OPTDEC  > ${DECDIR}/0829_QP39.log
        echo "[INFO] 0829_QP39 decoded"
      else
        echo "[INFO] 0829_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP39 already decoded";
 fi
fi

if (( $1 == 289 )); then
 if [ ! -f ${ENCDIR}/0829_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0829.cfg -i ${YUVDIR}/0829.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0829_QP42.bin $OPTENC > ${ENCDIR}/0829_QP42.log
    echo "[INFO] 0829_QP42 encoded"
    rm -f ${DECDIR}/0829_QP42.log; # force decode
 else
    echo "[CACHED] 0829_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0829_QP42.log ]; then
    if [ -f ${ENCDIR}/0829_QP42.bin -a -f ${ENCDIR}/0829_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0829_QP42.log; then
        $DEC -b ${ENCDIR}/0829_QP42.bin --DumpBasename=${DUMPDIR}/0829_QP42 $OPTDEC  > ${DECDIR}/0829_QP42.log
        echo "[INFO] 0829_QP42 decoded"
      else
        echo "[INFO] 0829_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0829_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0829_QP42 already decoded";
 fi
fi

if (( $1 == 290 )); then
 if [ ! -f ${ENCDIR}/0830_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP19.bin $OPTENC > ${ENCDIR}/0830_QP19.log
    echo "[INFO] 0830_QP19 encoded"
    rm -f ${DECDIR}/0830_QP19.log; # force decode
 else
    echo "[CACHED] 0830_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP19.log ]; then
    if [ -f ${ENCDIR}/0830_QP19.bin -a -f ${ENCDIR}/0830_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP19.log; then
        $DEC -b ${ENCDIR}/0830_QP19.bin --DumpBasename=${DUMPDIR}/0830_QP19 $OPTDEC  > ${DECDIR}/0830_QP19.log
        echo "[INFO] 0830_QP19 decoded"
      else
        echo "[INFO] 0830_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP19 already decoded";
 fi
fi

if (( $1 == 291 )); then
 if [ ! -f ${ENCDIR}/0830_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP22.bin $OPTENC > ${ENCDIR}/0830_QP22.log
    echo "[INFO] 0830_QP22 encoded"
    rm -f ${DECDIR}/0830_QP22.log; # force decode
 else
    echo "[CACHED] 0830_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP22.log ]; then
    if [ -f ${ENCDIR}/0830_QP22.bin -a -f ${ENCDIR}/0830_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP22.log; then
        $DEC -b ${ENCDIR}/0830_QP22.bin --DumpBasename=${DUMPDIR}/0830_QP22 $OPTDEC  > ${DECDIR}/0830_QP22.log
        echo "[INFO] 0830_QP22 decoded"
      else
        echo "[INFO] 0830_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP22 already decoded";
 fi
fi

if (( $1 == 292 )); then
 if [ ! -f ${ENCDIR}/0830_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP24.bin $OPTENC > ${ENCDIR}/0830_QP24.log
    echo "[INFO] 0830_QP24 encoded"
    rm -f ${DECDIR}/0830_QP24.log; # force decode
 else
    echo "[CACHED] 0830_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP24.log ]; then
    if [ -f ${ENCDIR}/0830_QP24.bin -a -f ${ENCDIR}/0830_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP24.log; then
        $DEC -b ${ENCDIR}/0830_QP24.bin --DumpBasename=${DUMPDIR}/0830_QP24 $OPTDEC  > ${DECDIR}/0830_QP24.log
        echo "[INFO] 0830_QP24 decoded"
      else
        echo "[INFO] 0830_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP24 already decoded";
 fi
fi

if (( $1 == 293 )); then
 if [ ! -f ${ENCDIR}/0830_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP27.bin $OPTENC > ${ENCDIR}/0830_QP27.log
    echo "[INFO] 0830_QP27 encoded"
    rm -f ${DECDIR}/0830_QP27.log; # force decode
 else
    echo "[CACHED] 0830_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP27.log ]; then
    if [ -f ${ENCDIR}/0830_QP27.bin -a -f ${ENCDIR}/0830_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP27.log; then
        $DEC -b ${ENCDIR}/0830_QP27.bin --DumpBasename=${DUMPDIR}/0830_QP27 $OPTDEC  > ${DECDIR}/0830_QP27.log
        echo "[INFO] 0830_QP27 decoded"
      else
        echo "[INFO] 0830_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP27 already decoded";
 fi
fi

if (( $1 == 294 )); then
 if [ ! -f ${ENCDIR}/0830_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP29.bin $OPTENC > ${ENCDIR}/0830_QP29.log
    echo "[INFO] 0830_QP29 encoded"
    rm -f ${DECDIR}/0830_QP29.log; # force decode
 else
    echo "[CACHED] 0830_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP29.log ]; then
    if [ -f ${ENCDIR}/0830_QP29.bin -a -f ${ENCDIR}/0830_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP29.log; then
        $DEC -b ${ENCDIR}/0830_QP29.bin --DumpBasename=${DUMPDIR}/0830_QP29 $OPTDEC  > ${DECDIR}/0830_QP29.log
        echo "[INFO] 0830_QP29 decoded"
      else
        echo "[INFO] 0830_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP29 already decoded";
 fi
fi

if (( $1 == 295 )); then
 if [ ! -f ${ENCDIR}/0830_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP32.bin $OPTENC > ${ENCDIR}/0830_QP32.log
    echo "[INFO] 0830_QP32 encoded"
    rm -f ${DECDIR}/0830_QP32.log; # force decode
 else
    echo "[CACHED] 0830_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP32.log ]; then
    if [ -f ${ENCDIR}/0830_QP32.bin -a -f ${ENCDIR}/0830_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP32.log; then
        $DEC -b ${ENCDIR}/0830_QP32.bin --DumpBasename=${DUMPDIR}/0830_QP32 $OPTDEC  > ${DECDIR}/0830_QP32.log
        echo "[INFO] 0830_QP32 decoded"
      else
        echo "[INFO] 0830_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP32 already decoded";
 fi
fi

if (( $1 == 296 )); then
 if [ ! -f ${ENCDIR}/0830_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP34.bin $OPTENC > ${ENCDIR}/0830_QP34.log
    echo "[INFO] 0830_QP34 encoded"
    rm -f ${DECDIR}/0830_QP34.log; # force decode
 else
    echo "[CACHED] 0830_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP34.log ]; then
    if [ -f ${ENCDIR}/0830_QP34.bin -a -f ${ENCDIR}/0830_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP34.log; then
        $DEC -b ${ENCDIR}/0830_QP34.bin --DumpBasename=${DUMPDIR}/0830_QP34 $OPTDEC  > ${DECDIR}/0830_QP34.log
        echo "[INFO] 0830_QP34 decoded"
      else
        echo "[INFO] 0830_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP34 already decoded";
 fi
fi

if (( $1 == 297 )); then
 if [ ! -f ${ENCDIR}/0830_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP37.bin $OPTENC > ${ENCDIR}/0830_QP37.log
    echo "[INFO] 0830_QP37 encoded"
    rm -f ${DECDIR}/0830_QP37.log; # force decode
 else
    echo "[CACHED] 0830_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP37.log ]; then
    if [ -f ${ENCDIR}/0830_QP37.bin -a -f ${ENCDIR}/0830_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP37.log; then
        $DEC -b ${ENCDIR}/0830_QP37.bin --DumpBasename=${DUMPDIR}/0830_QP37 $OPTDEC  > ${DECDIR}/0830_QP37.log
        echo "[INFO] 0830_QP37 decoded"
      else
        echo "[INFO] 0830_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP37 already decoded";
 fi
fi

if (( $1 == 298 )); then
 if [ ! -f ${ENCDIR}/0830_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP39.bin $OPTENC > ${ENCDIR}/0830_QP39.log
    echo "[INFO] 0830_QP39 encoded"
    rm -f ${DECDIR}/0830_QP39.log; # force decode
 else
    echo "[CACHED] 0830_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP39.log ]; then
    if [ -f ${ENCDIR}/0830_QP39.bin -a -f ${ENCDIR}/0830_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP39.log; then
        $DEC -b ${ENCDIR}/0830_QP39.bin --DumpBasename=${DUMPDIR}/0830_QP39 $OPTDEC  > ${DECDIR}/0830_QP39.log
        echo "[INFO] 0830_QP39 decoded"
      else
        echo "[INFO] 0830_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP39 already decoded";
 fi
fi

if (( $1 == 299 )); then
 if [ ! -f ${ENCDIR}/0830_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0830.cfg -i ${YUVDIR}/0830.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0830_QP42.bin $OPTENC > ${ENCDIR}/0830_QP42.log
    echo "[INFO] 0830_QP42 encoded"
    rm -f ${DECDIR}/0830_QP42.log; # force decode
 else
    echo "[CACHED] 0830_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0830_QP42.log ]; then
    if [ -f ${ENCDIR}/0830_QP42.bin -a -f ${ENCDIR}/0830_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0830_QP42.log; then
        $DEC -b ${ENCDIR}/0830_QP42.bin --DumpBasename=${DUMPDIR}/0830_QP42 $OPTDEC  > ${DECDIR}/0830_QP42.log
        echo "[INFO] 0830_QP42 decoded"
      else
        echo "[INFO] 0830_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0830_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0830_QP42 already decoded";
 fi
fi

if (( $1 == 300 )); then
 if [ ! -f ${ENCDIR}/0831_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP19.bin $OPTENC > ${ENCDIR}/0831_QP19.log
    echo "[INFO] 0831_QP19 encoded"
    rm -f ${DECDIR}/0831_QP19.log; # force decode
 else
    echo "[CACHED] 0831_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP19.log ]; then
    if [ -f ${ENCDIR}/0831_QP19.bin -a -f ${ENCDIR}/0831_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP19.log; then
        $DEC -b ${ENCDIR}/0831_QP19.bin --DumpBasename=${DUMPDIR}/0831_QP19 $OPTDEC  > ${DECDIR}/0831_QP19.log
        echo "[INFO] 0831_QP19 decoded"
      else
        echo "[INFO] 0831_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP19 already decoded";
 fi
fi

if (( $1 == 301 )); then
 if [ ! -f ${ENCDIR}/0831_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP22.bin $OPTENC > ${ENCDIR}/0831_QP22.log
    echo "[INFO] 0831_QP22 encoded"
    rm -f ${DECDIR}/0831_QP22.log; # force decode
 else
    echo "[CACHED] 0831_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP22.log ]; then
    if [ -f ${ENCDIR}/0831_QP22.bin -a -f ${ENCDIR}/0831_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP22.log; then
        $DEC -b ${ENCDIR}/0831_QP22.bin --DumpBasename=${DUMPDIR}/0831_QP22 $OPTDEC  > ${DECDIR}/0831_QP22.log
        echo "[INFO] 0831_QP22 decoded"
      else
        echo "[INFO] 0831_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP22 already decoded";
 fi
fi

if (( $1 == 302 )); then
 if [ ! -f ${ENCDIR}/0831_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP24.bin $OPTENC > ${ENCDIR}/0831_QP24.log
    echo "[INFO] 0831_QP24 encoded"
    rm -f ${DECDIR}/0831_QP24.log; # force decode
 else
    echo "[CACHED] 0831_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP24.log ]; then
    if [ -f ${ENCDIR}/0831_QP24.bin -a -f ${ENCDIR}/0831_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP24.log; then
        $DEC -b ${ENCDIR}/0831_QP24.bin --DumpBasename=${DUMPDIR}/0831_QP24 $OPTDEC  > ${DECDIR}/0831_QP24.log
        echo "[INFO] 0831_QP24 decoded"
      else
        echo "[INFO] 0831_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP24 already decoded";
 fi
fi

if (( $1 == 303 )); then
 if [ ! -f ${ENCDIR}/0831_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP27.bin $OPTENC > ${ENCDIR}/0831_QP27.log
    echo "[INFO] 0831_QP27 encoded"
    rm -f ${DECDIR}/0831_QP27.log; # force decode
 else
    echo "[CACHED] 0831_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP27.log ]; then
    if [ -f ${ENCDIR}/0831_QP27.bin -a -f ${ENCDIR}/0831_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP27.log; then
        $DEC -b ${ENCDIR}/0831_QP27.bin --DumpBasename=${DUMPDIR}/0831_QP27 $OPTDEC  > ${DECDIR}/0831_QP27.log
        echo "[INFO] 0831_QP27 decoded"
      else
        echo "[INFO] 0831_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP27 already decoded";
 fi
fi

if (( $1 == 304 )); then
 if [ ! -f ${ENCDIR}/0831_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP29.bin $OPTENC > ${ENCDIR}/0831_QP29.log
    echo "[INFO] 0831_QP29 encoded"
    rm -f ${DECDIR}/0831_QP29.log; # force decode
 else
    echo "[CACHED] 0831_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP29.log ]; then
    if [ -f ${ENCDIR}/0831_QP29.bin -a -f ${ENCDIR}/0831_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP29.log; then
        $DEC -b ${ENCDIR}/0831_QP29.bin --DumpBasename=${DUMPDIR}/0831_QP29 $OPTDEC  > ${DECDIR}/0831_QP29.log
        echo "[INFO] 0831_QP29 decoded"
      else
        echo "[INFO] 0831_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP29 already decoded";
 fi
fi

if (( $1 == 305 )); then
 if [ ! -f ${ENCDIR}/0831_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP32.bin $OPTENC > ${ENCDIR}/0831_QP32.log
    echo "[INFO] 0831_QP32 encoded"
    rm -f ${DECDIR}/0831_QP32.log; # force decode
 else
    echo "[CACHED] 0831_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP32.log ]; then
    if [ -f ${ENCDIR}/0831_QP32.bin -a -f ${ENCDIR}/0831_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP32.log; then
        $DEC -b ${ENCDIR}/0831_QP32.bin --DumpBasename=${DUMPDIR}/0831_QP32 $OPTDEC  > ${DECDIR}/0831_QP32.log
        echo "[INFO] 0831_QP32 decoded"
      else
        echo "[INFO] 0831_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP32 already decoded";
 fi
fi

if (( $1 == 306 )); then
 if [ ! -f ${ENCDIR}/0831_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP34.bin $OPTENC > ${ENCDIR}/0831_QP34.log
    echo "[INFO] 0831_QP34 encoded"
    rm -f ${DECDIR}/0831_QP34.log; # force decode
 else
    echo "[CACHED] 0831_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP34.log ]; then
    if [ -f ${ENCDIR}/0831_QP34.bin -a -f ${ENCDIR}/0831_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP34.log; then
        $DEC -b ${ENCDIR}/0831_QP34.bin --DumpBasename=${DUMPDIR}/0831_QP34 $OPTDEC  > ${DECDIR}/0831_QP34.log
        echo "[INFO] 0831_QP34 decoded"
      else
        echo "[INFO] 0831_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP34 already decoded";
 fi
fi

if (( $1 == 307 )); then
 if [ ! -f ${ENCDIR}/0831_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP37.bin $OPTENC > ${ENCDIR}/0831_QP37.log
    echo "[INFO] 0831_QP37 encoded"
    rm -f ${DECDIR}/0831_QP37.log; # force decode
 else
    echo "[CACHED] 0831_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP37.log ]; then
    if [ -f ${ENCDIR}/0831_QP37.bin -a -f ${ENCDIR}/0831_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP37.log; then
        $DEC -b ${ENCDIR}/0831_QP37.bin --DumpBasename=${DUMPDIR}/0831_QP37 $OPTDEC  > ${DECDIR}/0831_QP37.log
        echo "[INFO] 0831_QP37 decoded"
      else
        echo "[INFO] 0831_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP37 already decoded";
 fi
fi

if (( $1 == 308 )); then
 if [ ! -f ${ENCDIR}/0831_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP39.bin $OPTENC > ${ENCDIR}/0831_QP39.log
    echo "[INFO] 0831_QP39 encoded"
    rm -f ${DECDIR}/0831_QP39.log; # force decode
 else
    echo "[CACHED] 0831_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP39.log ]; then
    if [ -f ${ENCDIR}/0831_QP39.bin -a -f ${ENCDIR}/0831_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP39.log; then
        $DEC -b ${ENCDIR}/0831_QP39.bin --DumpBasename=${DUMPDIR}/0831_QP39 $OPTDEC  > ${DECDIR}/0831_QP39.log
        echo "[INFO] 0831_QP39 decoded"
      else
        echo "[INFO] 0831_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP39 already decoded";
 fi
fi

if (( $1 == 309 )); then
 if [ ! -f ${ENCDIR}/0831_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0831.cfg -i ${YUVDIR}/0831.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0831_QP42.bin $OPTENC > ${ENCDIR}/0831_QP42.log
    echo "[INFO] 0831_QP42 encoded"
    rm -f ${DECDIR}/0831_QP42.log; # force decode
 else
    echo "[CACHED] 0831_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0831_QP42.log ]; then
    if [ -f ${ENCDIR}/0831_QP42.bin -a -f ${ENCDIR}/0831_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0831_QP42.log; then
        $DEC -b ${ENCDIR}/0831_QP42.bin --DumpBasename=${DUMPDIR}/0831_QP42 $OPTDEC  > ${DECDIR}/0831_QP42.log
        echo "[INFO] 0831_QP42 decoded"
      else
        echo "[INFO] 0831_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0831_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0831_QP42 already decoded";
 fi
fi

if (( $1 == 310 )); then
 if [ ! -f ${ENCDIR}/0832_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP19.bin $OPTENC > ${ENCDIR}/0832_QP19.log
    echo "[INFO] 0832_QP19 encoded"
    rm -f ${DECDIR}/0832_QP19.log; # force decode
 else
    echo "[CACHED] 0832_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP19.log ]; then
    if [ -f ${ENCDIR}/0832_QP19.bin -a -f ${ENCDIR}/0832_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP19.log; then
        $DEC -b ${ENCDIR}/0832_QP19.bin --DumpBasename=${DUMPDIR}/0832_QP19 $OPTDEC  > ${DECDIR}/0832_QP19.log
        echo "[INFO] 0832_QP19 decoded"
      else
        echo "[INFO] 0832_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP19 already decoded";
 fi
fi

if (( $1 == 311 )); then
 if [ ! -f ${ENCDIR}/0832_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP22.bin $OPTENC > ${ENCDIR}/0832_QP22.log
    echo "[INFO] 0832_QP22 encoded"
    rm -f ${DECDIR}/0832_QP22.log; # force decode
 else
    echo "[CACHED] 0832_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP22.log ]; then
    if [ -f ${ENCDIR}/0832_QP22.bin -a -f ${ENCDIR}/0832_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP22.log; then
        $DEC -b ${ENCDIR}/0832_QP22.bin --DumpBasename=${DUMPDIR}/0832_QP22 $OPTDEC  > ${DECDIR}/0832_QP22.log
        echo "[INFO] 0832_QP22 decoded"
      else
        echo "[INFO] 0832_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP22 already decoded";
 fi
fi

if (( $1 == 312 )); then
 if [ ! -f ${ENCDIR}/0832_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP24.bin $OPTENC > ${ENCDIR}/0832_QP24.log
    echo "[INFO] 0832_QP24 encoded"
    rm -f ${DECDIR}/0832_QP24.log; # force decode
 else
    echo "[CACHED] 0832_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP24.log ]; then
    if [ -f ${ENCDIR}/0832_QP24.bin -a -f ${ENCDIR}/0832_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP24.log; then
        $DEC -b ${ENCDIR}/0832_QP24.bin --DumpBasename=${DUMPDIR}/0832_QP24 $OPTDEC  > ${DECDIR}/0832_QP24.log
        echo "[INFO] 0832_QP24 decoded"
      else
        echo "[INFO] 0832_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP24 already decoded";
 fi
fi

if (( $1 == 313 )); then
 if [ ! -f ${ENCDIR}/0832_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP27.bin $OPTENC > ${ENCDIR}/0832_QP27.log
    echo "[INFO] 0832_QP27 encoded"
    rm -f ${DECDIR}/0832_QP27.log; # force decode
 else
    echo "[CACHED] 0832_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP27.log ]; then
    if [ -f ${ENCDIR}/0832_QP27.bin -a -f ${ENCDIR}/0832_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP27.log; then
        $DEC -b ${ENCDIR}/0832_QP27.bin --DumpBasename=${DUMPDIR}/0832_QP27 $OPTDEC  > ${DECDIR}/0832_QP27.log
        echo "[INFO] 0832_QP27 decoded"
      else
        echo "[INFO] 0832_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP27 already decoded";
 fi
fi

if (( $1 == 314 )); then
 if [ ! -f ${ENCDIR}/0832_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP29.bin $OPTENC > ${ENCDIR}/0832_QP29.log
    echo "[INFO] 0832_QP29 encoded"
    rm -f ${DECDIR}/0832_QP29.log; # force decode
 else
    echo "[CACHED] 0832_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP29.log ]; then
    if [ -f ${ENCDIR}/0832_QP29.bin -a -f ${ENCDIR}/0832_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP29.log; then
        $DEC -b ${ENCDIR}/0832_QP29.bin --DumpBasename=${DUMPDIR}/0832_QP29 $OPTDEC  > ${DECDIR}/0832_QP29.log
        echo "[INFO] 0832_QP29 decoded"
      else
        echo "[INFO] 0832_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP29 already decoded";
 fi
fi

if (( $1 == 315 )); then
 if [ ! -f ${ENCDIR}/0832_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP32.bin $OPTENC > ${ENCDIR}/0832_QP32.log
    echo "[INFO] 0832_QP32 encoded"
    rm -f ${DECDIR}/0832_QP32.log; # force decode
 else
    echo "[CACHED] 0832_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP32.log ]; then
    if [ -f ${ENCDIR}/0832_QP32.bin -a -f ${ENCDIR}/0832_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP32.log; then
        $DEC -b ${ENCDIR}/0832_QP32.bin --DumpBasename=${DUMPDIR}/0832_QP32 $OPTDEC  > ${DECDIR}/0832_QP32.log
        echo "[INFO] 0832_QP32 decoded"
      else
        echo "[INFO] 0832_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP32 already decoded";
 fi
fi

if (( $1 == 316 )); then
 if [ ! -f ${ENCDIR}/0832_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP34.bin $OPTENC > ${ENCDIR}/0832_QP34.log
    echo "[INFO] 0832_QP34 encoded"
    rm -f ${DECDIR}/0832_QP34.log; # force decode
 else
    echo "[CACHED] 0832_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP34.log ]; then
    if [ -f ${ENCDIR}/0832_QP34.bin -a -f ${ENCDIR}/0832_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP34.log; then
        $DEC -b ${ENCDIR}/0832_QP34.bin --DumpBasename=${DUMPDIR}/0832_QP34 $OPTDEC  > ${DECDIR}/0832_QP34.log
        echo "[INFO] 0832_QP34 decoded"
      else
        echo "[INFO] 0832_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP34 already decoded";
 fi
fi

if (( $1 == 317 )); then
 if [ ! -f ${ENCDIR}/0832_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP37.bin $OPTENC > ${ENCDIR}/0832_QP37.log
    echo "[INFO] 0832_QP37 encoded"
    rm -f ${DECDIR}/0832_QP37.log; # force decode
 else
    echo "[CACHED] 0832_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP37.log ]; then
    if [ -f ${ENCDIR}/0832_QP37.bin -a -f ${ENCDIR}/0832_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP37.log; then
        $DEC -b ${ENCDIR}/0832_QP37.bin --DumpBasename=${DUMPDIR}/0832_QP37 $OPTDEC  > ${DECDIR}/0832_QP37.log
        echo "[INFO] 0832_QP37 decoded"
      else
        echo "[INFO] 0832_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP37 already decoded";
 fi
fi

if (( $1 == 318 )); then
 if [ ! -f ${ENCDIR}/0832_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP39.bin $OPTENC > ${ENCDIR}/0832_QP39.log
    echo "[INFO] 0832_QP39 encoded"
    rm -f ${DECDIR}/0832_QP39.log; # force decode
 else
    echo "[CACHED] 0832_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP39.log ]; then
    if [ -f ${ENCDIR}/0832_QP39.bin -a -f ${ENCDIR}/0832_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP39.log; then
        $DEC -b ${ENCDIR}/0832_QP39.bin --DumpBasename=${DUMPDIR}/0832_QP39 $OPTDEC  > ${DECDIR}/0832_QP39.log
        echo "[INFO] 0832_QP39 decoded"
      else
        echo "[INFO] 0832_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP39 already decoded";
 fi
fi

if (( $1 == 319 )); then
 if [ ! -f ${ENCDIR}/0832_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0832.cfg -i ${YUVDIR}/0832.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0832_QP42.bin $OPTENC > ${ENCDIR}/0832_QP42.log
    echo "[INFO] 0832_QP42 encoded"
    rm -f ${DECDIR}/0832_QP42.log; # force decode
 else
    echo "[CACHED] 0832_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0832_QP42.log ]; then
    if [ -f ${ENCDIR}/0832_QP42.bin -a -f ${ENCDIR}/0832_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0832_QP42.log; then
        $DEC -b ${ENCDIR}/0832_QP42.bin --DumpBasename=${DUMPDIR}/0832_QP42 $OPTDEC  > ${DECDIR}/0832_QP42.log
        echo "[INFO] 0832_QP42 decoded"
      else
        echo "[INFO] 0832_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0832_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0832_QP42 already decoded";
 fi
fi

if (( $1 == 320 )); then
 if [ ! -f ${ENCDIR}/0833_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP19.bin $OPTENC > ${ENCDIR}/0833_QP19.log
    echo "[INFO] 0833_QP19 encoded"
    rm -f ${DECDIR}/0833_QP19.log; # force decode
 else
    echo "[CACHED] 0833_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP19.log ]; then
    if [ -f ${ENCDIR}/0833_QP19.bin -a -f ${ENCDIR}/0833_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP19.log; then
        $DEC -b ${ENCDIR}/0833_QP19.bin --DumpBasename=${DUMPDIR}/0833_QP19 $OPTDEC  > ${DECDIR}/0833_QP19.log
        echo "[INFO] 0833_QP19 decoded"
      else
        echo "[INFO] 0833_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP19 already decoded";
 fi
fi

if (( $1 == 321 )); then
 if [ ! -f ${ENCDIR}/0833_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP22.bin $OPTENC > ${ENCDIR}/0833_QP22.log
    echo "[INFO] 0833_QP22 encoded"
    rm -f ${DECDIR}/0833_QP22.log; # force decode
 else
    echo "[CACHED] 0833_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP22.log ]; then
    if [ -f ${ENCDIR}/0833_QP22.bin -a -f ${ENCDIR}/0833_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP22.log; then
        $DEC -b ${ENCDIR}/0833_QP22.bin --DumpBasename=${DUMPDIR}/0833_QP22 $OPTDEC  > ${DECDIR}/0833_QP22.log
        echo "[INFO] 0833_QP22 decoded"
      else
        echo "[INFO] 0833_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP22 already decoded";
 fi
fi

if (( $1 == 322 )); then
 if [ ! -f ${ENCDIR}/0833_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP24.bin $OPTENC > ${ENCDIR}/0833_QP24.log
    echo "[INFO] 0833_QP24 encoded"
    rm -f ${DECDIR}/0833_QP24.log; # force decode
 else
    echo "[CACHED] 0833_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP24.log ]; then
    if [ -f ${ENCDIR}/0833_QP24.bin -a -f ${ENCDIR}/0833_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP24.log; then
        $DEC -b ${ENCDIR}/0833_QP24.bin --DumpBasename=${DUMPDIR}/0833_QP24 $OPTDEC  > ${DECDIR}/0833_QP24.log
        echo "[INFO] 0833_QP24 decoded"
      else
        echo "[INFO] 0833_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP24 already decoded";
 fi
fi

if (( $1 == 323 )); then
 if [ ! -f ${ENCDIR}/0833_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP27.bin $OPTENC > ${ENCDIR}/0833_QP27.log
    echo "[INFO] 0833_QP27 encoded"
    rm -f ${DECDIR}/0833_QP27.log; # force decode
 else
    echo "[CACHED] 0833_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP27.log ]; then
    if [ -f ${ENCDIR}/0833_QP27.bin -a -f ${ENCDIR}/0833_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP27.log; then
        $DEC -b ${ENCDIR}/0833_QP27.bin --DumpBasename=${DUMPDIR}/0833_QP27 $OPTDEC  > ${DECDIR}/0833_QP27.log
        echo "[INFO] 0833_QP27 decoded"
      else
        echo "[INFO] 0833_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP27 already decoded";
 fi
fi

if (( $1 == 324 )); then
 if [ ! -f ${ENCDIR}/0833_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP29.bin $OPTENC > ${ENCDIR}/0833_QP29.log
    echo "[INFO] 0833_QP29 encoded"
    rm -f ${DECDIR}/0833_QP29.log; # force decode
 else
    echo "[CACHED] 0833_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP29.log ]; then
    if [ -f ${ENCDIR}/0833_QP29.bin -a -f ${ENCDIR}/0833_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP29.log; then
        $DEC -b ${ENCDIR}/0833_QP29.bin --DumpBasename=${DUMPDIR}/0833_QP29 $OPTDEC  > ${DECDIR}/0833_QP29.log
        echo "[INFO] 0833_QP29 decoded"
      else
        echo "[INFO] 0833_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP29 already decoded";
 fi
fi

if (( $1 == 325 )); then
 if [ ! -f ${ENCDIR}/0833_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP32.bin $OPTENC > ${ENCDIR}/0833_QP32.log
    echo "[INFO] 0833_QP32 encoded"
    rm -f ${DECDIR}/0833_QP32.log; # force decode
 else
    echo "[CACHED] 0833_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP32.log ]; then
    if [ -f ${ENCDIR}/0833_QP32.bin -a -f ${ENCDIR}/0833_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP32.log; then
        $DEC -b ${ENCDIR}/0833_QP32.bin --DumpBasename=${DUMPDIR}/0833_QP32 $OPTDEC  > ${DECDIR}/0833_QP32.log
        echo "[INFO] 0833_QP32 decoded"
      else
        echo "[INFO] 0833_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP32 already decoded";
 fi
fi

if (( $1 == 326 )); then
 if [ ! -f ${ENCDIR}/0833_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP34.bin $OPTENC > ${ENCDIR}/0833_QP34.log
    echo "[INFO] 0833_QP34 encoded"
    rm -f ${DECDIR}/0833_QP34.log; # force decode
 else
    echo "[CACHED] 0833_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP34.log ]; then
    if [ -f ${ENCDIR}/0833_QP34.bin -a -f ${ENCDIR}/0833_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP34.log; then
        $DEC -b ${ENCDIR}/0833_QP34.bin --DumpBasename=${DUMPDIR}/0833_QP34 $OPTDEC  > ${DECDIR}/0833_QP34.log
        echo "[INFO] 0833_QP34 decoded"
      else
        echo "[INFO] 0833_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP34 already decoded";
 fi
fi

if (( $1 == 327 )); then
 if [ ! -f ${ENCDIR}/0833_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP37.bin $OPTENC > ${ENCDIR}/0833_QP37.log
    echo "[INFO] 0833_QP37 encoded"
    rm -f ${DECDIR}/0833_QP37.log; # force decode
 else
    echo "[CACHED] 0833_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP37.log ]; then
    if [ -f ${ENCDIR}/0833_QP37.bin -a -f ${ENCDIR}/0833_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP37.log; then
        $DEC -b ${ENCDIR}/0833_QP37.bin --DumpBasename=${DUMPDIR}/0833_QP37 $OPTDEC  > ${DECDIR}/0833_QP37.log
        echo "[INFO] 0833_QP37 decoded"
      else
        echo "[INFO] 0833_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP37 already decoded";
 fi
fi

if (( $1 == 328 )); then
 if [ ! -f ${ENCDIR}/0833_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP39.bin $OPTENC > ${ENCDIR}/0833_QP39.log
    echo "[INFO] 0833_QP39 encoded"
    rm -f ${DECDIR}/0833_QP39.log; # force decode
 else
    echo "[CACHED] 0833_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP39.log ]; then
    if [ -f ${ENCDIR}/0833_QP39.bin -a -f ${ENCDIR}/0833_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP39.log; then
        $DEC -b ${ENCDIR}/0833_QP39.bin --DumpBasename=${DUMPDIR}/0833_QP39 $OPTDEC  > ${DECDIR}/0833_QP39.log
        echo "[INFO] 0833_QP39 decoded"
      else
        echo "[INFO] 0833_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP39 already decoded";
 fi
fi

if (( $1 == 329 )); then
 if [ ! -f ${ENCDIR}/0833_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0833.cfg -i ${YUVDIR}/0833.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0833_QP42.bin $OPTENC > ${ENCDIR}/0833_QP42.log
    echo "[INFO] 0833_QP42 encoded"
    rm -f ${DECDIR}/0833_QP42.log; # force decode
 else
    echo "[CACHED] 0833_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0833_QP42.log ]; then
    if [ -f ${ENCDIR}/0833_QP42.bin -a -f ${ENCDIR}/0833_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0833_QP42.log; then
        $DEC -b ${ENCDIR}/0833_QP42.bin --DumpBasename=${DUMPDIR}/0833_QP42 $OPTDEC  > ${DECDIR}/0833_QP42.log
        echo "[INFO] 0833_QP42 decoded"
      else
        echo "[INFO] 0833_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0833_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0833_QP42 already decoded";
 fi
fi

if (( $1 == 330 )); then
 if [ ! -f ${ENCDIR}/0834_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP19.bin $OPTENC > ${ENCDIR}/0834_QP19.log
    echo "[INFO] 0834_QP19 encoded"
    rm -f ${DECDIR}/0834_QP19.log; # force decode
 else
    echo "[CACHED] 0834_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP19.log ]; then
    if [ -f ${ENCDIR}/0834_QP19.bin -a -f ${ENCDIR}/0834_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP19.log; then
        $DEC -b ${ENCDIR}/0834_QP19.bin --DumpBasename=${DUMPDIR}/0834_QP19 $OPTDEC  > ${DECDIR}/0834_QP19.log
        echo "[INFO] 0834_QP19 decoded"
      else
        echo "[INFO] 0834_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP19 already decoded";
 fi
fi

if (( $1 == 331 )); then
 if [ ! -f ${ENCDIR}/0834_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP22.bin $OPTENC > ${ENCDIR}/0834_QP22.log
    echo "[INFO] 0834_QP22 encoded"
    rm -f ${DECDIR}/0834_QP22.log; # force decode
 else
    echo "[CACHED] 0834_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP22.log ]; then
    if [ -f ${ENCDIR}/0834_QP22.bin -a -f ${ENCDIR}/0834_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP22.log; then
        $DEC -b ${ENCDIR}/0834_QP22.bin --DumpBasename=${DUMPDIR}/0834_QP22 $OPTDEC  > ${DECDIR}/0834_QP22.log
        echo "[INFO] 0834_QP22 decoded"
      else
        echo "[INFO] 0834_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP22 already decoded";
 fi
fi

if (( $1 == 332 )); then
 if [ ! -f ${ENCDIR}/0834_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP24.bin $OPTENC > ${ENCDIR}/0834_QP24.log
    echo "[INFO] 0834_QP24 encoded"
    rm -f ${DECDIR}/0834_QP24.log; # force decode
 else
    echo "[CACHED] 0834_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP24.log ]; then
    if [ -f ${ENCDIR}/0834_QP24.bin -a -f ${ENCDIR}/0834_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP24.log; then
        $DEC -b ${ENCDIR}/0834_QP24.bin --DumpBasename=${DUMPDIR}/0834_QP24 $OPTDEC  > ${DECDIR}/0834_QP24.log
        echo "[INFO] 0834_QP24 decoded"
      else
        echo "[INFO] 0834_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP24 already decoded";
 fi
fi

if (( $1 == 333 )); then
 if [ ! -f ${ENCDIR}/0834_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP27.bin $OPTENC > ${ENCDIR}/0834_QP27.log
    echo "[INFO] 0834_QP27 encoded"
    rm -f ${DECDIR}/0834_QP27.log; # force decode
 else
    echo "[CACHED] 0834_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP27.log ]; then
    if [ -f ${ENCDIR}/0834_QP27.bin -a -f ${ENCDIR}/0834_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP27.log; then
        $DEC -b ${ENCDIR}/0834_QP27.bin --DumpBasename=${DUMPDIR}/0834_QP27 $OPTDEC  > ${DECDIR}/0834_QP27.log
        echo "[INFO] 0834_QP27 decoded"
      else
        echo "[INFO] 0834_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP27 already decoded";
 fi
fi

if (( $1 == 334 )); then
 if [ ! -f ${ENCDIR}/0834_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP29.bin $OPTENC > ${ENCDIR}/0834_QP29.log
    echo "[INFO] 0834_QP29 encoded"
    rm -f ${DECDIR}/0834_QP29.log; # force decode
 else
    echo "[CACHED] 0834_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP29.log ]; then
    if [ -f ${ENCDIR}/0834_QP29.bin -a -f ${ENCDIR}/0834_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP29.log; then
        $DEC -b ${ENCDIR}/0834_QP29.bin --DumpBasename=${DUMPDIR}/0834_QP29 $OPTDEC  > ${DECDIR}/0834_QP29.log
        echo "[INFO] 0834_QP29 decoded"
      else
        echo "[INFO] 0834_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP29 already decoded";
 fi
fi

if (( $1 == 335 )); then
 if [ ! -f ${ENCDIR}/0834_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP32.bin $OPTENC > ${ENCDIR}/0834_QP32.log
    echo "[INFO] 0834_QP32 encoded"
    rm -f ${DECDIR}/0834_QP32.log; # force decode
 else
    echo "[CACHED] 0834_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP32.log ]; then
    if [ -f ${ENCDIR}/0834_QP32.bin -a -f ${ENCDIR}/0834_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP32.log; then
        $DEC -b ${ENCDIR}/0834_QP32.bin --DumpBasename=${DUMPDIR}/0834_QP32 $OPTDEC  > ${DECDIR}/0834_QP32.log
        echo "[INFO] 0834_QP32 decoded"
      else
        echo "[INFO] 0834_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP32 already decoded";
 fi
fi

if (( $1 == 336 )); then
 if [ ! -f ${ENCDIR}/0834_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP34.bin $OPTENC > ${ENCDIR}/0834_QP34.log
    echo "[INFO] 0834_QP34 encoded"
    rm -f ${DECDIR}/0834_QP34.log; # force decode
 else
    echo "[CACHED] 0834_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP34.log ]; then
    if [ -f ${ENCDIR}/0834_QP34.bin -a -f ${ENCDIR}/0834_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP34.log; then
        $DEC -b ${ENCDIR}/0834_QP34.bin --DumpBasename=${DUMPDIR}/0834_QP34 $OPTDEC  > ${DECDIR}/0834_QP34.log
        echo "[INFO] 0834_QP34 decoded"
      else
        echo "[INFO] 0834_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP34 already decoded";
 fi
fi

if (( $1 == 337 )); then
 if [ ! -f ${ENCDIR}/0834_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP37.bin $OPTENC > ${ENCDIR}/0834_QP37.log
    echo "[INFO] 0834_QP37 encoded"
    rm -f ${DECDIR}/0834_QP37.log; # force decode
 else
    echo "[CACHED] 0834_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP37.log ]; then
    if [ -f ${ENCDIR}/0834_QP37.bin -a -f ${ENCDIR}/0834_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP37.log; then
        $DEC -b ${ENCDIR}/0834_QP37.bin --DumpBasename=${DUMPDIR}/0834_QP37 $OPTDEC  > ${DECDIR}/0834_QP37.log
        echo "[INFO] 0834_QP37 decoded"
      else
        echo "[INFO] 0834_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP37 already decoded";
 fi
fi

if (( $1 == 338 )); then
 if [ ! -f ${ENCDIR}/0834_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP39.bin $OPTENC > ${ENCDIR}/0834_QP39.log
    echo "[INFO] 0834_QP39 encoded"
    rm -f ${DECDIR}/0834_QP39.log; # force decode
 else
    echo "[CACHED] 0834_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP39.log ]; then
    if [ -f ${ENCDIR}/0834_QP39.bin -a -f ${ENCDIR}/0834_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP39.log; then
        $DEC -b ${ENCDIR}/0834_QP39.bin --DumpBasename=${DUMPDIR}/0834_QP39 $OPTDEC  > ${DECDIR}/0834_QP39.log
        echo "[INFO] 0834_QP39 decoded"
      else
        echo "[INFO] 0834_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP39 already decoded";
 fi
fi

if (( $1 == 339 )); then
 if [ ! -f ${ENCDIR}/0834_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0834.cfg -i ${YUVDIR}/0834.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0834_QP42.bin $OPTENC > ${ENCDIR}/0834_QP42.log
    echo "[INFO] 0834_QP42 encoded"
    rm -f ${DECDIR}/0834_QP42.log; # force decode
 else
    echo "[CACHED] 0834_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0834_QP42.log ]; then
    if [ -f ${ENCDIR}/0834_QP42.bin -a -f ${ENCDIR}/0834_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0834_QP42.log; then
        $DEC -b ${ENCDIR}/0834_QP42.bin --DumpBasename=${DUMPDIR}/0834_QP42 $OPTDEC  > ${DECDIR}/0834_QP42.log
        echo "[INFO] 0834_QP42 decoded"
      else
        echo "[INFO] 0834_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0834_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0834_QP42 already decoded";
 fi
fi

if (( $1 == 340 )); then
 if [ ! -f ${ENCDIR}/0835_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP19.bin $OPTENC > ${ENCDIR}/0835_QP19.log
    echo "[INFO] 0835_QP19 encoded"
    rm -f ${DECDIR}/0835_QP19.log; # force decode
 else
    echo "[CACHED] 0835_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP19.log ]; then
    if [ -f ${ENCDIR}/0835_QP19.bin -a -f ${ENCDIR}/0835_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP19.log; then
        $DEC -b ${ENCDIR}/0835_QP19.bin --DumpBasename=${DUMPDIR}/0835_QP19 $OPTDEC  > ${DECDIR}/0835_QP19.log
        echo "[INFO] 0835_QP19 decoded"
      else
        echo "[INFO] 0835_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP19 already decoded";
 fi
fi

if (( $1 == 341 )); then
 if [ ! -f ${ENCDIR}/0835_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP22.bin $OPTENC > ${ENCDIR}/0835_QP22.log
    echo "[INFO] 0835_QP22 encoded"
    rm -f ${DECDIR}/0835_QP22.log; # force decode
 else
    echo "[CACHED] 0835_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP22.log ]; then
    if [ -f ${ENCDIR}/0835_QP22.bin -a -f ${ENCDIR}/0835_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP22.log; then
        $DEC -b ${ENCDIR}/0835_QP22.bin --DumpBasename=${DUMPDIR}/0835_QP22 $OPTDEC  > ${DECDIR}/0835_QP22.log
        echo "[INFO] 0835_QP22 decoded"
      else
        echo "[INFO] 0835_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP22 already decoded";
 fi
fi

if (( $1 == 342 )); then
 if [ ! -f ${ENCDIR}/0835_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP24.bin $OPTENC > ${ENCDIR}/0835_QP24.log
    echo "[INFO] 0835_QP24 encoded"
    rm -f ${DECDIR}/0835_QP24.log; # force decode
 else
    echo "[CACHED] 0835_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP24.log ]; then
    if [ -f ${ENCDIR}/0835_QP24.bin -a -f ${ENCDIR}/0835_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP24.log; then
        $DEC -b ${ENCDIR}/0835_QP24.bin --DumpBasename=${DUMPDIR}/0835_QP24 $OPTDEC  > ${DECDIR}/0835_QP24.log
        echo "[INFO] 0835_QP24 decoded"
      else
        echo "[INFO] 0835_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP24 already decoded";
 fi
fi

if (( $1 == 343 )); then
 if [ ! -f ${ENCDIR}/0835_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP27.bin $OPTENC > ${ENCDIR}/0835_QP27.log
    echo "[INFO] 0835_QP27 encoded"
    rm -f ${DECDIR}/0835_QP27.log; # force decode
 else
    echo "[CACHED] 0835_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP27.log ]; then
    if [ -f ${ENCDIR}/0835_QP27.bin -a -f ${ENCDIR}/0835_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP27.log; then
        $DEC -b ${ENCDIR}/0835_QP27.bin --DumpBasename=${DUMPDIR}/0835_QP27 $OPTDEC  > ${DECDIR}/0835_QP27.log
        echo "[INFO] 0835_QP27 decoded"
      else
        echo "[INFO] 0835_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP27 already decoded";
 fi
fi

if (( $1 == 344 )); then
 if [ ! -f ${ENCDIR}/0835_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP29.bin $OPTENC > ${ENCDIR}/0835_QP29.log
    echo "[INFO] 0835_QP29 encoded"
    rm -f ${DECDIR}/0835_QP29.log; # force decode
 else
    echo "[CACHED] 0835_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP29.log ]; then
    if [ -f ${ENCDIR}/0835_QP29.bin -a -f ${ENCDIR}/0835_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP29.log; then
        $DEC -b ${ENCDIR}/0835_QP29.bin --DumpBasename=${DUMPDIR}/0835_QP29 $OPTDEC  > ${DECDIR}/0835_QP29.log
        echo "[INFO] 0835_QP29 decoded"
      else
        echo "[INFO] 0835_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP29 already decoded";
 fi
fi

if (( $1 == 345 )); then
 if [ ! -f ${ENCDIR}/0835_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP32.bin $OPTENC > ${ENCDIR}/0835_QP32.log
    echo "[INFO] 0835_QP32 encoded"
    rm -f ${DECDIR}/0835_QP32.log; # force decode
 else
    echo "[CACHED] 0835_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP32.log ]; then
    if [ -f ${ENCDIR}/0835_QP32.bin -a -f ${ENCDIR}/0835_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP32.log; then
        $DEC -b ${ENCDIR}/0835_QP32.bin --DumpBasename=${DUMPDIR}/0835_QP32 $OPTDEC  > ${DECDIR}/0835_QP32.log
        echo "[INFO] 0835_QP32 decoded"
      else
        echo "[INFO] 0835_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP32 already decoded";
 fi
fi

if (( $1 == 346 )); then
 if [ ! -f ${ENCDIR}/0835_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP34.bin $OPTENC > ${ENCDIR}/0835_QP34.log
    echo "[INFO] 0835_QP34 encoded"
    rm -f ${DECDIR}/0835_QP34.log; # force decode
 else
    echo "[CACHED] 0835_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP34.log ]; then
    if [ -f ${ENCDIR}/0835_QP34.bin -a -f ${ENCDIR}/0835_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP34.log; then
        $DEC -b ${ENCDIR}/0835_QP34.bin --DumpBasename=${DUMPDIR}/0835_QP34 $OPTDEC  > ${DECDIR}/0835_QP34.log
        echo "[INFO] 0835_QP34 decoded"
      else
        echo "[INFO] 0835_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP34 already decoded";
 fi
fi

if (( $1 == 347 )); then
 if [ ! -f ${ENCDIR}/0835_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP37.bin $OPTENC > ${ENCDIR}/0835_QP37.log
    echo "[INFO] 0835_QP37 encoded"
    rm -f ${DECDIR}/0835_QP37.log; # force decode
 else
    echo "[CACHED] 0835_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP37.log ]; then
    if [ -f ${ENCDIR}/0835_QP37.bin -a -f ${ENCDIR}/0835_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP37.log; then
        $DEC -b ${ENCDIR}/0835_QP37.bin --DumpBasename=${DUMPDIR}/0835_QP37 $OPTDEC  > ${DECDIR}/0835_QP37.log
        echo "[INFO] 0835_QP37 decoded"
      else
        echo "[INFO] 0835_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP37 already decoded";
 fi
fi

if (( $1 == 348 )); then
 if [ ! -f ${ENCDIR}/0835_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP39.bin $OPTENC > ${ENCDIR}/0835_QP39.log
    echo "[INFO] 0835_QP39 encoded"
    rm -f ${DECDIR}/0835_QP39.log; # force decode
 else
    echo "[CACHED] 0835_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP39.log ]; then
    if [ -f ${ENCDIR}/0835_QP39.bin -a -f ${ENCDIR}/0835_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP39.log; then
        $DEC -b ${ENCDIR}/0835_QP39.bin --DumpBasename=${DUMPDIR}/0835_QP39 $OPTDEC  > ${DECDIR}/0835_QP39.log
        echo "[INFO] 0835_QP39 decoded"
      else
        echo "[INFO] 0835_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP39 already decoded";
 fi
fi

if (( $1 == 349 )); then
 if [ ! -f ${ENCDIR}/0835_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0835.cfg -i ${YUVDIR}/0835.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0835_QP42.bin $OPTENC > ${ENCDIR}/0835_QP42.log
    echo "[INFO] 0835_QP42 encoded"
    rm -f ${DECDIR}/0835_QP42.log; # force decode
 else
    echo "[CACHED] 0835_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0835_QP42.log ]; then
    if [ -f ${ENCDIR}/0835_QP42.bin -a -f ${ENCDIR}/0835_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0835_QP42.log; then
        $DEC -b ${ENCDIR}/0835_QP42.bin --DumpBasename=${DUMPDIR}/0835_QP42 $OPTDEC  > ${DECDIR}/0835_QP42.log
        echo "[INFO] 0835_QP42 decoded"
      else
        echo "[INFO] 0835_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0835_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0835_QP42 already decoded";
 fi
fi

if (( $1 == 350 )); then
 if [ ! -f ${ENCDIR}/0836_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP19.bin $OPTENC > ${ENCDIR}/0836_QP19.log
    echo "[INFO] 0836_QP19 encoded"
    rm -f ${DECDIR}/0836_QP19.log; # force decode
 else
    echo "[CACHED] 0836_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP19.log ]; then
    if [ -f ${ENCDIR}/0836_QP19.bin -a -f ${ENCDIR}/0836_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP19.log; then
        $DEC -b ${ENCDIR}/0836_QP19.bin --DumpBasename=${DUMPDIR}/0836_QP19 $OPTDEC  > ${DECDIR}/0836_QP19.log
        echo "[INFO] 0836_QP19 decoded"
      else
        echo "[INFO] 0836_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP19 already decoded";
 fi
fi

if (( $1 == 351 )); then
 if [ ! -f ${ENCDIR}/0836_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP22.bin $OPTENC > ${ENCDIR}/0836_QP22.log
    echo "[INFO] 0836_QP22 encoded"
    rm -f ${DECDIR}/0836_QP22.log; # force decode
 else
    echo "[CACHED] 0836_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP22.log ]; then
    if [ -f ${ENCDIR}/0836_QP22.bin -a -f ${ENCDIR}/0836_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP22.log; then
        $DEC -b ${ENCDIR}/0836_QP22.bin --DumpBasename=${DUMPDIR}/0836_QP22 $OPTDEC  > ${DECDIR}/0836_QP22.log
        echo "[INFO] 0836_QP22 decoded"
      else
        echo "[INFO] 0836_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP22 already decoded";
 fi
fi

if (( $1 == 352 )); then
 if [ ! -f ${ENCDIR}/0836_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP24.bin $OPTENC > ${ENCDIR}/0836_QP24.log
    echo "[INFO] 0836_QP24 encoded"
    rm -f ${DECDIR}/0836_QP24.log; # force decode
 else
    echo "[CACHED] 0836_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP24.log ]; then
    if [ -f ${ENCDIR}/0836_QP24.bin -a -f ${ENCDIR}/0836_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP24.log; then
        $DEC -b ${ENCDIR}/0836_QP24.bin --DumpBasename=${DUMPDIR}/0836_QP24 $OPTDEC  > ${DECDIR}/0836_QP24.log
        echo "[INFO] 0836_QP24 decoded"
      else
        echo "[INFO] 0836_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP24 already decoded";
 fi
fi

if (( $1 == 353 )); then
 if [ ! -f ${ENCDIR}/0836_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP27.bin $OPTENC > ${ENCDIR}/0836_QP27.log
    echo "[INFO] 0836_QP27 encoded"
    rm -f ${DECDIR}/0836_QP27.log; # force decode
 else
    echo "[CACHED] 0836_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP27.log ]; then
    if [ -f ${ENCDIR}/0836_QP27.bin -a -f ${ENCDIR}/0836_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP27.log; then
        $DEC -b ${ENCDIR}/0836_QP27.bin --DumpBasename=${DUMPDIR}/0836_QP27 $OPTDEC  > ${DECDIR}/0836_QP27.log
        echo "[INFO] 0836_QP27 decoded"
      else
        echo "[INFO] 0836_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP27 already decoded";
 fi
fi

if (( $1 == 354 )); then
 if [ ! -f ${ENCDIR}/0836_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP29.bin $OPTENC > ${ENCDIR}/0836_QP29.log
    echo "[INFO] 0836_QP29 encoded"
    rm -f ${DECDIR}/0836_QP29.log; # force decode
 else
    echo "[CACHED] 0836_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP29.log ]; then
    if [ -f ${ENCDIR}/0836_QP29.bin -a -f ${ENCDIR}/0836_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP29.log; then
        $DEC -b ${ENCDIR}/0836_QP29.bin --DumpBasename=${DUMPDIR}/0836_QP29 $OPTDEC  > ${DECDIR}/0836_QP29.log
        echo "[INFO] 0836_QP29 decoded"
      else
        echo "[INFO] 0836_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP29 already decoded";
 fi
fi

if (( $1 == 355 )); then
 if [ ! -f ${ENCDIR}/0836_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP32.bin $OPTENC > ${ENCDIR}/0836_QP32.log
    echo "[INFO] 0836_QP32 encoded"
    rm -f ${DECDIR}/0836_QP32.log; # force decode
 else
    echo "[CACHED] 0836_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP32.log ]; then
    if [ -f ${ENCDIR}/0836_QP32.bin -a -f ${ENCDIR}/0836_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP32.log; then
        $DEC -b ${ENCDIR}/0836_QP32.bin --DumpBasename=${DUMPDIR}/0836_QP32 $OPTDEC  > ${DECDIR}/0836_QP32.log
        echo "[INFO] 0836_QP32 decoded"
      else
        echo "[INFO] 0836_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP32 already decoded";
 fi
fi

if (( $1 == 356 )); then
 if [ ! -f ${ENCDIR}/0836_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP34.bin $OPTENC > ${ENCDIR}/0836_QP34.log
    echo "[INFO] 0836_QP34 encoded"
    rm -f ${DECDIR}/0836_QP34.log; # force decode
 else
    echo "[CACHED] 0836_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP34.log ]; then
    if [ -f ${ENCDIR}/0836_QP34.bin -a -f ${ENCDIR}/0836_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP34.log; then
        $DEC -b ${ENCDIR}/0836_QP34.bin --DumpBasename=${DUMPDIR}/0836_QP34 $OPTDEC  > ${DECDIR}/0836_QP34.log
        echo "[INFO] 0836_QP34 decoded"
      else
        echo "[INFO] 0836_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP34 already decoded";
 fi
fi

if (( $1 == 357 )); then
 if [ ! -f ${ENCDIR}/0836_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP37.bin $OPTENC > ${ENCDIR}/0836_QP37.log
    echo "[INFO] 0836_QP37 encoded"
    rm -f ${DECDIR}/0836_QP37.log; # force decode
 else
    echo "[CACHED] 0836_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP37.log ]; then
    if [ -f ${ENCDIR}/0836_QP37.bin -a -f ${ENCDIR}/0836_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP37.log; then
        $DEC -b ${ENCDIR}/0836_QP37.bin --DumpBasename=${DUMPDIR}/0836_QP37 $OPTDEC  > ${DECDIR}/0836_QP37.log
        echo "[INFO] 0836_QP37 decoded"
      else
        echo "[INFO] 0836_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP37 already decoded";
 fi
fi

if (( $1 == 358 )); then
 if [ ! -f ${ENCDIR}/0836_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP39.bin $OPTENC > ${ENCDIR}/0836_QP39.log
    echo "[INFO] 0836_QP39 encoded"
    rm -f ${DECDIR}/0836_QP39.log; # force decode
 else
    echo "[CACHED] 0836_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP39.log ]; then
    if [ -f ${ENCDIR}/0836_QP39.bin -a -f ${ENCDIR}/0836_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP39.log; then
        $DEC -b ${ENCDIR}/0836_QP39.bin --DumpBasename=${DUMPDIR}/0836_QP39 $OPTDEC  > ${DECDIR}/0836_QP39.log
        echo "[INFO] 0836_QP39 decoded"
      else
        echo "[INFO] 0836_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP39 already decoded";
 fi
fi

if (( $1 == 359 )); then
 if [ ! -f ${ENCDIR}/0836_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0836.cfg -i ${YUVDIR}/0836.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0836_QP42.bin $OPTENC > ${ENCDIR}/0836_QP42.log
    echo "[INFO] 0836_QP42 encoded"
    rm -f ${DECDIR}/0836_QP42.log; # force decode
 else
    echo "[CACHED] 0836_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0836_QP42.log ]; then
    if [ -f ${ENCDIR}/0836_QP42.bin -a -f ${ENCDIR}/0836_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0836_QP42.log; then
        $DEC -b ${ENCDIR}/0836_QP42.bin --DumpBasename=${DUMPDIR}/0836_QP42 $OPTDEC  > ${DECDIR}/0836_QP42.log
        echo "[INFO] 0836_QP42 decoded"
      else
        echo "[INFO] 0836_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0836_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0836_QP42 already decoded";
 fi
fi

if (( $1 == 360 )); then
 if [ ! -f ${ENCDIR}/0837_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP19.bin $OPTENC > ${ENCDIR}/0837_QP19.log
    echo "[INFO] 0837_QP19 encoded"
    rm -f ${DECDIR}/0837_QP19.log; # force decode
 else
    echo "[CACHED] 0837_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP19.log ]; then
    if [ -f ${ENCDIR}/0837_QP19.bin -a -f ${ENCDIR}/0837_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP19.log; then
        $DEC -b ${ENCDIR}/0837_QP19.bin --DumpBasename=${DUMPDIR}/0837_QP19 $OPTDEC  > ${DECDIR}/0837_QP19.log
        echo "[INFO] 0837_QP19 decoded"
      else
        echo "[INFO] 0837_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP19 already decoded";
 fi
fi

if (( $1 == 361 )); then
 if [ ! -f ${ENCDIR}/0837_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP22.bin $OPTENC > ${ENCDIR}/0837_QP22.log
    echo "[INFO] 0837_QP22 encoded"
    rm -f ${DECDIR}/0837_QP22.log; # force decode
 else
    echo "[CACHED] 0837_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP22.log ]; then
    if [ -f ${ENCDIR}/0837_QP22.bin -a -f ${ENCDIR}/0837_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP22.log; then
        $DEC -b ${ENCDIR}/0837_QP22.bin --DumpBasename=${DUMPDIR}/0837_QP22 $OPTDEC  > ${DECDIR}/0837_QP22.log
        echo "[INFO] 0837_QP22 decoded"
      else
        echo "[INFO] 0837_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP22 already decoded";
 fi
fi

if (( $1 == 362 )); then
 if [ ! -f ${ENCDIR}/0837_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP24.bin $OPTENC > ${ENCDIR}/0837_QP24.log
    echo "[INFO] 0837_QP24 encoded"
    rm -f ${DECDIR}/0837_QP24.log; # force decode
 else
    echo "[CACHED] 0837_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP24.log ]; then
    if [ -f ${ENCDIR}/0837_QP24.bin -a -f ${ENCDIR}/0837_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP24.log; then
        $DEC -b ${ENCDIR}/0837_QP24.bin --DumpBasename=${DUMPDIR}/0837_QP24 $OPTDEC  > ${DECDIR}/0837_QP24.log
        echo "[INFO] 0837_QP24 decoded"
      else
        echo "[INFO] 0837_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP24 already decoded";
 fi
fi

if (( $1 == 363 )); then
 if [ ! -f ${ENCDIR}/0837_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP27.bin $OPTENC > ${ENCDIR}/0837_QP27.log
    echo "[INFO] 0837_QP27 encoded"
    rm -f ${DECDIR}/0837_QP27.log; # force decode
 else
    echo "[CACHED] 0837_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP27.log ]; then
    if [ -f ${ENCDIR}/0837_QP27.bin -a -f ${ENCDIR}/0837_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP27.log; then
        $DEC -b ${ENCDIR}/0837_QP27.bin --DumpBasename=${DUMPDIR}/0837_QP27 $OPTDEC  > ${DECDIR}/0837_QP27.log
        echo "[INFO] 0837_QP27 decoded"
      else
        echo "[INFO] 0837_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP27 already decoded";
 fi
fi

if (( $1 == 364 )); then
 if [ ! -f ${ENCDIR}/0837_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP29.bin $OPTENC > ${ENCDIR}/0837_QP29.log
    echo "[INFO] 0837_QP29 encoded"
    rm -f ${DECDIR}/0837_QP29.log; # force decode
 else
    echo "[CACHED] 0837_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP29.log ]; then
    if [ -f ${ENCDIR}/0837_QP29.bin -a -f ${ENCDIR}/0837_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP29.log; then
        $DEC -b ${ENCDIR}/0837_QP29.bin --DumpBasename=${DUMPDIR}/0837_QP29 $OPTDEC  > ${DECDIR}/0837_QP29.log
        echo "[INFO] 0837_QP29 decoded"
      else
        echo "[INFO] 0837_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP29 already decoded";
 fi
fi

if (( $1 == 365 )); then
 if [ ! -f ${ENCDIR}/0837_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP32.bin $OPTENC > ${ENCDIR}/0837_QP32.log
    echo "[INFO] 0837_QP32 encoded"
    rm -f ${DECDIR}/0837_QP32.log; # force decode
 else
    echo "[CACHED] 0837_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP32.log ]; then
    if [ -f ${ENCDIR}/0837_QP32.bin -a -f ${ENCDIR}/0837_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP32.log; then
        $DEC -b ${ENCDIR}/0837_QP32.bin --DumpBasename=${DUMPDIR}/0837_QP32 $OPTDEC  > ${DECDIR}/0837_QP32.log
        echo "[INFO] 0837_QP32 decoded"
      else
        echo "[INFO] 0837_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP32 already decoded";
 fi
fi

if (( $1 == 366 )); then
 if [ ! -f ${ENCDIR}/0837_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP34.bin $OPTENC > ${ENCDIR}/0837_QP34.log
    echo "[INFO] 0837_QP34 encoded"
    rm -f ${DECDIR}/0837_QP34.log; # force decode
 else
    echo "[CACHED] 0837_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP34.log ]; then
    if [ -f ${ENCDIR}/0837_QP34.bin -a -f ${ENCDIR}/0837_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP34.log; then
        $DEC -b ${ENCDIR}/0837_QP34.bin --DumpBasename=${DUMPDIR}/0837_QP34 $OPTDEC  > ${DECDIR}/0837_QP34.log
        echo "[INFO] 0837_QP34 decoded"
      else
        echo "[INFO] 0837_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP34 already decoded";
 fi
fi

if (( $1 == 367 )); then
 if [ ! -f ${ENCDIR}/0837_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP37.bin $OPTENC > ${ENCDIR}/0837_QP37.log
    echo "[INFO] 0837_QP37 encoded"
    rm -f ${DECDIR}/0837_QP37.log; # force decode
 else
    echo "[CACHED] 0837_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP37.log ]; then
    if [ -f ${ENCDIR}/0837_QP37.bin -a -f ${ENCDIR}/0837_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP37.log; then
        $DEC -b ${ENCDIR}/0837_QP37.bin --DumpBasename=${DUMPDIR}/0837_QP37 $OPTDEC  > ${DECDIR}/0837_QP37.log
        echo "[INFO] 0837_QP37 decoded"
      else
        echo "[INFO] 0837_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP37 already decoded";
 fi
fi

if (( $1 == 368 )); then
 if [ ! -f ${ENCDIR}/0837_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP39.bin $OPTENC > ${ENCDIR}/0837_QP39.log
    echo "[INFO] 0837_QP39 encoded"
    rm -f ${DECDIR}/0837_QP39.log; # force decode
 else
    echo "[CACHED] 0837_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP39.log ]; then
    if [ -f ${ENCDIR}/0837_QP39.bin -a -f ${ENCDIR}/0837_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP39.log; then
        $DEC -b ${ENCDIR}/0837_QP39.bin --DumpBasename=${DUMPDIR}/0837_QP39 $OPTDEC  > ${DECDIR}/0837_QP39.log
        echo "[INFO] 0837_QP39 decoded"
      else
        echo "[INFO] 0837_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP39 already decoded";
 fi
fi

if (( $1 == 369 )); then
 if [ ! -f ${ENCDIR}/0837_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0837.cfg -i ${YUVDIR}/0837.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0837_QP42.bin $OPTENC > ${ENCDIR}/0837_QP42.log
    echo "[INFO] 0837_QP42 encoded"
    rm -f ${DECDIR}/0837_QP42.log; # force decode
 else
    echo "[CACHED] 0837_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0837_QP42.log ]; then
    if [ -f ${ENCDIR}/0837_QP42.bin -a -f ${ENCDIR}/0837_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0837_QP42.log; then
        $DEC -b ${ENCDIR}/0837_QP42.bin --DumpBasename=${DUMPDIR}/0837_QP42 $OPTDEC  > ${DECDIR}/0837_QP42.log
        echo "[INFO] 0837_QP42 decoded"
      else
        echo "[INFO] 0837_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0837_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0837_QP42 already decoded";
 fi
fi

if (( $1 == 370 )); then
 if [ ! -f ${ENCDIR}/0838_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP19.bin $OPTENC > ${ENCDIR}/0838_QP19.log
    echo "[INFO] 0838_QP19 encoded"
    rm -f ${DECDIR}/0838_QP19.log; # force decode
 else
    echo "[CACHED] 0838_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP19.log ]; then
    if [ -f ${ENCDIR}/0838_QP19.bin -a -f ${ENCDIR}/0838_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP19.log; then
        $DEC -b ${ENCDIR}/0838_QP19.bin --DumpBasename=${DUMPDIR}/0838_QP19 $OPTDEC  > ${DECDIR}/0838_QP19.log
        echo "[INFO] 0838_QP19 decoded"
      else
        echo "[INFO] 0838_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP19 already decoded";
 fi
fi

if (( $1 == 371 )); then
 if [ ! -f ${ENCDIR}/0838_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP22.bin $OPTENC > ${ENCDIR}/0838_QP22.log
    echo "[INFO] 0838_QP22 encoded"
    rm -f ${DECDIR}/0838_QP22.log; # force decode
 else
    echo "[CACHED] 0838_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP22.log ]; then
    if [ -f ${ENCDIR}/0838_QP22.bin -a -f ${ENCDIR}/0838_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP22.log; then
        $DEC -b ${ENCDIR}/0838_QP22.bin --DumpBasename=${DUMPDIR}/0838_QP22 $OPTDEC  > ${DECDIR}/0838_QP22.log
        echo "[INFO] 0838_QP22 decoded"
      else
        echo "[INFO] 0838_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP22 already decoded";
 fi
fi

if (( $1 == 372 )); then
 if [ ! -f ${ENCDIR}/0838_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP24.bin $OPTENC > ${ENCDIR}/0838_QP24.log
    echo "[INFO] 0838_QP24 encoded"
    rm -f ${DECDIR}/0838_QP24.log; # force decode
 else
    echo "[CACHED] 0838_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP24.log ]; then
    if [ -f ${ENCDIR}/0838_QP24.bin -a -f ${ENCDIR}/0838_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP24.log; then
        $DEC -b ${ENCDIR}/0838_QP24.bin --DumpBasename=${DUMPDIR}/0838_QP24 $OPTDEC  > ${DECDIR}/0838_QP24.log
        echo "[INFO] 0838_QP24 decoded"
      else
        echo "[INFO] 0838_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP24 already decoded";
 fi
fi

if (( $1 == 373 )); then
 if [ ! -f ${ENCDIR}/0838_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP27.bin $OPTENC > ${ENCDIR}/0838_QP27.log
    echo "[INFO] 0838_QP27 encoded"
    rm -f ${DECDIR}/0838_QP27.log; # force decode
 else
    echo "[CACHED] 0838_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP27.log ]; then
    if [ -f ${ENCDIR}/0838_QP27.bin -a -f ${ENCDIR}/0838_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP27.log; then
        $DEC -b ${ENCDIR}/0838_QP27.bin --DumpBasename=${DUMPDIR}/0838_QP27 $OPTDEC  > ${DECDIR}/0838_QP27.log
        echo "[INFO] 0838_QP27 decoded"
      else
        echo "[INFO] 0838_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP27 already decoded";
 fi
fi

if (( $1 == 374 )); then
 if [ ! -f ${ENCDIR}/0838_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP29.bin $OPTENC > ${ENCDIR}/0838_QP29.log
    echo "[INFO] 0838_QP29 encoded"
    rm -f ${DECDIR}/0838_QP29.log; # force decode
 else
    echo "[CACHED] 0838_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP29.log ]; then
    if [ -f ${ENCDIR}/0838_QP29.bin -a -f ${ENCDIR}/0838_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP29.log; then
        $DEC -b ${ENCDIR}/0838_QP29.bin --DumpBasename=${DUMPDIR}/0838_QP29 $OPTDEC  > ${DECDIR}/0838_QP29.log
        echo "[INFO] 0838_QP29 decoded"
      else
        echo "[INFO] 0838_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP29 already decoded";
 fi
fi

if (( $1 == 375 )); then
 if [ ! -f ${ENCDIR}/0838_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP32.bin $OPTENC > ${ENCDIR}/0838_QP32.log
    echo "[INFO] 0838_QP32 encoded"
    rm -f ${DECDIR}/0838_QP32.log; # force decode
 else
    echo "[CACHED] 0838_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP32.log ]; then
    if [ -f ${ENCDIR}/0838_QP32.bin -a -f ${ENCDIR}/0838_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP32.log; then
        $DEC -b ${ENCDIR}/0838_QP32.bin --DumpBasename=${DUMPDIR}/0838_QP32 $OPTDEC  > ${DECDIR}/0838_QP32.log
        echo "[INFO] 0838_QP32 decoded"
      else
        echo "[INFO] 0838_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP32 already decoded";
 fi
fi

if (( $1 == 376 )); then
 if [ ! -f ${ENCDIR}/0838_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP34.bin $OPTENC > ${ENCDIR}/0838_QP34.log
    echo "[INFO] 0838_QP34 encoded"
    rm -f ${DECDIR}/0838_QP34.log; # force decode
 else
    echo "[CACHED] 0838_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP34.log ]; then
    if [ -f ${ENCDIR}/0838_QP34.bin -a -f ${ENCDIR}/0838_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP34.log; then
        $DEC -b ${ENCDIR}/0838_QP34.bin --DumpBasename=${DUMPDIR}/0838_QP34 $OPTDEC  > ${DECDIR}/0838_QP34.log
        echo "[INFO] 0838_QP34 decoded"
      else
        echo "[INFO] 0838_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP34 already decoded";
 fi
fi

if (( $1 == 377 )); then
 if [ ! -f ${ENCDIR}/0838_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP37.bin $OPTENC > ${ENCDIR}/0838_QP37.log
    echo "[INFO] 0838_QP37 encoded"
    rm -f ${DECDIR}/0838_QP37.log; # force decode
 else
    echo "[CACHED] 0838_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP37.log ]; then
    if [ -f ${ENCDIR}/0838_QP37.bin -a -f ${ENCDIR}/0838_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP37.log; then
        $DEC -b ${ENCDIR}/0838_QP37.bin --DumpBasename=${DUMPDIR}/0838_QP37 $OPTDEC  > ${DECDIR}/0838_QP37.log
        echo "[INFO] 0838_QP37 decoded"
      else
        echo "[INFO] 0838_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP37 already decoded";
 fi
fi

if (( $1 == 378 )); then
 if [ ! -f ${ENCDIR}/0838_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP39.bin $OPTENC > ${ENCDIR}/0838_QP39.log
    echo "[INFO] 0838_QP39 encoded"
    rm -f ${DECDIR}/0838_QP39.log; # force decode
 else
    echo "[CACHED] 0838_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP39.log ]; then
    if [ -f ${ENCDIR}/0838_QP39.bin -a -f ${ENCDIR}/0838_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP39.log; then
        $DEC -b ${ENCDIR}/0838_QP39.bin --DumpBasename=${DUMPDIR}/0838_QP39 $OPTDEC  > ${DECDIR}/0838_QP39.log
        echo "[INFO] 0838_QP39 decoded"
      else
        echo "[INFO] 0838_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP39 already decoded";
 fi
fi

if (( $1 == 379 )); then
 if [ ! -f ${ENCDIR}/0838_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0838.cfg -i ${YUVDIR}/0838.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0838_QP42.bin $OPTENC > ${ENCDIR}/0838_QP42.log
    echo "[INFO] 0838_QP42 encoded"
    rm -f ${DECDIR}/0838_QP42.log; # force decode
 else
    echo "[CACHED] 0838_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0838_QP42.log ]; then
    if [ -f ${ENCDIR}/0838_QP42.bin -a -f ${ENCDIR}/0838_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0838_QP42.log; then
        $DEC -b ${ENCDIR}/0838_QP42.bin --DumpBasename=${DUMPDIR}/0838_QP42 $OPTDEC  > ${DECDIR}/0838_QP42.log
        echo "[INFO] 0838_QP42 decoded"
      else
        echo "[INFO] 0838_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0838_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0838_QP42 already decoded";
 fi
fi

if (( $1 == 380 )); then
 if [ ! -f ${ENCDIR}/0839_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP19.bin $OPTENC > ${ENCDIR}/0839_QP19.log
    echo "[INFO] 0839_QP19 encoded"
    rm -f ${DECDIR}/0839_QP19.log; # force decode
 else
    echo "[CACHED] 0839_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP19.log ]; then
    if [ -f ${ENCDIR}/0839_QP19.bin -a -f ${ENCDIR}/0839_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP19.log; then
        $DEC -b ${ENCDIR}/0839_QP19.bin --DumpBasename=${DUMPDIR}/0839_QP19 $OPTDEC  > ${DECDIR}/0839_QP19.log
        echo "[INFO] 0839_QP19 decoded"
      else
        echo "[INFO] 0839_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP19 already decoded";
 fi
fi

if (( $1 == 381 )); then
 if [ ! -f ${ENCDIR}/0839_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP22.bin $OPTENC > ${ENCDIR}/0839_QP22.log
    echo "[INFO] 0839_QP22 encoded"
    rm -f ${DECDIR}/0839_QP22.log; # force decode
 else
    echo "[CACHED] 0839_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP22.log ]; then
    if [ -f ${ENCDIR}/0839_QP22.bin -a -f ${ENCDIR}/0839_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP22.log; then
        $DEC -b ${ENCDIR}/0839_QP22.bin --DumpBasename=${DUMPDIR}/0839_QP22 $OPTDEC  > ${DECDIR}/0839_QP22.log
        echo "[INFO] 0839_QP22 decoded"
      else
        echo "[INFO] 0839_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP22 already decoded";
 fi
fi

if (( $1 == 382 )); then
 if [ ! -f ${ENCDIR}/0839_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP24.bin $OPTENC > ${ENCDIR}/0839_QP24.log
    echo "[INFO] 0839_QP24 encoded"
    rm -f ${DECDIR}/0839_QP24.log; # force decode
 else
    echo "[CACHED] 0839_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP24.log ]; then
    if [ -f ${ENCDIR}/0839_QP24.bin -a -f ${ENCDIR}/0839_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP24.log; then
        $DEC -b ${ENCDIR}/0839_QP24.bin --DumpBasename=${DUMPDIR}/0839_QP24 $OPTDEC  > ${DECDIR}/0839_QP24.log
        echo "[INFO] 0839_QP24 decoded"
      else
        echo "[INFO] 0839_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP24 already decoded";
 fi
fi

if (( $1 == 383 )); then
 if [ ! -f ${ENCDIR}/0839_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP27.bin $OPTENC > ${ENCDIR}/0839_QP27.log
    echo "[INFO] 0839_QP27 encoded"
    rm -f ${DECDIR}/0839_QP27.log; # force decode
 else
    echo "[CACHED] 0839_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP27.log ]; then
    if [ -f ${ENCDIR}/0839_QP27.bin -a -f ${ENCDIR}/0839_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP27.log; then
        $DEC -b ${ENCDIR}/0839_QP27.bin --DumpBasename=${DUMPDIR}/0839_QP27 $OPTDEC  > ${DECDIR}/0839_QP27.log
        echo "[INFO] 0839_QP27 decoded"
      else
        echo "[INFO] 0839_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP27 already decoded";
 fi
fi

if (( $1 == 384 )); then
 if [ ! -f ${ENCDIR}/0839_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP29.bin $OPTENC > ${ENCDIR}/0839_QP29.log
    echo "[INFO] 0839_QP29 encoded"
    rm -f ${DECDIR}/0839_QP29.log; # force decode
 else
    echo "[CACHED] 0839_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP29.log ]; then
    if [ -f ${ENCDIR}/0839_QP29.bin -a -f ${ENCDIR}/0839_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP29.log; then
        $DEC -b ${ENCDIR}/0839_QP29.bin --DumpBasename=${DUMPDIR}/0839_QP29 $OPTDEC  > ${DECDIR}/0839_QP29.log
        echo "[INFO] 0839_QP29 decoded"
      else
        echo "[INFO] 0839_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP29 already decoded";
 fi
fi

if (( $1 == 385 )); then
 if [ ! -f ${ENCDIR}/0839_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP32.bin $OPTENC > ${ENCDIR}/0839_QP32.log
    echo "[INFO] 0839_QP32 encoded"
    rm -f ${DECDIR}/0839_QP32.log; # force decode
 else
    echo "[CACHED] 0839_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP32.log ]; then
    if [ -f ${ENCDIR}/0839_QP32.bin -a -f ${ENCDIR}/0839_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP32.log; then
        $DEC -b ${ENCDIR}/0839_QP32.bin --DumpBasename=${DUMPDIR}/0839_QP32 $OPTDEC  > ${DECDIR}/0839_QP32.log
        echo "[INFO] 0839_QP32 decoded"
      else
        echo "[INFO] 0839_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP32 already decoded";
 fi
fi

if (( $1 == 386 )); then
 if [ ! -f ${ENCDIR}/0839_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP34.bin $OPTENC > ${ENCDIR}/0839_QP34.log
    echo "[INFO] 0839_QP34 encoded"
    rm -f ${DECDIR}/0839_QP34.log; # force decode
 else
    echo "[CACHED] 0839_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP34.log ]; then
    if [ -f ${ENCDIR}/0839_QP34.bin -a -f ${ENCDIR}/0839_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP34.log; then
        $DEC -b ${ENCDIR}/0839_QP34.bin --DumpBasename=${DUMPDIR}/0839_QP34 $OPTDEC  > ${DECDIR}/0839_QP34.log
        echo "[INFO] 0839_QP34 decoded"
      else
        echo "[INFO] 0839_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP34 already decoded";
 fi
fi

if (( $1 == 387 )); then
 if [ ! -f ${ENCDIR}/0839_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP37.bin $OPTENC > ${ENCDIR}/0839_QP37.log
    echo "[INFO] 0839_QP37 encoded"
    rm -f ${DECDIR}/0839_QP37.log; # force decode
 else
    echo "[CACHED] 0839_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP37.log ]; then
    if [ -f ${ENCDIR}/0839_QP37.bin -a -f ${ENCDIR}/0839_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP37.log; then
        $DEC -b ${ENCDIR}/0839_QP37.bin --DumpBasename=${DUMPDIR}/0839_QP37 $OPTDEC  > ${DECDIR}/0839_QP37.log
        echo "[INFO] 0839_QP37 decoded"
      else
        echo "[INFO] 0839_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP37 already decoded";
 fi
fi

if (( $1 == 388 )); then
 if [ ! -f ${ENCDIR}/0839_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP39.bin $OPTENC > ${ENCDIR}/0839_QP39.log
    echo "[INFO] 0839_QP39 encoded"
    rm -f ${DECDIR}/0839_QP39.log; # force decode
 else
    echo "[CACHED] 0839_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP39.log ]; then
    if [ -f ${ENCDIR}/0839_QP39.bin -a -f ${ENCDIR}/0839_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP39.log; then
        $DEC -b ${ENCDIR}/0839_QP39.bin --DumpBasename=${DUMPDIR}/0839_QP39 $OPTDEC  > ${DECDIR}/0839_QP39.log
        echo "[INFO] 0839_QP39 decoded"
      else
        echo "[INFO] 0839_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP39 already decoded";
 fi
fi

if (( $1 == 389 )); then
 if [ ! -f ${ENCDIR}/0839_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0839.cfg -i ${YUVDIR}/0839.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0839_QP42.bin $OPTENC > ${ENCDIR}/0839_QP42.log
    echo "[INFO] 0839_QP42 encoded"
    rm -f ${DECDIR}/0839_QP42.log; # force decode
 else
    echo "[CACHED] 0839_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0839_QP42.log ]; then
    if [ -f ${ENCDIR}/0839_QP42.bin -a -f ${ENCDIR}/0839_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0839_QP42.log; then
        $DEC -b ${ENCDIR}/0839_QP42.bin --DumpBasename=${DUMPDIR}/0839_QP42 $OPTDEC  > ${DECDIR}/0839_QP42.log
        echo "[INFO] 0839_QP42 decoded"
      else
        echo "[INFO] 0839_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0839_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0839_QP42 already decoded";
 fi
fi

if (( $1 == 390 )); then
 if [ ! -f ${ENCDIR}/0840_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP19.bin $OPTENC > ${ENCDIR}/0840_QP19.log
    echo "[INFO] 0840_QP19 encoded"
    rm -f ${DECDIR}/0840_QP19.log; # force decode
 else
    echo "[CACHED] 0840_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP19.log ]; then
    if [ -f ${ENCDIR}/0840_QP19.bin -a -f ${ENCDIR}/0840_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP19.log; then
        $DEC -b ${ENCDIR}/0840_QP19.bin --DumpBasename=${DUMPDIR}/0840_QP19 $OPTDEC  > ${DECDIR}/0840_QP19.log
        echo "[INFO] 0840_QP19 decoded"
      else
        echo "[INFO] 0840_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP19 already decoded";
 fi
fi

if (( $1 == 391 )); then
 if [ ! -f ${ENCDIR}/0840_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP22.bin $OPTENC > ${ENCDIR}/0840_QP22.log
    echo "[INFO] 0840_QP22 encoded"
    rm -f ${DECDIR}/0840_QP22.log; # force decode
 else
    echo "[CACHED] 0840_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP22.log ]; then
    if [ -f ${ENCDIR}/0840_QP22.bin -a -f ${ENCDIR}/0840_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP22.log; then
        $DEC -b ${ENCDIR}/0840_QP22.bin --DumpBasename=${DUMPDIR}/0840_QP22 $OPTDEC  > ${DECDIR}/0840_QP22.log
        echo "[INFO] 0840_QP22 decoded"
      else
        echo "[INFO] 0840_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP22 already decoded";
 fi
fi

if (( $1 == 392 )); then
 if [ ! -f ${ENCDIR}/0840_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP24.bin $OPTENC > ${ENCDIR}/0840_QP24.log
    echo "[INFO] 0840_QP24 encoded"
    rm -f ${DECDIR}/0840_QP24.log; # force decode
 else
    echo "[CACHED] 0840_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP24.log ]; then
    if [ -f ${ENCDIR}/0840_QP24.bin -a -f ${ENCDIR}/0840_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP24.log; then
        $DEC -b ${ENCDIR}/0840_QP24.bin --DumpBasename=${DUMPDIR}/0840_QP24 $OPTDEC  > ${DECDIR}/0840_QP24.log
        echo "[INFO] 0840_QP24 decoded"
      else
        echo "[INFO] 0840_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP24 already decoded";
 fi
fi

if (( $1 == 393 )); then
 if [ ! -f ${ENCDIR}/0840_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP27.bin $OPTENC > ${ENCDIR}/0840_QP27.log
    echo "[INFO] 0840_QP27 encoded"
    rm -f ${DECDIR}/0840_QP27.log; # force decode
 else
    echo "[CACHED] 0840_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP27.log ]; then
    if [ -f ${ENCDIR}/0840_QP27.bin -a -f ${ENCDIR}/0840_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP27.log; then
        $DEC -b ${ENCDIR}/0840_QP27.bin --DumpBasename=${DUMPDIR}/0840_QP27 $OPTDEC  > ${DECDIR}/0840_QP27.log
        echo "[INFO] 0840_QP27 decoded"
      else
        echo "[INFO] 0840_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP27 already decoded";
 fi
fi

if (( $1 == 394 )); then
 if [ ! -f ${ENCDIR}/0840_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP29.bin $OPTENC > ${ENCDIR}/0840_QP29.log
    echo "[INFO] 0840_QP29 encoded"
    rm -f ${DECDIR}/0840_QP29.log; # force decode
 else
    echo "[CACHED] 0840_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP29.log ]; then
    if [ -f ${ENCDIR}/0840_QP29.bin -a -f ${ENCDIR}/0840_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP29.log; then
        $DEC -b ${ENCDIR}/0840_QP29.bin --DumpBasename=${DUMPDIR}/0840_QP29 $OPTDEC  > ${DECDIR}/0840_QP29.log
        echo "[INFO] 0840_QP29 decoded"
      else
        echo "[INFO] 0840_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP29 already decoded";
 fi
fi

if (( $1 == 395 )); then
 if [ ! -f ${ENCDIR}/0840_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP32.bin $OPTENC > ${ENCDIR}/0840_QP32.log
    echo "[INFO] 0840_QP32 encoded"
    rm -f ${DECDIR}/0840_QP32.log; # force decode
 else
    echo "[CACHED] 0840_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP32.log ]; then
    if [ -f ${ENCDIR}/0840_QP32.bin -a -f ${ENCDIR}/0840_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP32.log; then
        $DEC -b ${ENCDIR}/0840_QP32.bin --DumpBasename=${DUMPDIR}/0840_QP32 $OPTDEC  > ${DECDIR}/0840_QP32.log
        echo "[INFO] 0840_QP32 decoded"
      else
        echo "[INFO] 0840_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP32 already decoded";
 fi
fi

if (( $1 == 396 )); then
 if [ ! -f ${ENCDIR}/0840_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP34.bin $OPTENC > ${ENCDIR}/0840_QP34.log
    echo "[INFO] 0840_QP34 encoded"
    rm -f ${DECDIR}/0840_QP34.log; # force decode
 else
    echo "[CACHED] 0840_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP34.log ]; then
    if [ -f ${ENCDIR}/0840_QP34.bin -a -f ${ENCDIR}/0840_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP34.log; then
        $DEC -b ${ENCDIR}/0840_QP34.bin --DumpBasename=${DUMPDIR}/0840_QP34 $OPTDEC  > ${DECDIR}/0840_QP34.log
        echo "[INFO] 0840_QP34 decoded"
      else
        echo "[INFO] 0840_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP34 already decoded";
 fi
fi

if (( $1 == 397 )); then
 if [ ! -f ${ENCDIR}/0840_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP37.bin $OPTENC > ${ENCDIR}/0840_QP37.log
    echo "[INFO] 0840_QP37 encoded"
    rm -f ${DECDIR}/0840_QP37.log; # force decode
 else
    echo "[CACHED] 0840_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP37.log ]; then
    if [ -f ${ENCDIR}/0840_QP37.bin -a -f ${ENCDIR}/0840_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP37.log; then
        $DEC -b ${ENCDIR}/0840_QP37.bin --DumpBasename=${DUMPDIR}/0840_QP37 $OPTDEC  > ${DECDIR}/0840_QP37.log
        echo "[INFO] 0840_QP37 decoded"
      else
        echo "[INFO] 0840_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP37 already decoded";
 fi
fi

if (( $1 == 398 )); then
 if [ ! -f ${ENCDIR}/0840_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP39.bin $OPTENC > ${ENCDIR}/0840_QP39.log
    echo "[INFO] 0840_QP39 encoded"
    rm -f ${DECDIR}/0840_QP39.log; # force decode
 else
    echo "[CACHED] 0840_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP39.log ]; then
    if [ -f ${ENCDIR}/0840_QP39.bin -a -f ${ENCDIR}/0840_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP39.log; then
        $DEC -b ${ENCDIR}/0840_QP39.bin --DumpBasename=${DUMPDIR}/0840_QP39 $OPTDEC  > ${DECDIR}/0840_QP39.log
        echo "[INFO] 0840_QP39 decoded"
      else
        echo "[INFO] 0840_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP39 already decoded";
 fi
fi

if (( $1 == 399 )); then
 if [ ! -f ${ENCDIR}/0840_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0840.cfg -i ${YUVDIR}/0840.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0840_QP42.bin $OPTENC > ${ENCDIR}/0840_QP42.log
    echo "[INFO] 0840_QP42 encoded"
    rm -f ${DECDIR}/0840_QP42.log; # force decode
 else
    echo "[CACHED] 0840_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0840_QP42.log ]; then
    if [ -f ${ENCDIR}/0840_QP42.bin -a -f ${ENCDIR}/0840_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0840_QP42.log; then
        $DEC -b ${ENCDIR}/0840_QP42.bin --DumpBasename=${DUMPDIR}/0840_QP42 $OPTDEC  > ${DECDIR}/0840_QP42.log
        echo "[INFO] 0840_QP42 decoded"
      else
        echo "[INFO] 0840_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0840_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0840_QP42 already decoded";
 fi
fi

if (( $1 == 400 )); then
 if [ ! -f ${ENCDIR}/0841_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP19.bin $OPTENC > ${ENCDIR}/0841_QP19.log
    echo "[INFO] 0841_QP19 encoded"
    rm -f ${DECDIR}/0841_QP19.log; # force decode
 else
    echo "[CACHED] 0841_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP19.log ]; then
    if [ -f ${ENCDIR}/0841_QP19.bin -a -f ${ENCDIR}/0841_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP19.log; then
        $DEC -b ${ENCDIR}/0841_QP19.bin --DumpBasename=${DUMPDIR}/0841_QP19 $OPTDEC  > ${DECDIR}/0841_QP19.log
        echo "[INFO] 0841_QP19 decoded"
      else
        echo "[INFO] 0841_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP19 already decoded";
 fi
fi

if (( $1 == 401 )); then
 if [ ! -f ${ENCDIR}/0841_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP22.bin $OPTENC > ${ENCDIR}/0841_QP22.log
    echo "[INFO] 0841_QP22 encoded"
    rm -f ${DECDIR}/0841_QP22.log; # force decode
 else
    echo "[CACHED] 0841_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP22.log ]; then
    if [ -f ${ENCDIR}/0841_QP22.bin -a -f ${ENCDIR}/0841_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP22.log; then
        $DEC -b ${ENCDIR}/0841_QP22.bin --DumpBasename=${DUMPDIR}/0841_QP22 $OPTDEC  > ${DECDIR}/0841_QP22.log
        echo "[INFO] 0841_QP22 decoded"
      else
        echo "[INFO] 0841_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP22 already decoded";
 fi
fi

if (( $1 == 402 )); then
 if [ ! -f ${ENCDIR}/0841_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP24.bin $OPTENC > ${ENCDIR}/0841_QP24.log
    echo "[INFO] 0841_QP24 encoded"
    rm -f ${DECDIR}/0841_QP24.log; # force decode
 else
    echo "[CACHED] 0841_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP24.log ]; then
    if [ -f ${ENCDIR}/0841_QP24.bin -a -f ${ENCDIR}/0841_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP24.log; then
        $DEC -b ${ENCDIR}/0841_QP24.bin --DumpBasename=${DUMPDIR}/0841_QP24 $OPTDEC  > ${DECDIR}/0841_QP24.log
        echo "[INFO] 0841_QP24 decoded"
      else
        echo "[INFO] 0841_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP24 already decoded";
 fi
fi

if (( $1 == 403 )); then
 if [ ! -f ${ENCDIR}/0841_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP27.bin $OPTENC > ${ENCDIR}/0841_QP27.log
    echo "[INFO] 0841_QP27 encoded"
    rm -f ${DECDIR}/0841_QP27.log; # force decode
 else
    echo "[CACHED] 0841_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP27.log ]; then
    if [ -f ${ENCDIR}/0841_QP27.bin -a -f ${ENCDIR}/0841_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP27.log; then
        $DEC -b ${ENCDIR}/0841_QP27.bin --DumpBasename=${DUMPDIR}/0841_QP27 $OPTDEC  > ${DECDIR}/0841_QP27.log
        echo "[INFO] 0841_QP27 decoded"
      else
        echo "[INFO] 0841_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP27 already decoded";
 fi
fi

if (( $1 == 404 )); then
 if [ ! -f ${ENCDIR}/0841_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP29.bin $OPTENC > ${ENCDIR}/0841_QP29.log
    echo "[INFO] 0841_QP29 encoded"
    rm -f ${DECDIR}/0841_QP29.log; # force decode
 else
    echo "[CACHED] 0841_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP29.log ]; then
    if [ -f ${ENCDIR}/0841_QP29.bin -a -f ${ENCDIR}/0841_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP29.log; then
        $DEC -b ${ENCDIR}/0841_QP29.bin --DumpBasename=${DUMPDIR}/0841_QP29 $OPTDEC  > ${DECDIR}/0841_QP29.log
        echo "[INFO] 0841_QP29 decoded"
      else
        echo "[INFO] 0841_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP29 already decoded";
 fi
fi

if (( $1 == 405 )); then
 if [ ! -f ${ENCDIR}/0841_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP32.bin $OPTENC > ${ENCDIR}/0841_QP32.log
    echo "[INFO] 0841_QP32 encoded"
    rm -f ${DECDIR}/0841_QP32.log; # force decode
 else
    echo "[CACHED] 0841_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP32.log ]; then
    if [ -f ${ENCDIR}/0841_QP32.bin -a -f ${ENCDIR}/0841_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP32.log; then
        $DEC -b ${ENCDIR}/0841_QP32.bin --DumpBasename=${DUMPDIR}/0841_QP32 $OPTDEC  > ${DECDIR}/0841_QP32.log
        echo "[INFO] 0841_QP32 decoded"
      else
        echo "[INFO] 0841_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP32 already decoded";
 fi
fi

if (( $1 == 406 )); then
 if [ ! -f ${ENCDIR}/0841_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP34.bin $OPTENC > ${ENCDIR}/0841_QP34.log
    echo "[INFO] 0841_QP34 encoded"
    rm -f ${DECDIR}/0841_QP34.log; # force decode
 else
    echo "[CACHED] 0841_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP34.log ]; then
    if [ -f ${ENCDIR}/0841_QP34.bin -a -f ${ENCDIR}/0841_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP34.log; then
        $DEC -b ${ENCDIR}/0841_QP34.bin --DumpBasename=${DUMPDIR}/0841_QP34 $OPTDEC  > ${DECDIR}/0841_QP34.log
        echo "[INFO] 0841_QP34 decoded"
      else
        echo "[INFO] 0841_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP34 already decoded";
 fi
fi

if (( $1 == 407 )); then
 if [ ! -f ${ENCDIR}/0841_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP37.bin $OPTENC > ${ENCDIR}/0841_QP37.log
    echo "[INFO] 0841_QP37 encoded"
    rm -f ${DECDIR}/0841_QP37.log; # force decode
 else
    echo "[CACHED] 0841_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP37.log ]; then
    if [ -f ${ENCDIR}/0841_QP37.bin -a -f ${ENCDIR}/0841_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP37.log; then
        $DEC -b ${ENCDIR}/0841_QP37.bin --DumpBasename=${DUMPDIR}/0841_QP37 $OPTDEC  > ${DECDIR}/0841_QP37.log
        echo "[INFO] 0841_QP37 decoded"
      else
        echo "[INFO] 0841_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP37 already decoded";
 fi
fi

if (( $1 == 408 )); then
 if [ ! -f ${ENCDIR}/0841_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP39.bin $OPTENC > ${ENCDIR}/0841_QP39.log
    echo "[INFO] 0841_QP39 encoded"
    rm -f ${DECDIR}/0841_QP39.log; # force decode
 else
    echo "[CACHED] 0841_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP39.log ]; then
    if [ -f ${ENCDIR}/0841_QP39.bin -a -f ${ENCDIR}/0841_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP39.log; then
        $DEC -b ${ENCDIR}/0841_QP39.bin --DumpBasename=${DUMPDIR}/0841_QP39 $OPTDEC  > ${DECDIR}/0841_QP39.log
        echo "[INFO] 0841_QP39 decoded"
      else
        echo "[INFO] 0841_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP39 already decoded";
 fi
fi

if (( $1 == 409 )); then
 if [ ! -f ${ENCDIR}/0841_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0841.cfg -i ${YUVDIR}/0841.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0841_QP42.bin $OPTENC > ${ENCDIR}/0841_QP42.log
    echo "[INFO] 0841_QP42 encoded"
    rm -f ${DECDIR}/0841_QP42.log; # force decode
 else
    echo "[CACHED] 0841_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0841_QP42.log ]; then
    if [ -f ${ENCDIR}/0841_QP42.bin -a -f ${ENCDIR}/0841_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0841_QP42.log; then
        $DEC -b ${ENCDIR}/0841_QP42.bin --DumpBasename=${DUMPDIR}/0841_QP42 $OPTDEC  > ${DECDIR}/0841_QP42.log
        echo "[INFO] 0841_QP42 decoded"
      else
        echo "[INFO] 0841_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0841_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0841_QP42 already decoded";
 fi
fi

if (( $1 == 410 )); then
 if [ ! -f ${ENCDIR}/0842_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP19.bin $OPTENC > ${ENCDIR}/0842_QP19.log
    echo "[INFO] 0842_QP19 encoded"
    rm -f ${DECDIR}/0842_QP19.log; # force decode
 else
    echo "[CACHED] 0842_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP19.log ]; then
    if [ -f ${ENCDIR}/0842_QP19.bin -a -f ${ENCDIR}/0842_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP19.log; then
        $DEC -b ${ENCDIR}/0842_QP19.bin --DumpBasename=${DUMPDIR}/0842_QP19 $OPTDEC  > ${DECDIR}/0842_QP19.log
        echo "[INFO] 0842_QP19 decoded"
      else
        echo "[INFO] 0842_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP19 already decoded";
 fi
fi

if (( $1 == 411 )); then
 if [ ! -f ${ENCDIR}/0842_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP22.bin $OPTENC > ${ENCDIR}/0842_QP22.log
    echo "[INFO] 0842_QP22 encoded"
    rm -f ${DECDIR}/0842_QP22.log; # force decode
 else
    echo "[CACHED] 0842_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP22.log ]; then
    if [ -f ${ENCDIR}/0842_QP22.bin -a -f ${ENCDIR}/0842_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP22.log; then
        $DEC -b ${ENCDIR}/0842_QP22.bin --DumpBasename=${DUMPDIR}/0842_QP22 $OPTDEC  > ${DECDIR}/0842_QP22.log
        echo "[INFO] 0842_QP22 decoded"
      else
        echo "[INFO] 0842_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP22 already decoded";
 fi
fi

if (( $1 == 412 )); then
 if [ ! -f ${ENCDIR}/0842_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP24.bin $OPTENC > ${ENCDIR}/0842_QP24.log
    echo "[INFO] 0842_QP24 encoded"
    rm -f ${DECDIR}/0842_QP24.log; # force decode
 else
    echo "[CACHED] 0842_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP24.log ]; then
    if [ -f ${ENCDIR}/0842_QP24.bin -a -f ${ENCDIR}/0842_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP24.log; then
        $DEC -b ${ENCDIR}/0842_QP24.bin --DumpBasename=${DUMPDIR}/0842_QP24 $OPTDEC  > ${DECDIR}/0842_QP24.log
        echo "[INFO] 0842_QP24 decoded"
      else
        echo "[INFO] 0842_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP24 already decoded";
 fi
fi

if (( $1 == 413 )); then
 if [ ! -f ${ENCDIR}/0842_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP27.bin $OPTENC > ${ENCDIR}/0842_QP27.log
    echo "[INFO] 0842_QP27 encoded"
    rm -f ${DECDIR}/0842_QP27.log; # force decode
 else
    echo "[CACHED] 0842_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP27.log ]; then
    if [ -f ${ENCDIR}/0842_QP27.bin -a -f ${ENCDIR}/0842_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP27.log; then
        $DEC -b ${ENCDIR}/0842_QP27.bin --DumpBasename=${DUMPDIR}/0842_QP27 $OPTDEC  > ${DECDIR}/0842_QP27.log
        echo "[INFO] 0842_QP27 decoded"
      else
        echo "[INFO] 0842_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP27 already decoded";
 fi
fi

if (( $1 == 414 )); then
 if [ ! -f ${ENCDIR}/0842_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP29.bin $OPTENC > ${ENCDIR}/0842_QP29.log
    echo "[INFO] 0842_QP29 encoded"
    rm -f ${DECDIR}/0842_QP29.log; # force decode
 else
    echo "[CACHED] 0842_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP29.log ]; then
    if [ -f ${ENCDIR}/0842_QP29.bin -a -f ${ENCDIR}/0842_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP29.log; then
        $DEC -b ${ENCDIR}/0842_QP29.bin --DumpBasename=${DUMPDIR}/0842_QP29 $OPTDEC  > ${DECDIR}/0842_QP29.log
        echo "[INFO] 0842_QP29 decoded"
      else
        echo "[INFO] 0842_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP29 already decoded";
 fi
fi

if (( $1 == 415 )); then
 if [ ! -f ${ENCDIR}/0842_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP32.bin $OPTENC > ${ENCDIR}/0842_QP32.log
    echo "[INFO] 0842_QP32 encoded"
    rm -f ${DECDIR}/0842_QP32.log; # force decode
 else
    echo "[CACHED] 0842_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP32.log ]; then
    if [ -f ${ENCDIR}/0842_QP32.bin -a -f ${ENCDIR}/0842_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP32.log; then
        $DEC -b ${ENCDIR}/0842_QP32.bin --DumpBasename=${DUMPDIR}/0842_QP32 $OPTDEC  > ${DECDIR}/0842_QP32.log
        echo "[INFO] 0842_QP32 decoded"
      else
        echo "[INFO] 0842_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP32 already decoded";
 fi
fi

if (( $1 == 416 )); then
 if [ ! -f ${ENCDIR}/0842_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP34.bin $OPTENC > ${ENCDIR}/0842_QP34.log
    echo "[INFO] 0842_QP34 encoded"
    rm -f ${DECDIR}/0842_QP34.log; # force decode
 else
    echo "[CACHED] 0842_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP34.log ]; then
    if [ -f ${ENCDIR}/0842_QP34.bin -a -f ${ENCDIR}/0842_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP34.log; then
        $DEC -b ${ENCDIR}/0842_QP34.bin --DumpBasename=${DUMPDIR}/0842_QP34 $OPTDEC  > ${DECDIR}/0842_QP34.log
        echo "[INFO] 0842_QP34 decoded"
      else
        echo "[INFO] 0842_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP34 already decoded";
 fi
fi

if (( $1 == 417 )); then
 if [ ! -f ${ENCDIR}/0842_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP37.bin $OPTENC > ${ENCDIR}/0842_QP37.log
    echo "[INFO] 0842_QP37 encoded"
    rm -f ${DECDIR}/0842_QP37.log; # force decode
 else
    echo "[CACHED] 0842_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP37.log ]; then
    if [ -f ${ENCDIR}/0842_QP37.bin -a -f ${ENCDIR}/0842_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP37.log; then
        $DEC -b ${ENCDIR}/0842_QP37.bin --DumpBasename=${DUMPDIR}/0842_QP37 $OPTDEC  > ${DECDIR}/0842_QP37.log
        echo "[INFO] 0842_QP37 decoded"
      else
        echo "[INFO] 0842_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP37 already decoded";
 fi
fi

if (( $1 == 418 )); then
 if [ ! -f ${ENCDIR}/0842_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP39.bin $OPTENC > ${ENCDIR}/0842_QP39.log
    echo "[INFO] 0842_QP39 encoded"
    rm -f ${DECDIR}/0842_QP39.log; # force decode
 else
    echo "[CACHED] 0842_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP39.log ]; then
    if [ -f ${ENCDIR}/0842_QP39.bin -a -f ${ENCDIR}/0842_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP39.log; then
        $DEC -b ${ENCDIR}/0842_QP39.bin --DumpBasename=${DUMPDIR}/0842_QP39 $OPTDEC  > ${DECDIR}/0842_QP39.log
        echo "[INFO] 0842_QP39 decoded"
      else
        echo "[INFO] 0842_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP39 already decoded";
 fi
fi

if (( $1 == 419 )); then
 if [ ! -f ${ENCDIR}/0842_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0842.cfg -i ${YUVDIR}/0842.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0842_QP42.bin $OPTENC > ${ENCDIR}/0842_QP42.log
    echo "[INFO] 0842_QP42 encoded"
    rm -f ${DECDIR}/0842_QP42.log; # force decode
 else
    echo "[CACHED] 0842_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0842_QP42.log ]; then
    if [ -f ${ENCDIR}/0842_QP42.bin -a -f ${ENCDIR}/0842_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0842_QP42.log; then
        $DEC -b ${ENCDIR}/0842_QP42.bin --DumpBasename=${DUMPDIR}/0842_QP42 $OPTDEC  > ${DECDIR}/0842_QP42.log
        echo "[INFO] 0842_QP42 decoded"
      else
        echo "[INFO] 0842_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0842_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0842_QP42 already decoded";
 fi
fi

if (( $1 == 420 )); then
 if [ ! -f ${ENCDIR}/0843_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP19.bin $OPTENC > ${ENCDIR}/0843_QP19.log
    echo "[INFO] 0843_QP19 encoded"
    rm -f ${DECDIR}/0843_QP19.log; # force decode
 else
    echo "[CACHED] 0843_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP19.log ]; then
    if [ -f ${ENCDIR}/0843_QP19.bin -a -f ${ENCDIR}/0843_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP19.log; then
        $DEC -b ${ENCDIR}/0843_QP19.bin --DumpBasename=${DUMPDIR}/0843_QP19 $OPTDEC  > ${DECDIR}/0843_QP19.log
        echo "[INFO] 0843_QP19 decoded"
      else
        echo "[INFO] 0843_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP19 already decoded";
 fi
fi

if (( $1 == 421 )); then
 if [ ! -f ${ENCDIR}/0843_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP22.bin $OPTENC > ${ENCDIR}/0843_QP22.log
    echo "[INFO] 0843_QP22 encoded"
    rm -f ${DECDIR}/0843_QP22.log; # force decode
 else
    echo "[CACHED] 0843_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP22.log ]; then
    if [ -f ${ENCDIR}/0843_QP22.bin -a -f ${ENCDIR}/0843_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP22.log; then
        $DEC -b ${ENCDIR}/0843_QP22.bin --DumpBasename=${DUMPDIR}/0843_QP22 $OPTDEC  > ${DECDIR}/0843_QP22.log
        echo "[INFO] 0843_QP22 decoded"
      else
        echo "[INFO] 0843_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP22 already decoded";
 fi
fi

if (( $1 == 422 )); then
 if [ ! -f ${ENCDIR}/0843_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP24.bin $OPTENC > ${ENCDIR}/0843_QP24.log
    echo "[INFO] 0843_QP24 encoded"
    rm -f ${DECDIR}/0843_QP24.log; # force decode
 else
    echo "[CACHED] 0843_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP24.log ]; then
    if [ -f ${ENCDIR}/0843_QP24.bin -a -f ${ENCDIR}/0843_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP24.log; then
        $DEC -b ${ENCDIR}/0843_QP24.bin --DumpBasename=${DUMPDIR}/0843_QP24 $OPTDEC  > ${DECDIR}/0843_QP24.log
        echo "[INFO] 0843_QP24 decoded"
      else
        echo "[INFO] 0843_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP24 already decoded";
 fi
fi

if (( $1 == 423 )); then
 if [ ! -f ${ENCDIR}/0843_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP27.bin $OPTENC > ${ENCDIR}/0843_QP27.log
    echo "[INFO] 0843_QP27 encoded"
    rm -f ${DECDIR}/0843_QP27.log; # force decode
 else
    echo "[CACHED] 0843_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP27.log ]; then
    if [ -f ${ENCDIR}/0843_QP27.bin -a -f ${ENCDIR}/0843_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP27.log; then
        $DEC -b ${ENCDIR}/0843_QP27.bin --DumpBasename=${DUMPDIR}/0843_QP27 $OPTDEC  > ${DECDIR}/0843_QP27.log
        echo "[INFO] 0843_QP27 decoded"
      else
        echo "[INFO] 0843_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP27 already decoded";
 fi
fi

if (( $1 == 424 )); then
 if [ ! -f ${ENCDIR}/0843_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP29.bin $OPTENC > ${ENCDIR}/0843_QP29.log
    echo "[INFO] 0843_QP29 encoded"
    rm -f ${DECDIR}/0843_QP29.log; # force decode
 else
    echo "[CACHED] 0843_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP29.log ]; then
    if [ -f ${ENCDIR}/0843_QP29.bin -a -f ${ENCDIR}/0843_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP29.log; then
        $DEC -b ${ENCDIR}/0843_QP29.bin --DumpBasename=${DUMPDIR}/0843_QP29 $OPTDEC  > ${DECDIR}/0843_QP29.log
        echo "[INFO] 0843_QP29 decoded"
      else
        echo "[INFO] 0843_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP29 already decoded";
 fi
fi

if (( $1 == 425 )); then
 if [ ! -f ${ENCDIR}/0843_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP32.bin $OPTENC > ${ENCDIR}/0843_QP32.log
    echo "[INFO] 0843_QP32 encoded"
    rm -f ${DECDIR}/0843_QP32.log; # force decode
 else
    echo "[CACHED] 0843_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP32.log ]; then
    if [ -f ${ENCDIR}/0843_QP32.bin -a -f ${ENCDIR}/0843_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP32.log; then
        $DEC -b ${ENCDIR}/0843_QP32.bin --DumpBasename=${DUMPDIR}/0843_QP32 $OPTDEC  > ${DECDIR}/0843_QP32.log
        echo "[INFO] 0843_QP32 decoded"
      else
        echo "[INFO] 0843_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP32 already decoded";
 fi
fi

if (( $1 == 426 )); then
 if [ ! -f ${ENCDIR}/0843_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP34.bin $OPTENC > ${ENCDIR}/0843_QP34.log
    echo "[INFO] 0843_QP34 encoded"
    rm -f ${DECDIR}/0843_QP34.log; # force decode
 else
    echo "[CACHED] 0843_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP34.log ]; then
    if [ -f ${ENCDIR}/0843_QP34.bin -a -f ${ENCDIR}/0843_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP34.log; then
        $DEC -b ${ENCDIR}/0843_QP34.bin --DumpBasename=${DUMPDIR}/0843_QP34 $OPTDEC  > ${DECDIR}/0843_QP34.log
        echo "[INFO] 0843_QP34 decoded"
      else
        echo "[INFO] 0843_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP34 already decoded";
 fi
fi

if (( $1 == 427 )); then
 if [ ! -f ${ENCDIR}/0843_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP37.bin $OPTENC > ${ENCDIR}/0843_QP37.log
    echo "[INFO] 0843_QP37 encoded"
    rm -f ${DECDIR}/0843_QP37.log; # force decode
 else
    echo "[CACHED] 0843_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP37.log ]; then
    if [ -f ${ENCDIR}/0843_QP37.bin -a -f ${ENCDIR}/0843_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP37.log; then
        $DEC -b ${ENCDIR}/0843_QP37.bin --DumpBasename=${DUMPDIR}/0843_QP37 $OPTDEC  > ${DECDIR}/0843_QP37.log
        echo "[INFO] 0843_QP37 decoded"
      else
        echo "[INFO] 0843_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP37 already decoded";
 fi
fi

if (( $1 == 428 )); then
 if [ ! -f ${ENCDIR}/0843_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP39.bin $OPTENC > ${ENCDIR}/0843_QP39.log
    echo "[INFO] 0843_QP39 encoded"
    rm -f ${DECDIR}/0843_QP39.log; # force decode
 else
    echo "[CACHED] 0843_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP39.log ]; then
    if [ -f ${ENCDIR}/0843_QP39.bin -a -f ${ENCDIR}/0843_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP39.log; then
        $DEC -b ${ENCDIR}/0843_QP39.bin --DumpBasename=${DUMPDIR}/0843_QP39 $OPTDEC  > ${DECDIR}/0843_QP39.log
        echo "[INFO] 0843_QP39 decoded"
      else
        echo "[INFO] 0843_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP39 already decoded";
 fi
fi

if (( $1 == 429 )); then
 if [ ! -f ${ENCDIR}/0843_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0843.cfg -i ${YUVDIR}/0843.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0843_QP42.bin $OPTENC > ${ENCDIR}/0843_QP42.log
    echo "[INFO] 0843_QP42 encoded"
    rm -f ${DECDIR}/0843_QP42.log; # force decode
 else
    echo "[CACHED] 0843_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0843_QP42.log ]; then
    if [ -f ${ENCDIR}/0843_QP42.bin -a -f ${ENCDIR}/0843_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0843_QP42.log; then
        $DEC -b ${ENCDIR}/0843_QP42.bin --DumpBasename=${DUMPDIR}/0843_QP42 $OPTDEC  > ${DECDIR}/0843_QP42.log
        echo "[INFO] 0843_QP42 decoded"
      else
        echo "[INFO] 0843_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0843_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0843_QP42 already decoded";
 fi
fi

if (( $1 == 430 )); then
 if [ ! -f ${ENCDIR}/0844_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP19.bin $OPTENC > ${ENCDIR}/0844_QP19.log
    echo "[INFO] 0844_QP19 encoded"
    rm -f ${DECDIR}/0844_QP19.log; # force decode
 else
    echo "[CACHED] 0844_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP19.log ]; then
    if [ -f ${ENCDIR}/0844_QP19.bin -a -f ${ENCDIR}/0844_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP19.log; then
        $DEC -b ${ENCDIR}/0844_QP19.bin --DumpBasename=${DUMPDIR}/0844_QP19 $OPTDEC  > ${DECDIR}/0844_QP19.log
        echo "[INFO] 0844_QP19 decoded"
      else
        echo "[INFO] 0844_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP19 already decoded";
 fi
fi

if (( $1 == 431 )); then
 if [ ! -f ${ENCDIR}/0844_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP22.bin $OPTENC > ${ENCDIR}/0844_QP22.log
    echo "[INFO] 0844_QP22 encoded"
    rm -f ${DECDIR}/0844_QP22.log; # force decode
 else
    echo "[CACHED] 0844_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP22.log ]; then
    if [ -f ${ENCDIR}/0844_QP22.bin -a -f ${ENCDIR}/0844_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP22.log; then
        $DEC -b ${ENCDIR}/0844_QP22.bin --DumpBasename=${DUMPDIR}/0844_QP22 $OPTDEC  > ${DECDIR}/0844_QP22.log
        echo "[INFO] 0844_QP22 decoded"
      else
        echo "[INFO] 0844_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP22 already decoded";
 fi
fi

if (( $1 == 432 )); then
 if [ ! -f ${ENCDIR}/0844_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP24.bin $OPTENC > ${ENCDIR}/0844_QP24.log
    echo "[INFO] 0844_QP24 encoded"
    rm -f ${DECDIR}/0844_QP24.log; # force decode
 else
    echo "[CACHED] 0844_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP24.log ]; then
    if [ -f ${ENCDIR}/0844_QP24.bin -a -f ${ENCDIR}/0844_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP24.log; then
        $DEC -b ${ENCDIR}/0844_QP24.bin --DumpBasename=${DUMPDIR}/0844_QP24 $OPTDEC  > ${DECDIR}/0844_QP24.log
        echo "[INFO] 0844_QP24 decoded"
      else
        echo "[INFO] 0844_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP24 already decoded";
 fi
fi

if (( $1 == 433 )); then
 if [ ! -f ${ENCDIR}/0844_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP27.bin $OPTENC > ${ENCDIR}/0844_QP27.log
    echo "[INFO] 0844_QP27 encoded"
    rm -f ${DECDIR}/0844_QP27.log; # force decode
 else
    echo "[CACHED] 0844_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP27.log ]; then
    if [ -f ${ENCDIR}/0844_QP27.bin -a -f ${ENCDIR}/0844_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP27.log; then
        $DEC -b ${ENCDIR}/0844_QP27.bin --DumpBasename=${DUMPDIR}/0844_QP27 $OPTDEC  > ${DECDIR}/0844_QP27.log
        echo "[INFO] 0844_QP27 decoded"
      else
        echo "[INFO] 0844_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP27 already decoded";
 fi
fi

if (( $1 == 434 )); then
 if [ ! -f ${ENCDIR}/0844_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP29.bin $OPTENC > ${ENCDIR}/0844_QP29.log
    echo "[INFO] 0844_QP29 encoded"
    rm -f ${DECDIR}/0844_QP29.log; # force decode
 else
    echo "[CACHED] 0844_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP29.log ]; then
    if [ -f ${ENCDIR}/0844_QP29.bin -a -f ${ENCDIR}/0844_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP29.log; then
        $DEC -b ${ENCDIR}/0844_QP29.bin --DumpBasename=${DUMPDIR}/0844_QP29 $OPTDEC  > ${DECDIR}/0844_QP29.log
        echo "[INFO] 0844_QP29 decoded"
      else
        echo "[INFO] 0844_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP29 already decoded";
 fi
fi

if (( $1 == 435 )); then
 if [ ! -f ${ENCDIR}/0844_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP32.bin $OPTENC > ${ENCDIR}/0844_QP32.log
    echo "[INFO] 0844_QP32 encoded"
    rm -f ${DECDIR}/0844_QP32.log; # force decode
 else
    echo "[CACHED] 0844_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP32.log ]; then
    if [ -f ${ENCDIR}/0844_QP32.bin -a -f ${ENCDIR}/0844_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP32.log; then
        $DEC -b ${ENCDIR}/0844_QP32.bin --DumpBasename=${DUMPDIR}/0844_QP32 $OPTDEC  > ${DECDIR}/0844_QP32.log
        echo "[INFO] 0844_QP32 decoded"
      else
        echo "[INFO] 0844_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP32 already decoded";
 fi
fi

if (( $1 == 436 )); then
 if [ ! -f ${ENCDIR}/0844_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP34.bin $OPTENC > ${ENCDIR}/0844_QP34.log
    echo "[INFO] 0844_QP34 encoded"
    rm -f ${DECDIR}/0844_QP34.log; # force decode
 else
    echo "[CACHED] 0844_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP34.log ]; then
    if [ -f ${ENCDIR}/0844_QP34.bin -a -f ${ENCDIR}/0844_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP34.log; then
        $DEC -b ${ENCDIR}/0844_QP34.bin --DumpBasename=${DUMPDIR}/0844_QP34 $OPTDEC  > ${DECDIR}/0844_QP34.log
        echo "[INFO] 0844_QP34 decoded"
      else
        echo "[INFO] 0844_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP34 already decoded";
 fi
fi

if (( $1 == 437 )); then
 if [ ! -f ${ENCDIR}/0844_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP37.bin $OPTENC > ${ENCDIR}/0844_QP37.log
    echo "[INFO] 0844_QP37 encoded"
    rm -f ${DECDIR}/0844_QP37.log; # force decode
 else
    echo "[CACHED] 0844_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP37.log ]; then
    if [ -f ${ENCDIR}/0844_QP37.bin -a -f ${ENCDIR}/0844_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP37.log; then
        $DEC -b ${ENCDIR}/0844_QP37.bin --DumpBasename=${DUMPDIR}/0844_QP37 $OPTDEC  > ${DECDIR}/0844_QP37.log
        echo "[INFO] 0844_QP37 decoded"
      else
        echo "[INFO] 0844_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP37 already decoded";
 fi
fi

if (( $1 == 438 )); then
 if [ ! -f ${ENCDIR}/0844_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP39.bin $OPTENC > ${ENCDIR}/0844_QP39.log
    echo "[INFO] 0844_QP39 encoded"
    rm -f ${DECDIR}/0844_QP39.log; # force decode
 else
    echo "[CACHED] 0844_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP39.log ]; then
    if [ -f ${ENCDIR}/0844_QP39.bin -a -f ${ENCDIR}/0844_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP39.log; then
        $DEC -b ${ENCDIR}/0844_QP39.bin --DumpBasename=${DUMPDIR}/0844_QP39 $OPTDEC  > ${DECDIR}/0844_QP39.log
        echo "[INFO] 0844_QP39 decoded"
      else
        echo "[INFO] 0844_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP39 already decoded";
 fi
fi

if (( $1 == 439 )); then
 if [ ! -f ${ENCDIR}/0844_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0844.cfg -i ${YUVDIR}/0844.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0844_QP42.bin $OPTENC > ${ENCDIR}/0844_QP42.log
    echo "[INFO] 0844_QP42 encoded"
    rm -f ${DECDIR}/0844_QP42.log; # force decode
 else
    echo "[CACHED] 0844_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0844_QP42.log ]; then
    if [ -f ${ENCDIR}/0844_QP42.bin -a -f ${ENCDIR}/0844_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0844_QP42.log; then
        $DEC -b ${ENCDIR}/0844_QP42.bin --DumpBasename=${DUMPDIR}/0844_QP42 $OPTDEC  > ${DECDIR}/0844_QP42.log
        echo "[INFO] 0844_QP42 decoded"
      else
        echo "[INFO] 0844_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0844_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0844_QP42 already decoded";
 fi
fi

if (( $1 == 440 )); then
 if [ ! -f ${ENCDIR}/0845_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP19.bin $OPTENC > ${ENCDIR}/0845_QP19.log
    echo "[INFO] 0845_QP19 encoded"
    rm -f ${DECDIR}/0845_QP19.log; # force decode
 else
    echo "[CACHED] 0845_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP19.log ]; then
    if [ -f ${ENCDIR}/0845_QP19.bin -a -f ${ENCDIR}/0845_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP19.log; then
        $DEC -b ${ENCDIR}/0845_QP19.bin --DumpBasename=${DUMPDIR}/0845_QP19 $OPTDEC  > ${DECDIR}/0845_QP19.log
        echo "[INFO] 0845_QP19 decoded"
      else
        echo "[INFO] 0845_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP19 already decoded";
 fi
fi

if (( $1 == 441 )); then
 if [ ! -f ${ENCDIR}/0845_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP22.bin $OPTENC > ${ENCDIR}/0845_QP22.log
    echo "[INFO] 0845_QP22 encoded"
    rm -f ${DECDIR}/0845_QP22.log; # force decode
 else
    echo "[CACHED] 0845_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP22.log ]; then
    if [ -f ${ENCDIR}/0845_QP22.bin -a -f ${ENCDIR}/0845_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP22.log; then
        $DEC -b ${ENCDIR}/0845_QP22.bin --DumpBasename=${DUMPDIR}/0845_QP22 $OPTDEC  > ${DECDIR}/0845_QP22.log
        echo "[INFO] 0845_QP22 decoded"
      else
        echo "[INFO] 0845_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP22 already decoded";
 fi
fi

if (( $1 == 442 )); then
 if [ ! -f ${ENCDIR}/0845_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP24.bin $OPTENC > ${ENCDIR}/0845_QP24.log
    echo "[INFO] 0845_QP24 encoded"
    rm -f ${DECDIR}/0845_QP24.log; # force decode
 else
    echo "[CACHED] 0845_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP24.log ]; then
    if [ -f ${ENCDIR}/0845_QP24.bin -a -f ${ENCDIR}/0845_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP24.log; then
        $DEC -b ${ENCDIR}/0845_QP24.bin --DumpBasename=${DUMPDIR}/0845_QP24 $OPTDEC  > ${DECDIR}/0845_QP24.log
        echo "[INFO] 0845_QP24 decoded"
      else
        echo "[INFO] 0845_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP24 already decoded";
 fi
fi

if (( $1 == 443 )); then
 if [ ! -f ${ENCDIR}/0845_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP27.bin $OPTENC > ${ENCDIR}/0845_QP27.log
    echo "[INFO] 0845_QP27 encoded"
    rm -f ${DECDIR}/0845_QP27.log; # force decode
 else
    echo "[CACHED] 0845_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP27.log ]; then
    if [ -f ${ENCDIR}/0845_QP27.bin -a -f ${ENCDIR}/0845_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP27.log; then
        $DEC -b ${ENCDIR}/0845_QP27.bin --DumpBasename=${DUMPDIR}/0845_QP27 $OPTDEC  > ${DECDIR}/0845_QP27.log
        echo "[INFO] 0845_QP27 decoded"
      else
        echo "[INFO] 0845_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP27 already decoded";
 fi
fi

if (( $1 == 444 )); then
 if [ ! -f ${ENCDIR}/0845_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP29.bin $OPTENC > ${ENCDIR}/0845_QP29.log
    echo "[INFO] 0845_QP29 encoded"
    rm -f ${DECDIR}/0845_QP29.log; # force decode
 else
    echo "[CACHED] 0845_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP29.log ]; then
    if [ -f ${ENCDIR}/0845_QP29.bin -a -f ${ENCDIR}/0845_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP29.log; then
        $DEC -b ${ENCDIR}/0845_QP29.bin --DumpBasename=${DUMPDIR}/0845_QP29 $OPTDEC  > ${DECDIR}/0845_QP29.log
        echo "[INFO] 0845_QP29 decoded"
      else
        echo "[INFO] 0845_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP29 already decoded";
 fi
fi

if (( $1 == 445 )); then
 if [ ! -f ${ENCDIR}/0845_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP32.bin $OPTENC > ${ENCDIR}/0845_QP32.log
    echo "[INFO] 0845_QP32 encoded"
    rm -f ${DECDIR}/0845_QP32.log; # force decode
 else
    echo "[CACHED] 0845_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP32.log ]; then
    if [ -f ${ENCDIR}/0845_QP32.bin -a -f ${ENCDIR}/0845_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP32.log; then
        $DEC -b ${ENCDIR}/0845_QP32.bin --DumpBasename=${DUMPDIR}/0845_QP32 $OPTDEC  > ${DECDIR}/0845_QP32.log
        echo "[INFO] 0845_QP32 decoded"
      else
        echo "[INFO] 0845_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP32 already decoded";
 fi
fi

if (( $1 == 446 )); then
 if [ ! -f ${ENCDIR}/0845_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP34.bin $OPTENC > ${ENCDIR}/0845_QP34.log
    echo "[INFO] 0845_QP34 encoded"
    rm -f ${DECDIR}/0845_QP34.log; # force decode
 else
    echo "[CACHED] 0845_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP34.log ]; then
    if [ -f ${ENCDIR}/0845_QP34.bin -a -f ${ENCDIR}/0845_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP34.log; then
        $DEC -b ${ENCDIR}/0845_QP34.bin --DumpBasename=${DUMPDIR}/0845_QP34 $OPTDEC  > ${DECDIR}/0845_QP34.log
        echo "[INFO] 0845_QP34 decoded"
      else
        echo "[INFO] 0845_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP34 already decoded";
 fi
fi

if (( $1 == 447 )); then
 if [ ! -f ${ENCDIR}/0845_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP37.bin $OPTENC > ${ENCDIR}/0845_QP37.log
    echo "[INFO] 0845_QP37 encoded"
    rm -f ${DECDIR}/0845_QP37.log; # force decode
 else
    echo "[CACHED] 0845_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP37.log ]; then
    if [ -f ${ENCDIR}/0845_QP37.bin -a -f ${ENCDIR}/0845_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP37.log; then
        $DEC -b ${ENCDIR}/0845_QP37.bin --DumpBasename=${DUMPDIR}/0845_QP37 $OPTDEC  > ${DECDIR}/0845_QP37.log
        echo "[INFO] 0845_QP37 decoded"
      else
        echo "[INFO] 0845_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP37 already decoded";
 fi
fi

if (( $1 == 448 )); then
 if [ ! -f ${ENCDIR}/0845_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP39.bin $OPTENC > ${ENCDIR}/0845_QP39.log
    echo "[INFO] 0845_QP39 encoded"
    rm -f ${DECDIR}/0845_QP39.log; # force decode
 else
    echo "[CACHED] 0845_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP39.log ]; then
    if [ -f ${ENCDIR}/0845_QP39.bin -a -f ${ENCDIR}/0845_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP39.log; then
        $DEC -b ${ENCDIR}/0845_QP39.bin --DumpBasename=${DUMPDIR}/0845_QP39 $OPTDEC  > ${DECDIR}/0845_QP39.log
        echo "[INFO] 0845_QP39 decoded"
      else
        echo "[INFO] 0845_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP39 already decoded";
 fi
fi

if (( $1 == 449 )); then
 if [ ! -f ${ENCDIR}/0845_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0845.cfg -i ${YUVDIR}/0845.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0845_QP42.bin $OPTENC > ${ENCDIR}/0845_QP42.log
    echo "[INFO] 0845_QP42 encoded"
    rm -f ${DECDIR}/0845_QP42.log; # force decode
 else
    echo "[CACHED] 0845_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0845_QP42.log ]; then
    if [ -f ${ENCDIR}/0845_QP42.bin -a -f ${ENCDIR}/0845_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0845_QP42.log; then
        $DEC -b ${ENCDIR}/0845_QP42.bin --DumpBasename=${DUMPDIR}/0845_QP42 $OPTDEC  > ${DECDIR}/0845_QP42.log
        echo "[INFO] 0845_QP42 decoded"
      else
        echo "[INFO] 0845_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0845_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0845_QP42 already decoded";
 fi
fi

if (( $1 == 450 )); then
 if [ ! -f ${ENCDIR}/0846_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP19.bin $OPTENC > ${ENCDIR}/0846_QP19.log
    echo "[INFO] 0846_QP19 encoded"
    rm -f ${DECDIR}/0846_QP19.log; # force decode
 else
    echo "[CACHED] 0846_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP19.log ]; then
    if [ -f ${ENCDIR}/0846_QP19.bin -a -f ${ENCDIR}/0846_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP19.log; then
        $DEC -b ${ENCDIR}/0846_QP19.bin --DumpBasename=${DUMPDIR}/0846_QP19 $OPTDEC  > ${DECDIR}/0846_QP19.log
        echo "[INFO] 0846_QP19 decoded"
      else
        echo "[INFO] 0846_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP19 already decoded";
 fi
fi

if (( $1 == 451 )); then
 if [ ! -f ${ENCDIR}/0846_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP22.bin $OPTENC > ${ENCDIR}/0846_QP22.log
    echo "[INFO] 0846_QP22 encoded"
    rm -f ${DECDIR}/0846_QP22.log; # force decode
 else
    echo "[CACHED] 0846_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP22.log ]; then
    if [ -f ${ENCDIR}/0846_QP22.bin -a -f ${ENCDIR}/0846_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP22.log; then
        $DEC -b ${ENCDIR}/0846_QP22.bin --DumpBasename=${DUMPDIR}/0846_QP22 $OPTDEC  > ${DECDIR}/0846_QP22.log
        echo "[INFO] 0846_QP22 decoded"
      else
        echo "[INFO] 0846_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP22 already decoded";
 fi
fi

if (( $1 == 452 )); then
 if [ ! -f ${ENCDIR}/0846_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP24.bin $OPTENC > ${ENCDIR}/0846_QP24.log
    echo "[INFO] 0846_QP24 encoded"
    rm -f ${DECDIR}/0846_QP24.log; # force decode
 else
    echo "[CACHED] 0846_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP24.log ]; then
    if [ -f ${ENCDIR}/0846_QP24.bin -a -f ${ENCDIR}/0846_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP24.log; then
        $DEC -b ${ENCDIR}/0846_QP24.bin --DumpBasename=${DUMPDIR}/0846_QP24 $OPTDEC  > ${DECDIR}/0846_QP24.log
        echo "[INFO] 0846_QP24 decoded"
      else
        echo "[INFO] 0846_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP24 already decoded";
 fi
fi

if (( $1 == 453 )); then
 if [ ! -f ${ENCDIR}/0846_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP27.bin $OPTENC > ${ENCDIR}/0846_QP27.log
    echo "[INFO] 0846_QP27 encoded"
    rm -f ${DECDIR}/0846_QP27.log; # force decode
 else
    echo "[CACHED] 0846_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP27.log ]; then
    if [ -f ${ENCDIR}/0846_QP27.bin -a -f ${ENCDIR}/0846_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP27.log; then
        $DEC -b ${ENCDIR}/0846_QP27.bin --DumpBasename=${DUMPDIR}/0846_QP27 $OPTDEC  > ${DECDIR}/0846_QP27.log
        echo "[INFO] 0846_QP27 decoded"
      else
        echo "[INFO] 0846_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP27 already decoded";
 fi
fi

if (( $1 == 454 )); then
 if [ ! -f ${ENCDIR}/0846_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP29.bin $OPTENC > ${ENCDIR}/0846_QP29.log
    echo "[INFO] 0846_QP29 encoded"
    rm -f ${DECDIR}/0846_QP29.log; # force decode
 else
    echo "[CACHED] 0846_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP29.log ]; then
    if [ -f ${ENCDIR}/0846_QP29.bin -a -f ${ENCDIR}/0846_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP29.log; then
        $DEC -b ${ENCDIR}/0846_QP29.bin --DumpBasename=${DUMPDIR}/0846_QP29 $OPTDEC  > ${DECDIR}/0846_QP29.log
        echo "[INFO] 0846_QP29 decoded"
      else
        echo "[INFO] 0846_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP29 already decoded";
 fi
fi

if (( $1 == 455 )); then
 if [ ! -f ${ENCDIR}/0846_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP32.bin $OPTENC > ${ENCDIR}/0846_QP32.log
    echo "[INFO] 0846_QP32 encoded"
    rm -f ${DECDIR}/0846_QP32.log; # force decode
 else
    echo "[CACHED] 0846_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP32.log ]; then
    if [ -f ${ENCDIR}/0846_QP32.bin -a -f ${ENCDIR}/0846_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP32.log; then
        $DEC -b ${ENCDIR}/0846_QP32.bin --DumpBasename=${DUMPDIR}/0846_QP32 $OPTDEC  > ${DECDIR}/0846_QP32.log
        echo "[INFO] 0846_QP32 decoded"
      else
        echo "[INFO] 0846_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP32 already decoded";
 fi
fi

if (( $1 == 456 )); then
 if [ ! -f ${ENCDIR}/0846_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP34.bin $OPTENC > ${ENCDIR}/0846_QP34.log
    echo "[INFO] 0846_QP34 encoded"
    rm -f ${DECDIR}/0846_QP34.log; # force decode
 else
    echo "[CACHED] 0846_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP34.log ]; then
    if [ -f ${ENCDIR}/0846_QP34.bin -a -f ${ENCDIR}/0846_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP34.log; then
        $DEC -b ${ENCDIR}/0846_QP34.bin --DumpBasename=${DUMPDIR}/0846_QP34 $OPTDEC  > ${DECDIR}/0846_QP34.log
        echo "[INFO] 0846_QP34 decoded"
      else
        echo "[INFO] 0846_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP34 already decoded";
 fi
fi

if (( $1 == 457 )); then
 if [ ! -f ${ENCDIR}/0846_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP37.bin $OPTENC > ${ENCDIR}/0846_QP37.log
    echo "[INFO] 0846_QP37 encoded"
    rm -f ${DECDIR}/0846_QP37.log; # force decode
 else
    echo "[CACHED] 0846_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP37.log ]; then
    if [ -f ${ENCDIR}/0846_QP37.bin -a -f ${ENCDIR}/0846_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP37.log; then
        $DEC -b ${ENCDIR}/0846_QP37.bin --DumpBasename=${DUMPDIR}/0846_QP37 $OPTDEC  > ${DECDIR}/0846_QP37.log
        echo "[INFO] 0846_QP37 decoded"
      else
        echo "[INFO] 0846_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP37 already decoded";
 fi
fi

if (( $1 == 458 )); then
 if [ ! -f ${ENCDIR}/0846_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP39.bin $OPTENC > ${ENCDIR}/0846_QP39.log
    echo "[INFO] 0846_QP39 encoded"
    rm -f ${DECDIR}/0846_QP39.log; # force decode
 else
    echo "[CACHED] 0846_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP39.log ]; then
    if [ -f ${ENCDIR}/0846_QP39.bin -a -f ${ENCDIR}/0846_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP39.log; then
        $DEC -b ${ENCDIR}/0846_QP39.bin --DumpBasename=${DUMPDIR}/0846_QP39 $OPTDEC  > ${DECDIR}/0846_QP39.log
        echo "[INFO] 0846_QP39 decoded"
      else
        echo "[INFO] 0846_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP39 already decoded";
 fi
fi

if (( $1 == 459 )); then
 if [ ! -f ${ENCDIR}/0846_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0846.cfg -i ${YUVDIR}/0846.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0846_QP42.bin $OPTENC > ${ENCDIR}/0846_QP42.log
    echo "[INFO] 0846_QP42 encoded"
    rm -f ${DECDIR}/0846_QP42.log; # force decode
 else
    echo "[CACHED] 0846_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0846_QP42.log ]; then
    if [ -f ${ENCDIR}/0846_QP42.bin -a -f ${ENCDIR}/0846_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0846_QP42.log; then
        $DEC -b ${ENCDIR}/0846_QP42.bin --DumpBasename=${DUMPDIR}/0846_QP42 $OPTDEC  > ${DECDIR}/0846_QP42.log
        echo "[INFO] 0846_QP42 decoded"
      else
        echo "[INFO] 0846_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0846_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0846_QP42 already decoded";
 fi
fi

if (( $1 == 460 )); then
 if [ ! -f ${ENCDIR}/0847_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP19.bin $OPTENC > ${ENCDIR}/0847_QP19.log
    echo "[INFO] 0847_QP19 encoded"
    rm -f ${DECDIR}/0847_QP19.log; # force decode
 else
    echo "[CACHED] 0847_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP19.log ]; then
    if [ -f ${ENCDIR}/0847_QP19.bin -a -f ${ENCDIR}/0847_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP19.log; then
        $DEC -b ${ENCDIR}/0847_QP19.bin --DumpBasename=${DUMPDIR}/0847_QP19 $OPTDEC  > ${DECDIR}/0847_QP19.log
        echo "[INFO] 0847_QP19 decoded"
      else
        echo "[INFO] 0847_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP19 already decoded";
 fi
fi

if (( $1 == 461 )); then
 if [ ! -f ${ENCDIR}/0847_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP22.bin $OPTENC > ${ENCDIR}/0847_QP22.log
    echo "[INFO] 0847_QP22 encoded"
    rm -f ${DECDIR}/0847_QP22.log; # force decode
 else
    echo "[CACHED] 0847_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP22.log ]; then
    if [ -f ${ENCDIR}/0847_QP22.bin -a -f ${ENCDIR}/0847_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP22.log; then
        $DEC -b ${ENCDIR}/0847_QP22.bin --DumpBasename=${DUMPDIR}/0847_QP22 $OPTDEC  > ${DECDIR}/0847_QP22.log
        echo "[INFO] 0847_QP22 decoded"
      else
        echo "[INFO] 0847_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP22 already decoded";
 fi
fi

if (( $1 == 462 )); then
 if [ ! -f ${ENCDIR}/0847_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP24.bin $OPTENC > ${ENCDIR}/0847_QP24.log
    echo "[INFO] 0847_QP24 encoded"
    rm -f ${DECDIR}/0847_QP24.log; # force decode
 else
    echo "[CACHED] 0847_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP24.log ]; then
    if [ -f ${ENCDIR}/0847_QP24.bin -a -f ${ENCDIR}/0847_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP24.log; then
        $DEC -b ${ENCDIR}/0847_QP24.bin --DumpBasename=${DUMPDIR}/0847_QP24 $OPTDEC  > ${DECDIR}/0847_QP24.log
        echo "[INFO] 0847_QP24 decoded"
      else
        echo "[INFO] 0847_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP24 already decoded";
 fi
fi

if (( $1 == 463 )); then
 if [ ! -f ${ENCDIR}/0847_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP27.bin $OPTENC > ${ENCDIR}/0847_QP27.log
    echo "[INFO] 0847_QP27 encoded"
    rm -f ${DECDIR}/0847_QP27.log; # force decode
 else
    echo "[CACHED] 0847_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP27.log ]; then
    if [ -f ${ENCDIR}/0847_QP27.bin -a -f ${ENCDIR}/0847_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP27.log; then
        $DEC -b ${ENCDIR}/0847_QP27.bin --DumpBasename=${DUMPDIR}/0847_QP27 $OPTDEC  > ${DECDIR}/0847_QP27.log
        echo "[INFO] 0847_QP27 decoded"
      else
        echo "[INFO] 0847_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP27 already decoded";
 fi
fi

if (( $1 == 464 )); then
 if [ ! -f ${ENCDIR}/0847_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP29.bin $OPTENC > ${ENCDIR}/0847_QP29.log
    echo "[INFO] 0847_QP29 encoded"
    rm -f ${DECDIR}/0847_QP29.log; # force decode
 else
    echo "[CACHED] 0847_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP29.log ]; then
    if [ -f ${ENCDIR}/0847_QP29.bin -a -f ${ENCDIR}/0847_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP29.log; then
        $DEC -b ${ENCDIR}/0847_QP29.bin --DumpBasename=${DUMPDIR}/0847_QP29 $OPTDEC  > ${DECDIR}/0847_QP29.log
        echo "[INFO] 0847_QP29 decoded"
      else
        echo "[INFO] 0847_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP29 already decoded";
 fi
fi

if (( $1 == 465 )); then
 if [ ! -f ${ENCDIR}/0847_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP32.bin $OPTENC > ${ENCDIR}/0847_QP32.log
    echo "[INFO] 0847_QP32 encoded"
    rm -f ${DECDIR}/0847_QP32.log; # force decode
 else
    echo "[CACHED] 0847_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP32.log ]; then
    if [ -f ${ENCDIR}/0847_QP32.bin -a -f ${ENCDIR}/0847_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP32.log; then
        $DEC -b ${ENCDIR}/0847_QP32.bin --DumpBasename=${DUMPDIR}/0847_QP32 $OPTDEC  > ${DECDIR}/0847_QP32.log
        echo "[INFO] 0847_QP32 decoded"
      else
        echo "[INFO] 0847_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP32 already decoded";
 fi
fi

if (( $1 == 466 )); then
 if [ ! -f ${ENCDIR}/0847_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP34.bin $OPTENC > ${ENCDIR}/0847_QP34.log
    echo "[INFO] 0847_QP34 encoded"
    rm -f ${DECDIR}/0847_QP34.log; # force decode
 else
    echo "[CACHED] 0847_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP34.log ]; then
    if [ -f ${ENCDIR}/0847_QP34.bin -a -f ${ENCDIR}/0847_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP34.log; then
        $DEC -b ${ENCDIR}/0847_QP34.bin --DumpBasename=${DUMPDIR}/0847_QP34 $OPTDEC  > ${DECDIR}/0847_QP34.log
        echo "[INFO] 0847_QP34 decoded"
      else
        echo "[INFO] 0847_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP34 already decoded";
 fi
fi

if (( $1 == 467 )); then
 if [ ! -f ${ENCDIR}/0847_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP37.bin $OPTENC > ${ENCDIR}/0847_QP37.log
    echo "[INFO] 0847_QP37 encoded"
    rm -f ${DECDIR}/0847_QP37.log; # force decode
 else
    echo "[CACHED] 0847_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP37.log ]; then
    if [ -f ${ENCDIR}/0847_QP37.bin -a -f ${ENCDIR}/0847_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP37.log; then
        $DEC -b ${ENCDIR}/0847_QP37.bin --DumpBasename=${DUMPDIR}/0847_QP37 $OPTDEC  > ${DECDIR}/0847_QP37.log
        echo "[INFO] 0847_QP37 decoded"
      else
        echo "[INFO] 0847_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP37 already decoded";
 fi
fi

if (( $1 == 468 )); then
 if [ ! -f ${ENCDIR}/0847_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP39.bin $OPTENC > ${ENCDIR}/0847_QP39.log
    echo "[INFO] 0847_QP39 encoded"
    rm -f ${DECDIR}/0847_QP39.log; # force decode
 else
    echo "[CACHED] 0847_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP39.log ]; then
    if [ -f ${ENCDIR}/0847_QP39.bin -a -f ${ENCDIR}/0847_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP39.log; then
        $DEC -b ${ENCDIR}/0847_QP39.bin --DumpBasename=${DUMPDIR}/0847_QP39 $OPTDEC  > ${DECDIR}/0847_QP39.log
        echo "[INFO] 0847_QP39 decoded"
      else
        echo "[INFO] 0847_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP39 already decoded";
 fi
fi

if (( $1 == 469 )); then
 if [ ! -f ${ENCDIR}/0847_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0847.cfg -i ${YUVDIR}/0847.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0847_QP42.bin $OPTENC > ${ENCDIR}/0847_QP42.log
    echo "[INFO] 0847_QP42 encoded"
    rm -f ${DECDIR}/0847_QP42.log; # force decode
 else
    echo "[CACHED] 0847_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0847_QP42.log ]; then
    if [ -f ${ENCDIR}/0847_QP42.bin -a -f ${ENCDIR}/0847_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0847_QP42.log; then
        $DEC -b ${ENCDIR}/0847_QP42.bin --DumpBasename=${DUMPDIR}/0847_QP42 $OPTDEC  > ${DECDIR}/0847_QP42.log
        echo "[INFO] 0847_QP42 decoded"
      else
        echo "[INFO] 0847_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0847_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0847_QP42 already decoded";
 fi
fi

if (( $1 == 470 )); then
 if [ ! -f ${ENCDIR}/0848_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP19.bin $OPTENC > ${ENCDIR}/0848_QP19.log
    echo "[INFO] 0848_QP19 encoded"
    rm -f ${DECDIR}/0848_QP19.log; # force decode
 else
    echo "[CACHED] 0848_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP19.log ]; then
    if [ -f ${ENCDIR}/0848_QP19.bin -a -f ${ENCDIR}/0848_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP19.log; then
        $DEC -b ${ENCDIR}/0848_QP19.bin --DumpBasename=${DUMPDIR}/0848_QP19 $OPTDEC  > ${DECDIR}/0848_QP19.log
        echo "[INFO] 0848_QP19 decoded"
      else
        echo "[INFO] 0848_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP19 already decoded";
 fi
fi

if (( $1 == 471 )); then
 if [ ! -f ${ENCDIR}/0848_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP22.bin $OPTENC > ${ENCDIR}/0848_QP22.log
    echo "[INFO] 0848_QP22 encoded"
    rm -f ${DECDIR}/0848_QP22.log; # force decode
 else
    echo "[CACHED] 0848_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP22.log ]; then
    if [ -f ${ENCDIR}/0848_QP22.bin -a -f ${ENCDIR}/0848_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP22.log; then
        $DEC -b ${ENCDIR}/0848_QP22.bin --DumpBasename=${DUMPDIR}/0848_QP22 $OPTDEC  > ${DECDIR}/0848_QP22.log
        echo "[INFO] 0848_QP22 decoded"
      else
        echo "[INFO] 0848_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP22 already decoded";
 fi
fi

if (( $1 == 472 )); then
 if [ ! -f ${ENCDIR}/0848_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP24.bin $OPTENC > ${ENCDIR}/0848_QP24.log
    echo "[INFO] 0848_QP24 encoded"
    rm -f ${DECDIR}/0848_QP24.log; # force decode
 else
    echo "[CACHED] 0848_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP24.log ]; then
    if [ -f ${ENCDIR}/0848_QP24.bin -a -f ${ENCDIR}/0848_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP24.log; then
        $DEC -b ${ENCDIR}/0848_QP24.bin --DumpBasename=${DUMPDIR}/0848_QP24 $OPTDEC  > ${DECDIR}/0848_QP24.log
        echo "[INFO] 0848_QP24 decoded"
      else
        echo "[INFO] 0848_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP24 already decoded";
 fi
fi

if (( $1 == 473 )); then
 if [ ! -f ${ENCDIR}/0848_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP27.bin $OPTENC > ${ENCDIR}/0848_QP27.log
    echo "[INFO] 0848_QP27 encoded"
    rm -f ${DECDIR}/0848_QP27.log; # force decode
 else
    echo "[CACHED] 0848_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP27.log ]; then
    if [ -f ${ENCDIR}/0848_QP27.bin -a -f ${ENCDIR}/0848_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP27.log; then
        $DEC -b ${ENCDIR}/0848_QP27.bin --DumpBasename=${DUMPDIR}/0848_QP27 $OPTDEC  > ${DECDIR}/0848_QP27.log
        echo "[INFO] 0848_QP27 decoded"
      else
        echo "[INFO] 0848_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP27 already decoded";
 fi
fi

if (( $1 == 474 )); then
 if [ ! -f ${ENCDIR}/0848_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP29.bin $OPTENC > ${ENCDIR}/0848_QP29.log
    echo "[INFO] 0848_QP29 encoded"
    rm -f ${DECDIR}/0848_QP29.log; # force decode
 else
    echo "[CACHED] 0848_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP29.log ]; then
    if [ -f ${ENCDIR}/0848_QP29.bin -a -f ${ENCDIR}/0848_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP29.log; then
        $DEC -b ${ENCDIR}/0848_QP29.bin --DumpBasename=${DUMPDIR}/0848_QP29 $OPTDEC  > ${DECDIR}/0848_QP29.log
        echo "[INFO] 0848_QP29 decoded"
      else
        echo "[INFO] 0848_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP29 already decoded";
 fi
fi

if (( $1 == 475 )); then
 if [ ! -f ${ENCDIR}/0848_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP32.bin $OPTENC > ${ENCDIR}/0848_QP32.log
    echo "[INFO] 0848_QP32 encoded"
    rm -f ${DECDIR}/0848_QP32.log; # force decode
 else
    echo "[CACHED] 0848_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP32.log ]; then
    if [ -f ${ENCDIR}/0848_QP32.bin -a -f ${ENCDIR}/0848_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP32.log; then
        $DEC -b ${ENCDIR}/0848_QP32.bin --DumpBasename=${DUMPDIR}/0848_QP32 $OPTDEC  > ${DECDIR}/0848_QP32.log
        echo "[INFO] 0848_QP32 decoded"
      else
        echo "[INFO] 0848_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP32 already decoded";
 fi
fi

if (( $1 == 476 )); then
 if [ ! -f ${ENCDIR}/0848_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP34.bin $OPTENC > ${ENCDIR}/0848_QP34.log
    echo "[INFO] 0848_QP34 encoded"
    rm -f ${DECDIR}/0848_QP34.log; # force decode
 else
    echo "[CACHED] 0848_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP34.log ]; then
    if [ -f ${ENCDIR}/0848_QP34.bin -a -f ${ENCDIR}/0848_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP34.log; then
        $DEC -b ${ENCDIR}/0848_QP34.bin --DumpBasename=${DUMPDIR}/0848_QP34 $OPTDEC  > ${DECDIR}/0848_QP34.log
        echo "[INFO] 0848_QP34 decoded"
      else
        echo "[INFO] 0848_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP34 already decoded";
 fi
fi

if (( $1 == 477 )); then
 if [ ! -f ${ENCDIR}/0848_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP37.bin $OPTENC > ${ENCDIR}/0848_QP37.log
    echo "[INFO] 0848_QP37 encoded"
    rm -f ${DECDIR}/0848_QP37.log; # force decode
 else
    echo "[CACHED] 0848_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP37.log ]; then
    if [ -f ${ENCDIR}/0848_QP37.bin -a -f ${ENCDIR}/0848_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP37.log; then
        $DEC -b ${ENCDIR}/0848_QP37.bin --DumpBasename=${DUMPDIR}/0848_QP37 $OPTDEC  > ${DECDIR}/0848_QP37.log
        echo "[INFO] 0848_QP37 decoded"
      else
        echo "[INFO] 0848_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP37 already decoded";
 fi
fi

if (( $1 == 478 )); then
 if [ ! -f ${ENCDIR}/0848_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP39.bin $OPTENC > ${ENCDIR}/0848_QP39.log
    echo "[INFO] 0848_QP39 encoded"
    rm -f ${DECDIR}/0848_QP39.log; # force decode
 else
    echo "[CACHED] 0848_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP39.log ]; then
    if [ -f ${ENCDIR}/0848_QP39.bin -a -f ${ENCDIR}/0848_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP39.log; then
        $DEC -b ${ENCDIR}/0848_QP39.bin --DumpBasename=${DUMPDIR}/0848_QP39 $OPTDEC  > ${DECDIR}/0848_QP39.log
        echo "[INFO] 0848_QP39 decoded"
      else
        echo "[INFO] 0848_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP39 already decoded";
 fi
fi

if (( $1 == 479 )); then
 if [ ! -f ${ENCDIR}/0848_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0848.cfg -i ${YUVDIR}/0848.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0848_QP42.bin $OPTENC > ${ENCDIR}/0848_QP42.log
    echo "[INFO] 0848_QP42 encoded"
    rm -f ${DECDIR}/0848_QP42.log; # force decode
 else
    echo "[CACHED] 0848_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0848_QP42.log ]; then
    if [ -f ${ENCDIR}/0848_QP42.bin -a -f ${ENCDIR}/0848_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0848_QP42.log; then
        $DEC -b ${ENCDIR}/0848_QP42.bin --DumpBasename=${DUMPDIR}/0848_QP42 $OPTDEC  > ${DECDIR}/0848_QP42.log
        echo "[INFO] 0848_QP42 decoded"
      else
        echo "[INFO] 0848_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0848_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0848_QP42 already decoded";
 fi
fi

if (( $1 == 480 )); then
 if [ ! -f ${ENCDIR}/0849_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP19.bin $OPTENC > ${ENCDIR}/0849_QP19.log
    echo "[INFO] 0849_QP19 encoded"
    rm -f ${DECDIR}/0849_QP19.log; # force decode
 else
    echo "[CACHED] 0849_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP19.log ]; then
    if [ -f ${ENCDIR}/0849_QP19.bin -a -f ${ENCDIR}/0849_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP19.log; then
        $DEC -b ${ENCDIR}/0849_QP19.bin --DumpBasename=${DUMPDIR}/0849_QP19 $OPTDEC  > ${DECDIR}/0849_QP19.log
        echo "[INFO] 0849_QP19 decoded"
      else
        echo "[INFO] 0849_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP19 already decoded";
 fi
fi

if (( $1 == 481 )); then
 if [ ! -f ${ENCDIR}/0849_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP22.bin $OPTENC > ${ENCDIR}/0849_QP22.log
    echo "[INFO] 0849_QP22 encoded"
    rm -f ${DECDIR}/0849_QP22.log; # force decode
 else
    echo "[CACHED] 0849_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP22.log ]; then
    if [ -f ${ENCDIR}/0849_QP22.bin -a -f ${ENCDIR}/0849_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP22.log; then
        $DEC -b ${ENCDIR}/0849_QP22.bin --DumpBasename=${DUMPDIR}/0849_QP22 $OPTDEC  > ${DECDIR}/0849_QP22.log
        echo "[INFO] 0849_QP22 decoded"
      else
        echo "[INFO] 0849_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP22 already decoded";
 fi
fi

if (( $1 == 482 )); then
 if [ ! -f ${ENCDIR}/0849_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP24.bin $OPTENC > ${ENCDIR}/0849_QP24.log
    echo "[INFO] 0849_QP24 encoded"
    rm -f ${DECDIR}/0849_QP24.log; # force decode
 else
    echo "[CACHED] 0849_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP24.log ]; then
    if [ -f ${ENCDIR}/0849_QP24.bin -a -f ${ENCDIR}/0849_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP24.log; then
        $DEC -b ${ENCDIR}/0849_QP24.bin --DumpBasename=${DUMPDIR}/0849_QP24 $OPTDEC  > ${DECDIR}/0849_QP24.log
        echo "[INFO] 0849_QP24 decoded"
      else
        echo "[INFO] 0849_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP24 already decoded";
 fi
fi

if (( $1 == 483 )); then
 if [ ! -f ${ENCDIR}/0849_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP27.bin $OPTENC > ${ENCDIR}/0849_QP27.log
    echo "[INFO] 0849_QP27 encoded"
    rm -f ${DECDIR}/0849_QP27.log; # force decode
 else
    echo "[CACHED] 0849_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP27.log ]; then
    if [ -f ${ENCDIR}/0849_QP27.bin -a -f ${ENCDIR}/0849_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP27.log; then
        $DEC -b ${ENCDIR}/0849_QP27.bin --DumpBasename=${DUMPDIR}/0849_QP27 $OPTDEC  > ${DECDIR}/0849_QP27.log
        echo "[INFO] 0849_QP27 decoded"
      else
        echo "[INFO] 0849_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP27 already decoded";
 fi
fi

if (( $1 == 484 )); then
 if [ ! -f ${ENCDIR}/0849_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP29.bin $OPTENC > ${ENCDIR}/0849_QP29.log
    echo "[INFO] 0849_QP29 encoded"
    rm -f ${DECDIR}/0849_QP29.log; # force decode
 else
    echo "[CACHED] 0849_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP29.log ]; then
    if [ -f ${ENCDIR}/0849_QP29.bin -a -f ${ENCDIR}/0849_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP29.log; then
        $DEC -b ${ENCDIR}/0849_QP29.bin --DumpBasename=${DUMPDIR}/0849_QP29 $OPTDEC  > ${DECDIR}/0849_QP29.log
        echo "[INFO] 0849_QP29 decoded"
      else
        echo "[INFO] 0849_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP29 already decoded";
 fi
fi

if (( $1 == 485 )); then
 if [ ! -f ${ENCDIR}/0849_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP32.bin $OPTENC > ${ENCDIR}/0849_QP32.log
    echo "[INFO] 0849_QP32 encoded"
    rm -f ${DECDIR}/0849_QP32.log; # force decode
 else
    echo "[CACHED] 0849_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP32.log ]; then
    if [ -f ${ENCDIR}/0849_QP32.bin -a -f ${ENCDIR}/0849_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP32.log; then
        $DEC -b ${ENCDIR}/0849_QP32.bin --DumpBasename=${DUMPDIR}/0849_QP32 $OPTDEC  > ${DECDIR}/0849_QP32.log
        echo "[INFO] 0849_QP32 decoded"
      else
        echo "[INFO] 0849_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP32 already decoded";
 fi
fi

if (( $1 == 486 )); then
 if [ ! -f ${ENCDIR}/0849_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP34.bin $OPTENC > ${ENCDIR}/0849_QP34.log
    echo "[INFO] 0849_QP34 encoded"
    rm -f ${DECDIR}/0849_QP34.log; # force decode
 else
    echo "[CACHED] 0849_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP34.log ]; then
    if [ -f ${ENCDIR}/0849_QP34.bin -a -f ${ENCDIR}/0849_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP34.log; then
        $DEC -b ${ENCDIR}/0849_QP34.bin --DumpBasename=${DUMPDIR}/0849_QP34 $OPTDEC  > ${DECDIR}/0849_QP34.log
        echo "[INFO] 0849_QP34 decoded"
      else
        echo "[INFO] 0849_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP34 already decoded";
 fi
fi

if (( $1 == 487 )); then
 if [ ! -f ${ENCDIR}/0849_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP37.bin $OPTENC > ${ENCDIR}/0849_QP37.log
    echo "[INFO] 0849_QP37 encoded"
    rm -f ${DECDIR}/0849_QP37.log; # force decode
 else
    echo "[CACHED] 0849_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP37.log ]; then
    if [ -f ${ENCDIR}/0849_QP37.bin -a -f ${ENCDIR}/0849_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP37.log; then
        $DEC -b ${ENCDIR}/0849_QP37.bin --DumpBasename=${DUMPDIR}/0849_QP37 $OPTDEC  > ${DECDIR}/0849_QP37.log
        echo "[INFO] 0849_QP37 decoded"
      else
        echo "[INFO] 0849_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP37 already decoded";
 fi
fi

if (( $1 == 488 )); then
 if [ ! -f ${ENCDIR}/0849_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP39.bin $OPTENC > ${ENCDIR}/0849_QP39.log
    echo "[INFO] 0849_QP39 encoded"
    rm -f ${DECDIR}/0849_QP39.log; # force decode
 else
    echo "[CACHED] 0849_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP39.log ]; then
    if [ -f ${ENCDIR}/0849_QP39.bin -a -f ${ENCDIR}/0849_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP39.log; then
        $DEC -b ${ENCDIR}/0849_QP39.bin --DumpBasename=${DUMPDIR}/0849_QP39 $OPTDEC  > ${DECDIR}/0849_QP39.log
        echo "[INFO] 0849_QP39 decoded"
      else
        echo "[INFO] 0849_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP39 already decoded";
 fi
fi

if (( $1 == 489 )); then
 if [ ! -f ${ENCDIR}/0849_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0849.cfg -i ${YUVDIR}/0849.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0849_QP42.bin $OPTENC > ${ENCDIR}/0849_QP42.log
    echo "[INFO] 0849_QP42 encoded"
    rm -f ${DECDIR}/0849_QP42.log; # force decode
 else
    echo "[CACHED] 0849_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0849_QP42.log ]; then
    if [ -f ${ENCDIR}/0849_QP42.bin -a -f ${ENCDIR}/0849_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0849_QP42.log; then
        $DEC -b ${ENCDIR}/0849_QP42.bin --DumpBasename=${DUMPDIR}/0849_QP42 $OPTDEC  > ${DECDIR}/0849_QP42.log
        echo "[INFO] 0849_QP42 decoded"
      else
        echo "[INFO] 0849_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0849_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0849_QP42 already decoded";
 fi
fi

if (( $1 == 490 )); then
 if [ ! -f ${ENCDIR}/0850_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP19.bin $OPTENC > ${ENCDIR}/0850_QP19.log
    echo "[INFO] 0850_QP19 encoded"
    rm -f ${DECDIR}/0850_QP19.log; # force decode
 else
    echo "[CACHED] 0850_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP19.log ]; then
    if [ -f ${ENCDIR}/0850_QP19.bin -a -f ${ENCDIR}/0850_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP19.log; then
        $DEC -b ${ENCDIR}/0850_QP19.bin --DumpBasename=${DUMPDIR}/0850_QP19 $OPTDEC  > ${DECDIR}/0850_QP19.log
        echo "[INFO] 0850_QP19 decoded"
      else
        echo "[INFO] 0850_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP19 already decoded";
 fi
fi

if (( $1 == 491 )); then
 if [ ! -f ${ENCDIR}/0850_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP22.bin $OPTENC > ${ENCDIR}/0850_QP22.log
    echo "[INFO] 0850_QP22 encoded"
    rm -f ${DECDIR}/0850_QP22.log; # force decode
 else
    echo "[CACHED] 0850_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP22.log ]; then
    if [ -f ${ENCDIR}/0850_QP22.bin -a -f ${ENCDIR}/0850_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP22.log; then
        $DEC -b ${ENCDIR}/0850_QP22.bin --DumpBasename=${DUMPDIR}/0850_QP22 $OPTDEC  > ${DECDIR}/0850_QP22.log
        echo "[INFO] 0850_QP22 decoded"
      else
        echo "[INFO] 0850_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP22 already decoded";
 fi
fi

if (( $1 == 492 )); then
 if [ ! -f ${ENCDIR}/0850_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP24.bin $OPTENC > ${ENCDIR}/0850_QP24.log
    echo "[INFO] 0850_QP24 encoded"
    rm -f ${DECDIR}/0850_QP24.log; # force decode
 else
    echo "[CACHED] 0850_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP24.log ]; then
    if [ -f ${ENCDIR}/0850_QP24.bin -a -f ${ENCDIR}/0850_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP24.log; then
        $DEC -b ${ENCDIR}/0850_QP24.bin --DumpBasename=${DUMPDIR}/0850_QP24 $OPTDEC  > ${DECDIR}/0850_QP24.log
        echo "[INFO] 0850_QP24 decoded"
      else
        echo "[INFO] 0850_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP24 already decoded";
 fi
fi

if (( $1 == 493 )); then
 if [ ! -f ${ENCDIR}/0850_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP27.bin $OPTENC > ${ENCDIR}/0850_QP27.log
    echo "[INFO] 0850_QP27 encoded"
    rm -f ${DECDIR}/0850_QP27.log; # force decode
 else
    echo "[CACHED] 0850_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP27.log ]; then
    if [ -f ${ENCDIR}/0850_QP27.bin -a -f ${ENCDIR}/0850_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP27.log; then
        $DEC -b ${ENCDIR}/0850_QP27.bin --DumpBasename=${DUMPDIR}/0850_QP27 $OPTDEC  > ${DECDIR}/0850_QP27.log
        echo "[INFO] 0850_QP27 decoded"
      else
        echo "[INFO] 0850_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP27 already decoded";
 fi
fi

if (( $1 == 494 )); then
 if [ ! -f ${ENCDIR}/0850_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP29.bin $OPTENC > ${ENCDIR}/0850_QP29.log
    echo "[INFO] 0850_QP29 encoded"
    rm -f ${DECDIR}/0850_QP29.log; # force decode
 else
    echo "[CACHED] 0850_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP29.log ]; then
    if [ -f ${ENCDIR}/0850_QP29.bin -a -f ${ENCDIR}/0850_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP29.log; then
        $DEC -b ${ENCDIR}/0850_QP29.bin --DumpBasename=${DUMPDIR}/0850_QP29 $OPTDEC  > ${DECDIR}/0850_QP29.log
        echo "[INFO] 0850_QP29 decoded"
      else
        echo "[INFO] 0850_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP29 already decoded";
 fi
fi

if (( $1 == 495 )); then
 if [ ! -f ${ENCDIR}/0850_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP32.bin $OPTENC > ${ENCDIR}/0850_QP32.log
    echo "[INFO] 0850_QP32 encoded"
    rm -f ${DECDIR}/0850_QP32.log; # force decode
 else
    echo "[CACHED] 0850_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP32.log ]; then
    if [ -f ${ENCDIR}/0850_QP32.bin -a -f ${ENCDIR}/0850_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP32.log; then
        $DEC -b ${ENCDIR}/0850_QP32.bin --DumpBasename=${DUMPDIR}/0850_QP32 $OPTDEC  > ${DECDIR}/0850_QP32.log
        echo "[INFO] 0850_QP32 decoded"
      else
        echo "[INFO] 0850_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP32 already decoded";
 fi
fi

if (( $1 == 496 )); then
 if [ ! -f ${ENCDIR}/0850_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP34.bin $OPTENC > ${ENCDIR}/0850_QP34.log
    echo "[INFO] 0850_QP34 encoded"
    rm -f ${DECDIR}/0850_QP34.log; # force decode
 else
    echo "[CACHED] 0850_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP34.log ]; then
    if [ -f ${ENCDIR}/0850_QP34.bin -a -f ${ENCDIR}/0850_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP34.log; then
        $DEC -b ${ENCDIR}/0850_QP34.bin --DumpBasename=${DUMPDIR}/0850_QP34 $OPTDEC  > ${DECDIR}/0850_QP34.log
        echo "[INFO] 0850_QP34 decoded"
      else
        echo "[INFO] 0850_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP34 already decoded";
 fi
fi

if (( $1 == 497 )); then
 if [ ! -f ${ENCDIR}/0850_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP37.bin $OPTENC > ${ENCDIR}/0850_QP37.log
    echo "[INFO] 0850_QP37 encoded"
    rm -f ${DECDIR}/0850_QP37.log; # force decode
 else
    echo "[CACHED] 0850_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP37.log ]; then
    if [ -f ${ENCDIR}/0850_QP37.bin -a -f ${ENCDIR}/0850_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP37.log; then
        $DEC -b ${ENCDIR}/0850_QP37.bin --DumpBasename=${DUMPDIR}/0850_QP37 $OPTDEC  > ${DECDIR}/0850_QP37.log
        echo "[INFO] 0850_QP37 decoded"
      else
        echo "[INFO] 0850_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP37 already decoded";
 fi
fi

if (( $1 == 498 )); then
 if [ ! -f ${ENCDIR}/0850_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP39.bin $OPTENC > ${ENCDIR}/0850_QP39.log
    echo "[INFO] 0850_QP39 encoded"
    rm -f ${DECDIR}/0850_QP39.log; # force decode
 else
    echo "[CACHED] 0850_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP39.log ]; then
    if [ -f ${ENCDIR}/0850_QP39.bin -a -f ${ENCDIR}/0850_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP39.log; then
        $DEC -b ${ENCDIR}/0850_QP39.bin --DumpBasename=${DUMPDIR}/0850_QP39 $OPTDEC  > ${DECDIR}/0850_QP39.log
        echo "[INFO] 0850_QP39 decoded"
      else
        echo "[INFO] 0850_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP39 already decoded";
 fi
fi

if (( $1 == 499 )); then
 if [ ! -f ${ENCDIR}/0850_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0850.cfg -i ${YUVDIR}/0850.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0850_QP42.bin $OPTENC > ${ENCDIR}/0850_QP42.log
    echo "[INFO] 0850_QP42 encoded"
    rm -f ${DECDIR}/0850_QP42.log; # force decode
 else
    echo "[CACHED] 0850_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0850_QP42.log ]; then
    if [ -f ${ENCDIR}/0850_QP42.bin -a -f ${ENCDIR}/0850_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0850_QP42.log; then
        $DEC -b ${ENCDIR}/0850_QP42.bin --DumpBasename=${DUMPDIR}/0850_QP42 $OPTDEC  > ${DECDIR}/0850_QP42.log
        echo "[INFO] 0850_QP42 decoded"
      else
        echo "[INFO] 0850_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0850_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0850_QP42 already decoded";
 fi
fi

if (( $1 == 500 )); then
 if [ ! -f ${ENCDIR}/0851_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP19.bin $OPTENC > ${ENCDIR}/0851_QP19.log
    echo "[INFO] 0851_QP19 encoded"
    rm -f ${DECDIR}/0851_QP19.log; # force decode
 else
    echo "[CACHED] 0851_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP19.log ]; then
    if [ -f ${ENCDIR}/0851_QP19.bin -a -f ${ENCDIR}/0851_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP19.log; then
        $DEC -b ${ENCDIR}/0851_QP19.bin --DumpBasename=${DUMPDIR}/0851_QP19 $OPTDEC  > ${DECDIR}/0851_QP19.log
        echo "[INFO] 0851_QP19 decoded"
      else
        echo "[INFO] 0851_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP19 already decoded";
 fi
fi

if (( $1 == 501 )); then
 if [ ! -f ${ENCDIR}/0851_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP22.bin $OPTENC > ${ENCDIR}/0851_QP22.log
    echo "[INFO] 0851_QP22 encoded"
    rm -f ${DECDIR}/0851_QP22.log; # force decode
 else
    echo "[CACHED] 0851_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP22.log ]; then
    if [ -f ${ENCDIR}/0851_QP22.bin -a -f ${ENCDIR}/0851_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP22.log; then
        $DEC -b ${ENCDIR}/0851_QP22.bin --DumpBasename=${DUMPDIR}/0851_QP22 $OPTDEC  > ${DECDIR}/0851_QP22.log
        echo "[INFO] 0851_QP22 decoded"
      else
        echo "[INFO] 0851_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP22 already decoded";
 fi
fi

if (( $1 == 502 )); then
 if [ ! -f ${ENCDIR}/0851_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP24.bin $OPTENC > ${ENCDIR}/0851_QP24.log
    echo "[INFO] 0851_QP24 encoded"
    rm -f ${DECDIR}/0851_QP24.log; # force decode
 else
    echo "[CACHED] 0851_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP24.log ]; then
    if [ -f ${ENCDIR}/0851_QP24.bin -a -f ${ENCDIR}/0851_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP24.log; then
        $DEC -b ${ENCDIR}/0851_QP24.bin --DumpBasename=${DUMPDIR}/0851_QP24 $OPTDEC  > ${DECDIR}/0851_QP24.log
        echo "[INFO] 0851_QP24 decoded"
      else
        echo "[INFO] 0851_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP24 already decoded";
 fi
fi

if (( $1 == 503 )); then
 if [ ! -f ${ENCDIR}/0851_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP27.bin $OPTENC > ${ENCDIR}/0851_QP27.log
    echo "[INFO] 0851_QP27 encoded"
    rm -f ${DECDIR}/0851_QP27.log; # force decode
 else
    echo "[CACHED] 0851_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP27.log ]; then
    if [ -f ${ENCDIR}/0851_QP27.bin -a -f ${ENCDIR}/0851_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP27.log; then
        $DEC -b ${ENCDIR}/0851_QP27.bin --DumpBasename=${DUMPDIR}/0851_QP27 $OPTDEC  > ${DECDIR}/0851_QP27.log
        echo "[INFO] 0851_QP27 decoded"
      else
        echo "[INFO] 0851_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP27 already decoded";
 fi
fi

if (( $1 == 504 )); then
 if [ ! -f ${ENCDIR}/0851_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP29.bin $OPTENC > ${ENCDIR}/0851_QP29.log
    echo "[INFO] 0851_QP29 encoded"
    rm -f ${DECDIR}/0851_QP29.log; # force decode
 else
    echo "[CACHED] 0851_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP29.log ]; then
    if [ -f ${ENCDIR}/0851_QP29.bin -a -f ${ENCDIR}/0851_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP29.log; then
        $DEC -b ${ENCDIR}/0851_QP29.bin --DumpBasename=${DUMPDIR}/0851_QP29 $OPTDEC  > ${DECDIR}/0851_QP29.log
        echo "[INFO] 0851_QP29 decoded"
      else
        echo "[INFO] 0851_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP29 already decoded";
 fi
fi

if (( $1 == 505 )); then
 if [ ! -f ${ENCDIR}/0851_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP32.bin $OPTENC > ${ENCDIR}/0851_QP32.log
    echo "[INFO] 0851_QP32 encoded"
    rm -f ${DECDIR}/0851_QP32.log; # force decode
 else
    echo "[CACHED] 0851_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP32.log ]; then
    if [ -f ${ENCDIR}/0851_QP32.bin -a -f ${ENCDIR}/0851_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP32.log; then
        $DEC -b ${ENCDIR}/0851_QP32.bin --DumpBasename=${DUMPDIR}/0851_QP32 $OPTDEC  > ${DECDIR}/0851_QP32.log
        echo "[INFO] 0851_QP32 decoded"
      else
        echo "[INFO] 0851_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP32 already decoded";
 fi
fi

if (( $1 == 506 )); then
 if [ ! -f ${ENCDIR}/0851_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP34.bin $OPTENC > ${ENCDIR}/0851_QP34.log
    echo "[INFO] 0851_QP34 encoded"
    rm -f ${DECDIR}/0851_QP34.log; # force decode
 else
    echo "[CACHED] 0851_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP34.log ]; then
    if [ -f ${ENCDIR}/0851_QP34.bin -a -f ${ENCDIR}/0851_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP34.log; then
        $DEC -b ${ENCDIR}/0851_QP34.bin --DumpBasename=${DUMPDIR}/0851_QP34 $OPTDEC  > ${DECDIR}/0851_QP34.log
        echo "[INFO] 0851_QP34 decoded"
      else
        echo "[INFO] 0851_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP34 already decoded";
 fi
fi

if (( $1 == 507 )); then
 if [ ! -f ${ENCDIR}/0851_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP37.bin $OPTENC > ${ENCDIR}/0851_QP37.log
    echo "[INFO] 0851_QP37 encoded"
    rm -f ${DECDIR}/0851_QP37.log; # force decode
 else
    echo "[CACHED] 0851_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP37.log ]; then
    if [ -f ${ENCDIR}/0851_QP37.bin -a -f ${ENCDIR}/0851_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP37.log; then
        $DEC -b ${ENCDIR}/0851_QP37.bin --DumpBasename=${DUMPDIR}/0851_QP37 $OPTDEC  > ${DECDIR}/0851_QP37.log
        echo "[INFO] 0851_QP37 decoded"
      else
        echo "[INFO] 0851_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP37 already decoded";
 fi
fi

if (( $1 == 508 )); then
 if [ ! -f ${ENCDIR}/0851_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP39.bin $OPTENC > ${ENCDIR}/0851_QP39.log
    echo "[INFO] 0851_QP39 encoded"
    rm -f ${DECDIR}/0851_QP39.log; # force decode
 else
    echo "[CACHED] 0851_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP39.log ]; then
    if [ -f ${ENCDIR}/0851_QP39.bin -a -f ${ENCDIR}/0851_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP39.log; then
        $DEC -b ${ENCDIR}/0851_QP39.bin --DumpBasename=${DUMPDIR}/0851_QP39 $OPTDEC  > ${DECDIR}/0851_QP39.log
        echo "[INFO] 0851_QP39 decoded"
      else
        echo "[INFO] 0851_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP39 already decoded";
 fi
fi

if (( $1 == 509 )); then
 if [ ! -f ${ENCDIR}/0851_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0851.cfg -i ${YUVDIR}/0851.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0851_QP42.bin $OPTENC > ${ENCDIR}/0851_QP42.log
    echo "[INFO] 0851_QP42 encoded"
    rm -f ${DECDIR}/0851_QP42.log; # force decode
 else
    echo "[CACHED] 0851_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0851_QP42.log ]; then
    if [ -f ${ENCDIR}/0851_QP42.bin -a -f ${ENCDIR}/0851_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0851_QP42.log; then
        $DEC -b ${ENCDIR}/0851_QP42.bin --DumpBasename=${DUMPDIR}/0851_QP42 $OPTDEC  > ${DECDIR}/0851_QP42.log
        echo "[INFO] 0851_QP42 decoded"
      else
        echo "[INFO] 0851_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0851_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0851_QP42 already decoded";
 fi
fi

if (( $1 == 510 )); then
 if [ ! -f ${ENCDIR}/0852_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP19.bin $OPTENC > ${ENCDIR}/0852_QP19.log
    echo "[INFO] 0852_QP19 encoded"
    rm -f ${DECDIR}/0852_QP19.log; # force decode
 else
    echo "[CACHED] 0852_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP19.log ]; then
    if [ -f ${ENCDIR}/0852_QP19.bin -a -f ${ENCDIR}/0852_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP19.log; then
        $DEC -b ${ENCDIR}/0852_QP19.bin --DumpBasename=${DUMPDIR}/0852_QP19 $OPTDEC  > ${DECDIR}/0852_QP19.log
        echo "[INFO] 0852_QP19 decoded"
      else
        echo "[INFO] 0852_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP19 already decoded";
 fi
fi

if (( $1 == 511 )); then
 if [ ! -f ${ENCDIR}/0852_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP22.bin $OPTENC > ${ENCDIR}/0852_QP22.log
    echo "[INFO] 0852_QP22 encoded"
    rm -f ${DECDIR}/0852_QP22.log; # force decode
 else
    echo "[CACHED] 0852_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP22.log ]; then
    if [ -f ${ENCDIR}/0852_QP22.bin -a -f ${ENCDIR}/0852_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP22.log; then
        $DEC -b ${ENCDIR}/0852_QP22.bin --DumpBasename=${DUMPDIR}/0852_QP22 $OPTDEC  > ${DECDIR}/0852_QP22.log
        echo "[INFO] 0852_QP22 decoded"
      else
        echo "[INFO] 0852_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP22 already decoded";
 fi
fi

if (( $1 == 512 )); then
 if [ ! -f ${ENCDIR}/0852_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP24.bin $OPTENC > ${ENCDIR}/0852_QP24.log
    echo "[INFO] 0852_QP24 encoded"
    rm -f ${DECDIR}/0852_QP24.log; # force decode
 else
    echo "[CACHED] 0852_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP24.log ]; then
    if [ -f ${ENCDIR}/0852_QP24.bin -a -f ${ENCDIR}/0852_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP24.log; then
        $DEC -b ${ENCDIR}/0852_QP24.bin --DumpBasename=${DUMPDIR}/0852_QP24 $OPTDEC  > ${DECDIR}/0852_QP24.log
        echo "[INFO] 0852_QP24 decoded"
      else
        echo "[INFO] 0852_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP24 already decoded";
 fi
fi

if (( $1 == 513 )); then
 if [ ! -f ${ENCDIR}/0852_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP27.bin $OPTENC > ${ENCDIR}/0852_QP27.log
    echo "[INFO] 0852_QP27 encoded"
    rm -f ${DECDIR}/0852_QP27.log; # force decode
 else
    echo "[CACHED] 0852_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP27.log ]; then
    if [ -f ${ENCDIR}/0852_QP27.bin -a -f ${ENCDIR}/0852_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP27.log; then
        $DEC -b ${ENCDIR}/0852_QP27.bin --DumpBasename=${DUMPDIR}/0852_QP27 $OPTDEC  > ${DECDIR}/0852_QP27.log
        echo "[INFO] 0852_QP27 decoded"
      else
        echo "[INFO] 0852_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP27 already decoded";
 fi
fi

if (( $1 == 514 )); then
 if [ ! -f ${ENCDIR}/0852_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP29.bin $OPTENC > ${ENCDIR}/0852_QP29.log
    echo "[INFO] 0852_QP29 encoded"
    rm -f ${DECDIR}/0852_QP29.log; # force decode
 else
    echo "[CACHED] 0852_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP29.log ]; then
    if [ -f ${ENCDIR}/0852_QP29.bin -a -f ${ENCDIR}/0852_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP29.log; then
        $DEC -b ${ENCDIR}/0852_QP29.bin --DumpBasename=${DUMPDIR}/0852_QP29 $OPTDEC  > ${DECDIR}/0852_QP29.log
        echo "[INFO] 0852_QP29 decoded"
      else
        echo "[INFO] 0852_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP29 already decoded";
 fi
fi

if (( $1 == 515 )); then
 if [ ! -f ${ENCDIR}/0852_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP32.bin $OPTENC > ${ENCDIR}/0852_QP32.log
    echo "[INFO] 0852_QP32 encoded"
    rm -f ${DECDIR}/0852_QP32.log; # force decode
 else
    echo "[CACHED] 0852_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP32.log ]; then
    if [ -f ${ENCDIR}/0852_QP32.bin -a -f ${ENCDIR}/0852_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP32.log; then
        $DEC -b ${ENCDIR}/0852_QP32.bin --DumpBasename=${DUMPDIR}/0852_QP32 $OPTDEC  > ${DECDIR}/0852_QP32.log
        echo "[INFO] 0852_QP32 decoded"
      else
        echo "[INFO] 0852_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP32 already decoded";
 fi
fi

if (( $1 == 516 )); then
 if [ ! -f ${ENCDIR}/0852_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP34.bin $OPTENC > ${ENCDIR}/0852_QP34.log
    echo "[INFO] 0852_QP34 encoded"
    rm -f ${DECDIR}/0852_QP34.log; # force decode
 else
    echo "[CACHED] 0852_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP34.log ]; then
    if [ -f ${ENCDIR}/0852_QP34.bin -a -f ${ENCDIR}/0852_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP34.log; then
        $DEC -b ${ENCDIR}/0852_QP34.bin --DumpBasename=${DUMPDIR}/0852_QP34 $OPTDEC  > ${DECDIR}/0852_QP34.log
        echo "[INFO] 0852_QP34 decoded"
      else
        echo "[INFO] 0852_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP34 already decoded";
 fi
fi

if (( $1 == 517 )); then
 if [ ! -f ${ENCDIR}/0852_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP37.bin $OPTENC > ${ENCDIR}/0852_QP37.log
    echo "[INFO] 0852_QP37 encoded"
    rm -f ${DECDIR}/0852_QP37.log; # force decode
 else
    echo "[CACHED] 0852_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP37.log ]; then
    if [ -f ${ENCDIR}/0852_QP37.bin -a -f ${ENCDIR}/0852_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP37.log; then
        $DEC -b ${ENCDIR}/0852_QP37.bin --DumpBasename=${DUMPDIR}/0852_QP37 $OPTDEC  > ${DECDIR}/0852_QP37.log
        echo "[INFO] 0852_QP37 decoded"
      else
        echo "[INFO] 0852_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP37 already decoded";
 fi
fi

if (( $1 == 518 )); then
 if [ ! -f ${ENCDIR}/0852_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP39.bin $OPTENC > ${ENCDIR}/0852_QP39.log
    echo "[INFO] 0852_QP39 encoded"
    rm -f ${DECDIR}/0852_QP39.log; # force decode
 else
    echo "[CACHED] 0852_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP39.log ]; then
    if [ -f ${ENCDIR}/0852_QP39.bin -a -f ${ENCDIR}/0852_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP39.log; then
        $DEC -b ${ENCDIR}/0852_QP39.bin --DumpBasename=${DUMPDIR}/0852_QP39 $OPTDEC  > ${DECDIR}/0852_QP39.log
        echo "[INFO] 0852_QP39 decoded"
      else
        echo "[INFO] 0852_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP39 already decoded";
 fi
fi

if (( $1 == 519 )); then
 if [ ! -f ${ENCDIR}/0852_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0852.cfg -i ${YUVDIR}/0852.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0852_QP42.bin $OPTENC > ${ENCDIR}/0852_QP42.log
    echo "[INFO] 0852_QP42 encoded"
    rm -f ${DECDIR}/0852_QP42.log; # force decode
 else
    echo "[CACHED] 0852_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0852_QP42.log ]; then
    if [ -f ${ENCDIR}/0852_QP42.bin -a -f ${ENCDIR}/0852_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0852_QP42.log; then
        $DEC -b ${ENCDIR}/0852_QP42.bin --DumpBasename=${DUMPDIR}/0852_QP42 $OPTDEC  > ${DECDIR}/0852_QP42.log
        echo "[INFO] 0852_QP42 decoded"
      else
        echo "[INFO] 0852_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0852_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0852_QP42 already decoded";
 fi
fi

if (( $1 == 520 )); then
 if [ ! -f ${ENCDIR}/0853_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP19.bin $OPTENC > ${ENCDIR}/0853_QP19.log
    echo "[INFO] 0853_QP19 encoded"
    rm -f ${DECDIR}/0853_QP19.log; # force decode
 else
    echo "[CACHED] 0853_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP19.log ]; then
    if [ -f ${ENCDIR}/0853_QP19.bin -a -f ${ENCDIR}/0853_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP19.log; then
        $DEC -b ${ENCDIR}/0853_QP19.bin --DumpBasename=${DUMPDIR}/0853_QP19 $OPTDEC  > ${DECDIR}/0853_QP19.log
        echo "[INFO] 0853_QP19 decoded"
      else
        echo "[INFO] 0853_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP19 already decoded";
 fi
fi

if (( $1 == 521 )); then
 if [ ! -f ${ENCDIR}/0853_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP22.bin $OPTENC > ${ENCDIR}/0853_QP22.log
    echo "[INFO] 0853_QP22 encoded"
    rm -f ${DECDIR}/0853_QP22.log; # force decode
 else
    echo "[CACHED] 0853_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP22.log ]; then
    if [ -f ${ENCDIR}/0853_QP22.bin -a -f ${ENCDIR}/0853_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP22.log; then
        $DEC -b ${ENCDIR}/0853_QP22.bin --DumpBasename=${DUMPDIR}/0853_QP22 $OPTDEC  > ${DECDIR}/0853_QP22.log
        echo "[INFO] 0853_QP22 decoded"
      else
        echo "[INFO] 0853_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP22 already decoded";
 fi
fi

if (( $1 == 522 )); then
 if [ ! -f ${ENCDIR}/0853_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP24.bin $OPTENC > ${ENCDIR}/0853_QP24.log
    echo "[INFO] 0853_QP24 encoded"
    rm -f ${DECDIR}/0853_QP24.log; # force decode
 else
    echo "[CACHED] 0853_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP24.log ]; then
    if [ -f ${ENCDIR}/0853_QP24.bin -a -f ${ENCDIR}/0853_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP24.log; then
        $DEC -b ${ENCDIR}/0853_QP24.bin --DumpBasename=${DUMPDIR}/0853_QP24 $OPTDEC  > ${DECDIR}/0853_QP24.log
        echo "[INFO] 0853_QP24 decoded"
      else
        echo "[INFO] 0853_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP24 already decoded";
 fi
fi

if (( $1 == 523 )); then
 if [ ! -f ${ENCDIR}/0853_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP27.bin $OPTENC > ${ENCDIR}/0853_QP27.log
    echo "[INFO] 0853_QP27 encoded"
    rm -f ${DECDIR}/0853_QP27.log; # force decode
 else
    echo "[CACHED] 0853_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP27.log ]; then
    if [ -f ${ENCDIR}/0853_QP27.bin -a -f ${ENCDIR}/0853_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP27.log; then
        $DEC -b ${ENCDIR}/0853_QP27.bin --DumpBasename=${DUMPDIR}/0853_QP27 $OPTDEC  > ${DECDIR}/0853_QP27.log
        echo "[INFO] 0853_QP27 decoded"
      else
        echo "[INFO] 0853_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP27 already decoded";
 fi
fi

if (( $1 == 524 )); then
 if [ ! -f ${ENCDIR}/0853_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP29.bin $OPTENC > ${ENCDIR}/0853_QP29.log
    echo "[INFO] 0853_QP29 encoded"
    rm -f ${DECDIR}/0853_QP29.log; # force decode
 else
    echo "[CACHED] 0853_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP29.log ]; then
    if [ -f ${ENCDIR}/0853_QP29.bin -a -f ${ENCDIR}/0853_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP29.log; then
        $DEC -b ${ENCDIR}/0853_QP29.bin --DumpBasename=${DUMPDIR}/0853_QP29 $OPTDEC  > ${DECDIR}/0853_QP29.log
        echo "[INFO] 0853_QP29 decoded"
      else
        echo "[INFO] 0853_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP29 already decoded";
 fi
fi

if (( $1 == 525 )); then
 if [ ! -f ${ENCDIR}/0853_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP32.bin $OPTENC > ${ENCDIR}/0853_QP32.log
    echo "[INFO] 0853_QP32 encoded"
    rm -f ${DECDIR}/0853_QP32.log; # force decode
 else
    echo "[CACHED] 0853_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP32.log ]; then
    if [ -f ${ENCDIR}/0853_QP32.bin -a -f ${ENCDIR}/0853_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP32.log; then
        $DEC -b ${ENCDIR}/0853_QP32.bin --DumpBasename=${DUMPDIR}/0853_QP32 $OPTDEC  > ${DECDIR}/0853_QP32.log
        echo "[INFO] 0853_QP32 decoded"
      else
        echo "[INFO] 0853_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP32 already decoded";
 fi
fi

if (( $1 == 526 )); then
 if [ ! -f ${ENCDIR}/0853_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP34.bin $OPTENC > ${ENCDIR}/0853_QP34.log
    echo "[INFO] 0853_QP34 encoded"
    rm -f ${DECDIR}/0853_QP34.log; # force decode
 else
    echo "[CACHED] 0853_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP34.log ]; then
    if [ -f ${ENCDIR}/0853_QP34.bin -a -f ${ENCDIR}/0853_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP34.log; then
        $DEC -b ${ENCDIR}/0853_QP34.bin --DumpBasename=${DUMPDIR}/0853_QP34 $OPTDEC  > ${DECDIR}/0853_QP34.log
        echo "[INFO] 0853_QP34 decoded"
      else
        echo "[INFO] 0853_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP34 already decoded";
 fi
fi

if (( $1 == 527 )); then
 if [ ! -f ${ENCDIR}/0853_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP37.bin $OPTENC > ${ENCDIR}/0853_QP37.log
    echo "[INFO] 0853_QP37 encoded"
    rm -f ${DECDIR}/0853_QP37.log; # force decode
 else
    echo "[CACHED] 0853_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP37.log ]; then
    if [ -f ${ENCDIR}/0853_QP37.bin -a -f ${ENCDIR}/0853_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP37.log; then
        $DEC -b ${ENCDIR}/0853_QP37.bin --DumpBasename=${DUMPDIR}/0853_QP37 $OPTDEC  > ${DECDIR}/0853_QP37.log
        echo "[INFO] 0853_QP37 decoded"
      else
        echo "[INFO] 0853_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP37 already decoded";
 fi
fi

if (( $1 == 528 )); then
 if [ ! -f ${ENCDIR}/0853_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP39.bin $OPTENC > ${ENCDIR}/0853_QP39.log
    echo "[INFO] 0853_QP39 encoded"
    rm -f ${DECDIR}/0853_QP39.log; # force decode
 else
    echo "[CACHED] 0853_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP39.log ]; then
    if [ -f ${ENCDIR}/0853_QP39.bin -a -f ${ENCDIR}/0853_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP39.log; then
        $DEC -b ${ENCDIR}/0853_QP39.bin --DumpBasename=${DUMPDIR}/0853_QP39 $OPTDEC  > ${DECDIR}/0853_QP39.log
        echo "[INFO] 0853_QP39 decoded"
      else
        echo "[INFO] 0853_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP39 already decoded";
 fi
fi

if (( $1 == 529 )); then
 if [ ! -f ${ENCDIR}/0853_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0853.cfg -i ${YUVDIR}/0853.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0853_QP42.bin $OPTENC > ${ENCDIR}/0853_QP42.log
    echo "[INFO] 0853_QP42 encoded"
    rm -f ${DECDIR}/0853_QP42.log; # force decode
 else
    echo "[CACHED] 0853_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0853_QP42.log ]; then
    if [ -f ${ENCDIR}/0853_QP42.bin -a -f ${ENCDIR}/0853_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0853_QP42.log; then
        $DEC -b ${ENCDIR}/0853_QP42.bin --DumpBasename=${DUMPDIR}/0853_QP42 $OPTDEC  > ${DECDIR}/0853_QP42.log
        echo "[INFO] 0853_QP42 decoded"
      else
        echo "[INFO] 0853_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0853_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0853_QP42 already decoded";
 fi
fi

if (( $1 == 530 )); then
 if [ ! -f ${ENCDIR}/0854_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP19.bin $OPTENC > ${ENCDIR}/0854_QP19.log
    echo "[INFO] 0854_QP19 encoded"
    rm -f ${DECDIR}/0854_QP19.log; # force decode
 else
    echo "[CACHED] 0854_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP19.log ]; then
    if [ -f ${ENCDIR}/0854_QP19.bin -a -f ${ENCDIR}/0854_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP19.log; then
        $DEC -b ${ENCDIR}/0854_QP19.bin --DumpBasename=${DUMPDIR}/0854_QP19 $OPTDEC  > ${DECDIR}/0854_QP19.log
        echo "[INFO] 0854_QP19 decoded"
      else
        echo "[INFO] 0854_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP19 already decoded";
 fi
fi

if (( $1 == 531 )); then
 if [ ! -f ${ENCDIR}/0854_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP22.bin $OPTENC > ${ENCDIR}/0854_QP22.log
    echo "[INFO] 0854_QP22 encoded"
    rm -f ${DECDIR}/0854_QP22.log; # force decode
 else
    echo "[CACHED] 0854_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP22.log ]; then
    if [ -f ${ENCDIR}/0854_QP22.bin -a -f ${ENCDIR}/0854_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP22.log; then
        $DEC -b ${ENCDIR}/0854_QP22.bin --DumpBasename=${DUMPDIR}/0854_QP22 $OPTDEC  > ${DECDIR}/0854_QP22.log
        echo "[INFO] 0854_QP22 decoded"
      else
        echo "[INFO] 0854_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP22 already decoded";
 fi
fi

if (( $1 == 532 )); then
 if [ ! -f ${ENCDIR}/0854_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP24.bin $OPTENC > ${ENCDIR}/0854_QP24.log
    echo "[INFO] 0854_QP24 encoded"
    rm -f ${DECDIR}/0854_QP24.log; # force decode
 else
    echo "[CACHED] 0854_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP24.log ]; then
    if [ -f ${ENCDIR}/0854_QP24.bin -a -f ${ENCDIR}/0854_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP24.log; then
        $DEC -b ${ENCDIR}/0854_QP24.bin --DumpBasename=${DUMPDIR}/0854_QP24 $OPTDEC  > ${DECDIR}/0854_QP24.log
        echo "[INFO] 0854_QP24 decoded"
      else
        echo "[INFO] 0854_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP24 already decoded";
 fi
fi

if (( $1 == 533 )); then
 if [ ! -f ${ENCDIR}/0854_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP27.bin $OPTENC > ${ENCDIR}/0854_QP27.log
    echo "[INFO] 0854_QP27 encoded"
    rm -f ${DECDIR}/0854_QP27.log; # force decode
 else
    echo "[CACHED] 0854_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP27.log ]; then
    if [ -f ${ENCDIR}/0854_QP27.bin -a -f ${ENCDIR}/0854_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP27.log; then
        $DEC -b ${ENCDIR}/0854_QP27.bin --DumpBasename=${DUMPDIR}/0854_QP27 $OPTDEC  > ${DECDIR}/0854_QP27.log
        echo "[INFO] 0854_QP27 decoded"
      else
        echo "[INFO] 0854_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP27 already decoded";
 fi
fi

if (( $1 == 534 )); then
 if [ ! -f ${ENCDIR}/0854_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP29.bin $OPTENC > ${ENCDIR}/0854_QP29.log
    echo "[INFO] 0854_QP29 encoded"
    rm -f ${DECDIR}/0854_QP29.log; # force decode
 else
    echo "[CACHED] 0854_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP29.log ]; then
    if [ -f ${ENCDIR}/0854_QP29.bin -a -f ${ENCDIR}/0854_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP29.log; then
        $DEC -b ${ENCDIR}/0854_QP29.bin --DumpBasename=${DUMPDIR}/0854_QP29 $OPTDEC  > ${DECDIR}/0854_QP29.log
        echo "[INFO] 0854_QP29 decoded"
      else
        echo "[INFO] 0854_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP29 already decoded";
 fi
fi

if (( $1 == 535 )); then
 if [ ! -f ${ENCDIR}/0854_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP32.bin $OPTENC > ${ENCDIR}/0854_QP32.log
    echo "[INFO] 0854_QP32 encoded"
    rm -f ${DECDIR}/0854_QP32.log; # force decode
 else
    echo "[CACHED] 0854_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP32.log ]; then
    if [ -f ${ENCDIR}/0854_QP32.bin -a -f ${ENCDIR}/0854_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP32.log; then
        $DEC -b ${ENCDIR}/0854_QP32.bin --DumpBasename=${DUMPDIR}/0854_QP32 $OPTDEC  > ${DECDIR}/0854_QP32.log
        echo "[INFO] 0854_QP32 decoded"
      else
        echo "[INFO] 0854_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP32 already decoded";
 fi
fi

if (( $1 == 536 )); then
 if [ ! -f ${ENCDIR}/0854_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP34.bin $OPTENC > ${ENCDIR}/0854_QP34.log
    echo "[INFO] 0854_QP34 encoded"
    rm -f ${DECDIR}/0854_QP34.log; # force decode
 else
    echo "[CACHED] 0854_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP34.log ]; then
    if [ -f ${ENCDIR}/0854_QP34.bin -a -f ${ENCDIR}/0854_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP34.log; then
        $DEC -b ${ENCDIR}/0854_QP34.bin --DumpBasename=${DUMPDIR}/0854_QP34 $OPTDEC  > ${DECDIR}/0854_QP34.log
        echo "[INFO] 0854_QP34 decoded"
      else
        echo "[INFO] 0854_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP34 already decoded";
 fi
fi

if (( $1 == 537 )); then
 if [ ! -f ${ENCDIR}/0854_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP37.bin $OPTENC > ${ENCDIR}/0854_QP37.log
    echo "[INFO] 0854_QP37 encoded"
    rm -f ${DECDIR}/0854_QP37.log; # force decode
 else
    echo "[CACHED] 0854_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP37.log ]; then
    if [ -f ${ENCDIR}/0854_QP37.bin -a -f ${ENCDIR}/0854_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP37.log; then
        $DEC -b ${ENCDIR}/0854_QP37.bin --DumpBasename=${DUMPDIR}/0854_QP37 $OPTDEC  > ${DECDIR}/0854_QP37.log
        echo "[INFO] 0854_QP37 decoded"
      else
        echo "[INFO] 0854_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP37 already decoded";
 fi
fi

if (( $1 == 538 )); then
 if [ ! -f ${ENCDIR}/0854_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP39.bin $OPTENC > ${ENCDIR}/0854_QP39.log
    echo "[INFO] 0854_QP39 encoded"
    rm -f ${DECDIR}/0854_QP39.log; # force decode
 else
    echo "[CACHED] 0854_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP39.log ]; then
    if [ -f ${ENCDIR}/0854_QP39.bin -a -f ${ENCDIR}/0854_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP39.log; then
        $DEC -b ${ENCDIR}/0854_QP39.bin --DumpBasename=${DUMPDIR}/0854_QP39 $OPTDEC  > ${DECDIR}/0854_QP39.log
        echo "[INFO] 0854_QP39 decoded"
      else
        echo "[INFO] 0854_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP39 already decoded";
 fi
fi

if (( $1 == 539 )); then
 if [ ! -f ${ENCDIR}/0854_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0854.cfg -i ${YUVDIR}/0854.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0854_QP42.bin $OPTENC > ${ENCDIR}/0854_QP42.log
    echo "[INFO] 0854_QP42 encoded"
    rm -f ${DECDIR}/0854_QP42.log; # force decode
 else
    echo "[CACHED] 0854_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0854_QP42.log ]; then
    if [ -f ${ENCDIR}/0854_QP42.bin -a -f ${ENCDIR}/0854_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0854_QP42.log; then
        $DEC -b ${ENCDIR}/0854_QP42.bin --DumpBasename=${DUMPDIR}/0854_QP42 $OPTDEC  > ${DECDIR}/0854_QP42.log
        echo "[INFO] 0854_QP42 decoded"
      else
        echo "[INFO] 0854_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0854_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0854_QP42 already decoded";
 fi
fi

if (( $1 == 540 )); then
 if [ ! -f ${ENCDIR}/0855_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP19.bin $OPTENC > ${ENCDIR}/0855_QP19.log
    echo "[INFO] 0855_QP19 encoded"
    rm -f ${DECDIR}/0855_QP19.log; # force decode
 else
    echo "[CACHED] 0855_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP19.log ]; then
    if [ -f ${ENCDIR}/0855_QP19.bin -a -f ${ENCDIR}/0855_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP19.log; then
        $DEC -b ${ENCDIR}/0855_QP19.bin --DumpBasename=${DUMPDIR}/0855_QP19 $OPTDEC  > ${DECDIR}/0855_QP19.log
        echo "[INFO] 0855_QP19 decoded"
      else
        echo "[INFO] 0855_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP19 already decoded";
 fi
fi

if (( $1 == 541 )); then
 if [ ! -f ${ENCDIR}/0855_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP22.bin $OPTENC > ${ENCDIR}/0855_QP22.log
    echo "[INFO] 0855_QP22 encoded"
    rm -f ${DECDIR}/0855_QP22.log; # force decode
 else
    echo "[CACHED] 0855_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP22.log ]; then
    if [ -f ${ENCDIR}/0855_QP22.bin -a -f ${ENCDIR}/0855_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP22.log; then
        $DEC -b ${ENCDIR}/0855_QP22.bin --DumpBasename=${DUMPDIR}/0855_QP22 $OPTDEC  > ${DECDIR}/0855_QP22.log
        echo "[INFO] 0855_QP22 decoded"
      else
        echo "[INFO] 0855_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP22 already decoded";
 fi
fi

if (( $1 == 542 )); then
 if [ ! -f ${ENCDIR}/0855_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP24.bin $OPTENC > ${ENCDIR}/0855_QP24.log
    echo "[INFO] 0855_QP24 encoded"
    rm -f ${DECDIR}/0855_QP24.log; # force decode
 else
    echo "[CACHED] 0855_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP24.log ]; then
    if [ -f ${ENCDIR}/0855_QP24.bin -a -f ${ENCDIR}/0855_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP24.log; then
        $DEC -b ${ENCDIR}/0855_QP24.bin --DumpBasename=${DUMPDIR}/0855_QP24 $OPTDEC  > ${DECDIR}/0855_QP24.log
        echo "[INFO] 0855_QP24 decoded"
      else
        echo "[INFO] 0855_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP24 already decoded";
 fi
fi

if (( $1 == 543 )); then
 if [ ! -f ${ENCDIR}/0855_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP27.bin $OPTENC > ${ENCDIR}/0855_QP27.log
    echo "[INFO] 0855_QP27 encoded"
    rm -f ${DECDIR}/0855_QP27.log; # force decode
 else
    echo "[CACHED] 0855_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP27.log ]; then
    if [ -f ${ENCDIR}/0855_QP27.bin -a -f ${ENCDIR}/0855_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP27.log; then
        $DEC -b ${ENCDIR}/0855_QP27.bin --DumpBasename=${DUMPDIR}/0855_QP27 $OPTDEC  > ${DECDIR}/0855_QP27.log
        echo "[INFO] 0855_QP27 decoded"
      else
        echo "[INFO] 0855_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP27 already decoded";
 fi
fi

if (( $1 == 544 )); then
 if [ ! -f ${ENCDIR}/0855_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP29.bin $OPTENC > ${ENCDIR}/0855_QP29.log
    echo "[INFO] 0855_QP29 encoded"
    rm -f ${DECDIR}/0855_QP29.log; # force decode
 else
    echo "[CACHED] 0855_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP29.log ]; then
    if [ -f ${ENCDIR}/0855_QP29.bin -a -f ${ENCDIR}/0855_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP29.log; then
        $DEC -b ${ENCDIR}/0855_QP29.bin --DumpBasename=${DUMPDIR}/0855_QP29 $OPTDEC  > ${DECDIR}/0855_QP29.log
        echo "[INFO] 0855_QP29 decoded"
      else
        echo "[INFO] 0855_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP29 already decoded";
 fi
fi

if (( $1 == 545 )); then
 if [ ! -f ${ENCDIR}/0855_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP32.bin $OPTENC > ${ENCDIR}/0855_QP32.log
    echo "[INFO] 0855_QP32 encoded"
    rm -f ${DECDIR}/0855_QP32.log; # force decode
 else
    echo "[CACHED] 0855_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP32.log ]; then
    if [ -f ${ENCDIR}/0855_QP32.bin -a -f ${ENCDIR}/0855_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP32.log; then
        $DEC -b ${ENCDIR}/0855_QP32.bin --DumpBasename=${DUMPDIR}/0855_QP32 $OPTDEC  > ${DECDIR}/0855_QP32.log
        echo "[INFO] 0855_QP32 decoded"
      else
        echo "[INFO] 0855_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP32 already decoded";
 fi
fi

if (( $1 == 546 )); then
 if [ ! -f ${ENCDIR}/0855_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP34.bin $OPTENC > ${ENCDIR}/0855_QP34.log
    echo "[INFO] 0855_QP34 encoded"
    rm -f ${DECDIR}/0855_QP34.log; # force decode
 else
    echo "[CACHED] 0855_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP34.log ]; then
    if [ -f ${ENCDIR}/0855_QP34.bin -a -f ${ENCDIR}/0855_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP34.log; then
        $DEC -b ${ENCDIR}/0855_QP34.bin --DumpBasename=${DUMPDIR}/0855_QP34 $OPTDEC  > ${DECDIR}/0855_QP34.log
        echo "[INFO] 0855_QP34 decoded"
      else
        echo "[INFO] 0855_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP34 already decoded";
 fi
fi

if (( $1 == 547 )); then
 if [ ! -f ${ENCDIR}/0855_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP37.bin $OPTENC > ${ENCDIR}/0855_QP37.log
    echo "[INFO] 0855_QP37 encoded"
    rm -f ${DECDIR}/0855_QP37.log; # force decode
 else
    echo "[CACHED] 0855_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP37.log ]; then
    if [ -f ${ENCDIR}/0855_QP37.bin -a -f ${ENCDIR}/0855_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP37.log; then
        $DEC -b ${ENCDIR}/0855_QP37.bin --DumpBasename=${DUMPDIR}/0855_QP37 $OPTDEC  > ${DECDIR}/0855_QP37.log
        echo "[INFO] 0855_QP37 decoded"
      else
        echo "[INFO] 0855_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP37 already decoded";
 fi
fi

if (( $1 == 548 )); then
 if [ ! -f ${ENCDIR}/0855_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP39.bin $OPTENC > ${ENCDIR}/0855_QP39.log
    echo "[INFO] 0855_QP39 encoded"
    rm -f ${DECDIR}/0855_QP39.log; # force decode
 else
    echo "[CACHED] 0855_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP39.log ]; then
    if [ -f ${ENCDIR}/0855_QP39.bin -a -f ${ENCDIR}/0855_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP39.log; then
        $DEC -b ${ENCDIR}/0855_QP39.bin --DumpBasename=${DUMPDIR}/0855_QP39 $OPTDEC  > ${DECDIR}/0855_QP39.log
        echo "[INFO] 0855_QP39 decoded"
      else
        echo "[INFO] 0855_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP39 already decoded";
 fi
fi

if (( $1 == 549 )); then
 if [ ! -f ${ENCDIR}/0855_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0855.cfg -i ${YUVDIR}/0855.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0855_QP42.bin $OPTENC > ${ENCDIR}/0855_QP42.log
    echo "[INFO] 0855_QP42 encoded"
    rm -f ${DECDIR}/0855_QP42.log; # force decode
 else
    echo "[CACHED] 0855_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0855_QP42.log ]; then
    if [ -f ${ENCDIR}/0855_QP42.bin -a -f ${ENCDIR}/0855_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0855_QP42.log; then
        $DEC -b ${ENCDIR}/0855_QP42.bin --DumpBasename=${DUMPDIR}/0855_QP42 $OPTDEC  > ${DECDIR}/0855_QP42.log
        echo "[INFO] 0855_QP42 decoded"
      else
        echo "[INFO] 0855_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0855_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0855_QP42 already decoded";
 fi
fi

if (( $1 == 550 )); then
 if [ ! -f ${ENCDIR}/0856_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP19.bin $OPTENC > ${ENCDIR}/0856_QP19.log
    echo "[INFO] 0856_QP19 encoded"
    rm -f ${DECDIR}/0856_QP19.log; # force decode
 else
    echo "[CACHED] 0856_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP19.log ]; then
    if [ -f ${ENCDIR}/0856_QP19.bin -a -f ${ENCDIR}/0856_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP19.log; then
        $DEC -b ${ENCDIR}/0856_QP19.bin --DumpBasename=${DUMPDIR}/0856_QP19 $OPTDEC  > ${DECDIR}/0856_QP19.log
        echo "[INFO] 0856_QP19 decoded"
      else
        echo "[INFO] 0856_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP19 already decoded";
 fi
fi

if (( $1 == 551 )); then
 if [ ! -f ${ENCDIR}/0856_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP22.bin $OPTENC > ${ENCDIR}/0856_QP22.log
    echo "[INFO] 0856_QP22 encoded"
    rm -f ${DECDIR}/0856_QP22.log; # force decode
 else
    echo "[CACHED] 0856_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP22.log ]; then
    if [ -f ${ENCDIR}/0856_QP22.bin -a -f ${ENCDIR}/0856_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP22.log; then
        $DEC -b ${ENCDIR}/0856_QP22.bin --DumpBasename=${DUMPDIR}/0856_QP22 $OPTDEC  > ${DECDIR}/0856_QP22.log
        echo "[INFO] 0856_QP22 decoded"
      else
        echo "[INFO] 0856_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP22 already decoded";
 fi
fi

if (( $1 == 552 )); then
 if [ ! -f ${ENCDIR}/0856_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP24.bin $OPTENC > ${ENCDIR}/0856_QP24.log
    echo "[INFO] 0856_QP24 encoded"
    rm -f ${DECDIR}/0856_QP24.log; # force decode
 else
    echo "[CACHED] 0856_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP24.log ]; then
    if [ -f ${ENCDIR}/0856_QP24.bin -a -f ${ENCDIR}/0856_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP24.log; then
        $DEC -b ${ENCDIR}/0856_QP24.bin --DumpBasename=${DUMPDIR}/0856_QP24 $OPTDEC  > ${DECDIR}/0856_QP24.log
        echo "[INFO] 0856_QP24 decoded"
      else
        echo "[INFO] 0856_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP24 already decoded";
 fi
fi

if (( $1 == 553 )); then
 if [ ! -f ${ENCDIR}/0856_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP27.bin $OPTENC > ${ENCDIR}/0856_QP27.log
    echo "[INFO] 0856_QP27 encoded"
    rm -f ${DECDIR}/0856_QP27.log; # force decode
 else
    echo "[CACHED] 0856_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP27.log ]; then
    if [ -f ${ENCDIR}/0856_QP27.bin -a -f ${ENCDIR}/0856_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP27.log; then
        $DEC -b ${ENCDIR}/0856_QP27.bin --DumpBasename=${DUMPDIR}/0856_QP27 $OPTDEC  > ${DECDIR}/0856_QP27.log
        echo "[INFO] 0856_QP27 decoded"
      else
        echo "[INFO] 0856_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP27 already decoded";
 fi
fi

if (( $1 == 554 )); then
 if [ ! -f ${ENCDIR}/0856_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP29.bin $OPTENC > ${ENCDIR}/0856_QP29.log
    echo "[INFO] 0856_QP29 encoded"
    rm -f ${DECDIR}/0856_QP29.log; # force decode
 else
    echo "[CACHED] 0856_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP29.log ]; then
    if [ -f ${ENCDIR}/0856_QP29.bin -a -f ${ENCDIR}/0856_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP29.log; then
        $DEC -b ${ENCDIR}/0856_QP29.bin --DumpBasename=${DUMPDIR}/0856_QP29 $OPTDEC  > ${DECDIR}/0856_QP29.log
        echo "[INFO] 0856_QP29 decoded"
      else
        echo "[INFO] 0856_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP29 already decoded";
 fi
fi

if (( $1 == 555 )); then
 if [ ! -f ${ENCDIR}/0856_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP32.bin $OPTENC > ${ENCDIR}/0856_QP32.log
    echo "[INFO] 0856_QP32 encoded"
    rm -f ${DECDIR}/0856_QP32.log; # force decode
 else
    echo "[CACHED] 0856_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP32.log ]; then
    if [ -f ${ENCDIR}/0856_QP32.bin -a -f ${ENCDIR}/0856_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP32.log; then
        $DEC -b ${ENCDIR}/0856_QP32.bin --DumpBasename=${DUMPDIR}/0856_QP32 $OPTDEC  > ${DECDIR}/0856_QP32.log
        echo "[INFO] 0856_QP32 decoded"
      else
        echo "[INFO] 0856_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP32 already decoded";
 fi
fi

if (( $1 == 556 )); then
 if [ ! -f ${ENCDIR}/0856_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP34.bin $OPTENC > ${ENCDIR}/0856_QP34.log
    echo "[INFO] 0856_QP34 encoded"
    rm -f ${DECDIR}/0856_QP34.log; # force decode
 else
    echo "[CACHED] 0856_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP34.log ]; then
    if [ -f ${ENCDIR}/0856_QP34.bin -a -f ${ENCDIR}/0856_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP34.log; then
        $DEC -b ${ENCDIR}/0856_QP34.bin --DumpBasename=${DUMPDIR}/0856_QP34 $OPTDEC  > ${DECDIR}/0856_QP34.log
        echo "[INFO] 0856_QP34 decoded"
      else
        echo "[INFO] 0856_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP34 already decoded";
 fi
fi

if (( $1 == 557 )); then
 if [ ! -f ${ENCDIR}/0856_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP37.bin $OPTENC > ${ENCDIR}/0856_QP37.log
    echo "[INFO] 0856_QP37 encoded"
    rm -f ${DECDIR}/0856_QP37.log; # force decode
 else
    echo "[CACHED] 0856_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP37.log ]; then
    if [ -f ${ENCDIR}/0856_QP37.bin -a -f ${ENCDIR}/0856_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP37.log; then
        $DEC -b ${ENCDIR}/0856_QP37.bin --DumpBasename=${DUMPDIR}/0856_QP37 $OPTDEC  > ${DECDIR}/0856_QP37.log
        echo "[INFO] 0856_QP37 decoded"
      else
        echo "[INFO] 0856_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP37 already decoded";
 fi
fi

if (( $1 == 558 )); then
 if [ ! -f ${ENCDIR}/0856_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP39.bin $OPTENC > ${ENCDIR}/0856_QP39.log
    echo "[INFO] 0856_QP39 encoded"
    rm -f ${DECDIR}/0856_QP39.log; # force decode
 else
    echo "[CACHED] 0856_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP39.log ]; then
    if [ -f ${ENCDIR}/0856_QP39.bin -a -f ${ENCDIR}/0856_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP39.log; then
        $DEC -b ${ENCDIR}/0856_QP39.bin --DumpBasename=${DUMPDIR}/0856_QP39 $OPTDEC  > ${DECDIR}/0856_QP39.log
        echo "[INFO] 0856_QP39 decoded"
      else
        echo "[INFO] 0856_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP39 already decoded";
 fi
fi

if (( $1 == 559 )); then
 if [ ! -f ${ENCDIR}/0856_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0856.cfg -i ${YUVDIR}/0856.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0856_QP42.bin $OPTENC > ${ENCDIR}/0856_QP42.log
    echo "[INFO] 0856_QP42 encoded"
    rm -f ${DECDIR}/0856_QP42.log; # force decode
 else
    echo "[CACHED] 0856_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0856_QP42.log ]; then
    if [ -f ${ENCDIR}/0856_QP42.bin -a -f ${ENCDIR}/0856_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0856_QP42.log; then
        $DEC -b ${ENCDIR}/0856_QP42.bin --DumpBasename=${DUMPDIR}/0856_QP42 $OPTDEC  > ${DECDIR}/0856_QP42.log
        echo "[INFO] 0856_QP42 decoded"
      else
        echo "[INFO] 0856_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0856_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0856_QP42 already decoded";
 fi
fi

if (( $1 == 560 )); then
 if [ ! -f ${ENCDIR}/0857_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP19.bin $OPTENC > ${ENCDIR}/0857_QP19.log
    echo "[INFO] 0857_QP19 encoded"
    rm -f ${DECDIR}/0857_QP19.log; # force decode
 else
    echo "[CACHED] 0857_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP19.log ]; then
    if [ -f ${ENCDIR}/0857_QP19.bin -a -f ${ENCDIR}/0857_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP19.log; then
        $DEC -b ${ENCDIR}/0857_QP19.bin --DumpBasename=${DUMPDIR}/0857_QP19 $OPTDEC  > ${DECDIR}/0857_QP19.log
        echo "[INFO] 0857_QP19 decoded"
      else
        echo "[INFO] 0857_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP19 already decoded";
 fi
fi

if (( $1 == 561 )); then
 if [ ! -f ${ENCDIR}/0857_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP22.bin $OPTENC > ${ENCDIR}/0857_QP22.log
    echo "[INFO] 0857_QP22 encoded"
    rm -f ${DECDIR}/0857_QP22.log; # force decode
 else
    echo "[CACHED] 0857_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP22.log ]; then
    if [ -f ${ENCDIR}/0857_QP22.bin -a -f ${ENCDIR}/0857_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP22.log; then
        $DEC -b ${ENCDIR}/0857_QP22.bin --DumpBasename=${DUMPDIR}/0857_QP22 $OPTDEC  > ${DECDIR}/0857_QP22.log
        echo "[INFO] 0857_QP22 decoded"
      else
        echo "[INFO] 0857_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP22 already decoded";
 fi
fi

if (( $1 == 562 )); then
 if [ ! -f ${ENCDIR}/0857_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP24.bin $OPTENC > ${ENCDIR}/0857_QP24.log
    echo "[INFO] 0857_QP24 encoded"
    rm -f ${DECDIR}/0857_QP24.log; # force decode
 else
    echo "[CACHED] 0857_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP24.log ]; then
    if [ -f ${ENCDIR}/0857_QP24.bin -a -f ${ENCDIR}/0857_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP24.log; then
        $DEC -b ${ENCDIR}/0857_QP24.bin --DumpBasename=${DUMPDIR}/0857_QP24 $OPTDEC  > ${DECDIR}/0857_QP24.log
        echo "[INFO] 0857_QP24 decoded"
      else
        echo "[INFO] 0857_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP24 already decoded";
 fi
fi

if (( $1 == 563 )); then
 if [ ! -f ${ENCDIR}/0857_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP27.bin $OPTENC > ${ENCDIR}/0857_QP27.log
    echo "[INFO] 0857_QP27 encoded"
    rm -f ${DECDIR}/0857_QP27.log; # force decode
 else
    echo "[CACHED] 0857_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP27.log ]; then
    if [ -f ${ENCDIR}/0857_QP27.bin -a -f ${ENCDIR}/0857_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP27.log; then
        $DEC -b ${ENCDIR}/0857_QP27.bin --DumpBasename=${DUMPDIR}/0857_QP27 $OPTDEC  > ${DECDIR}/0857_QP27.log
        echo "[INFO] 0857_QP27 decoded"
      else
        echo "[INFO] 0857_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP27 already decoded";
 fi
fi

if (( $1 == 564 )); then
 if [ ! -f ${ENCDIR}/0857_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP29.bin $OPTENC > ${ENCDIR}/0857_QP29.log
    echo "[INFO] 0857_QP29 encoded"
    rm -f ${DECDIR}/0857_QP29.log; # force decode
 else
    echo "[CACHED] 0857_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP29.log ]; then
    if [ -f ${ENCDIR}/0857_QP29.bin -a -f ${ENCDIR}/0857_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP29.log; then
        $DEC -b ${ENCDIR}/0857_QP29.bin --DumpBasename=${DUMPDIR}/0857_QP29 $OPTDEC  > ${DECDIR}/0857_QP29.log
        echo "[INFO] 0857_QP29 decoded"
      else
        echo "[INFO] 0857_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP29 already decoded";
 fi
fi

if (( $1 == 565 )); then
 if [ ! -f ${ENCDIR}/0857_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP32.bin $OPTENC > ${ENCDIR}/0857_QP32.log
    echo "[INFO] 0857_QP32 encoded"
    rm -f ${DECDIR}/0857_QP32.log; # force decode
 else
    echo "[CACHED] 0857_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP32.log ]; then
    if [ -f ${ENCDIR}/0857_QP32.bin -a -f ${ENCDIR}/0857_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP32.log; then
        $DEC -b ${ENCDIR}/0857_QP32.bin --DumpBasename=${DUMPDIR}/0857_QP32 $OPTDEC  > ${DECDIR}/0857_QP32.log
        echo "[INFO] 0857_QP32 decoded"
      else
        echo "[INFO] 0857_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP32 already decoded";
 fi
fi

if (( $1 == 566 )); then
 if [ ! -f ${ENCDIR}/0857_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP34.bin $OPTENC > ${ENCDIR}/0857_QP34.log
    echo "[INFO] 0857_QP34 encoded"
    rm -f ${DECDIR}/0857_QP34.log; # force decode
 else
    echo "[CACHED] 0857_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP34.log ]; then
    if [ -f ${ENCDIR}/0857_QP34.bin -a -f ${ENCDIR}/0857_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP34.log; then
        $DEC -b ${ENCDIR}/0857_QP34.bin --DumpBasename=${DUMPDIR}/0857_QP34 $OPTDEC  > ${DECDIR}/0857_QP34.log
        echo "[INFO] 0857_QP34 decoded"
      else
        echo "[INFO] 0857_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP34 already decoded";
 fi
fi

if (( $1 == 567 )); then
 if [ ! -f ${ENCDIR}/0857_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP37.bin $OPTENC > ${ENCDIR}/0857_QP37.log
    echo "[INFO] 0857_QP37 encoded"
    rm -f ${DECDIR}/0857_QP37.log; # force decode
 else
    echo "[CACHED] 0857_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP37.log ]; then
    if [ -f ${ENCDIR}/0857_QP37.bin -a -f ${ENCDIR}/0857_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP37.log; then
        $DEC -b ${ENCDIR}/0857_QP37.bin --DumpBasename=${DUMPDIR}/0857_QP37 $OPTDEC  > ${DECDIR}/0857_QP37.log
        echo "[INFO] 0857_QP37 decoded"
      else
        echo "[INFO] 0857_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP37 already decoded";
 fi
fi

if (( $1 == 568 )); then
 if [ ! -f ${ENCDIR}/0857_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP39.bin $OPTENC > ${ENCDIR}/0857_QP39.log
    echo "[INFO] 0857_QP39 encoded"
    rm -f ${DECDIR}/0857_QP39.log; # force decode
 else
    echo "[CACHED] 0857_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP39.log ]; then
    if [ -f ${ENCDIR}/0857_QP39.bin -a -f ${ENCDIR}/0857_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP39.log; then
        $DEC -b ${ENCDIR}/0857_QP39.bin --DumpBasename=${DUMPDIR}/0857_QP39 $OPTDEC  > ${DECDIR}/0857_QP39.log
        echo "[INFO] 0857_QP39 decoded"
      else
        echo "[INFO] 0857_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP39 already decoded";
 fi
fi

if (( $1 == 569 )); then
 if [ ! -f ${ENCDIR}/0857_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0857.cfg -i ${YUVDIR}/0857.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0857_QP42.bin $OPTENC > ${ENCDIR}/0857_QP42.log
    echo "[INFO] 0857_QP42 encoded"
    rm -f ${DECDIR}/0857_QP42.log; # force decode
 else
    echo "[CACHED] 0857_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0857_QP42.log ]; then
    if [ -f ${ENCDIR}/0857_QP42.bin -a -f ${ENCDIR}/0857_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0857_QP42.log; then
        $DEC -b ${ENCDIR}/0857_QP42.bin --DumpBasename=${DUMPDIR}/0857_QP42 $OPTDEC  > ${DECDIR}/0857_QP42.log
        echo "[INFO] 0857_QP42 decoded"
      else
        echo "[INFO] 0857_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0857_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0857_QP42 already decoded";
 fi
fi

if (( $1 == 570 )); then
 if [ ! -f ${ENCDIR}/0858_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP19.bin $OPTENC > ${ENCDIR}/0858_QP19.log
    echo "[INFO] 0858_QP19 encoded"
    rm -f ${DECDIR}/0858_QP19.log; # force decode
 else
    echo "[CACHED] 0858_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP19.log ]; then
    if [ -f ${ENCDIR}/0858_QP19.bin -a -f ${ENCDIR}/0858_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP19.log; then
        $DEC -b ${ENCDIR}/0858_QP19.bin --DumpBasename=${DUMPDIR}/0858_QP19 $OPTDEC  > ${DECDIR}/0858_QP19.log
        echo "[INFO] 0858_QP19 decoded"
      else
        echo "[INFO] 0858_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP19 already decoded";
 fi
fi

if (( $1 == 571 )); then
 if [ ! -f ${ENCDIR}/0858_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP22.bin $OPTENC > ${ENCDIR}/0858_QP22.log
    echo "[INFO] 0858_QP22 encoded"
    rm -f ${DECDIR}/0858_QP22.log; # force decode
 else
    echo "[CACHED] 0858_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP22.log ]; then
    if [ -f ${ENCDIR}/0858_QP22.bin -a -f ${ENCDIR}/0858_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP22.log; then
        $DEC -b ${ENCDIR}/0858_QP22.bin --DumpBasename=${DUMPDIR}/0858_QP22 $OPTDEC  > ${DECDIR}/0858_QP22.log
        echo "[INFO] 0858_QP22 decoded"
      else
        echo "[INFO] 0858_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP22 already decoded";
 fi
fi

if (( $1 == 572 )); then
 if [ ! -f ${ENCDIR}/0858_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP24.bin $OPTENC > ${ENCDIR}/0858_QP24.log
    echo "[INFO] 0858_QP24 encoded"
    rm -f ${DECDIR}/0858_QP24.log; # force decode
 else
    echo "[CACHED] 0858_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP24.log ]; then
    if [ -f ${ENCDIR}/0858_QP24.bin -a -f ${ENCDIR}/0858_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP24.log; then
        $DEC -b ${ENCDIR}/0858_QP24.bin --DumpBasename=${DUMPDIR}/0858_QP24 $OPTDEC  > ${DECDIR}/0858_QP24.log
        echo "[INFO] 0858_QP24 decoded"
      else
        echo "[INFO] 0858_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP24 already decoded";
 fi
fi

if (( $1 == 573 )); then
 if [ ! -f ${ENCDIR}/0858_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP27.bin $OPTENC > ${ENCDIR}/0858_QP27.log
    echo "[INFO] 0858_QP27 encoded"
    rm -f ${DECDIR}/0858_QP27.log; # force decode
 else
    echo "[CACHED] 0858_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP27.log ]; then
    if [ -f ${ENCDIR}/0858_QP27.bin -a -f ${ENCDIR}/0858_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP27.log; then
        $DEC -b ${ENCDIR}/0858_QP27.bin --DumpBasename=${DUMPDIR}/0858_QP27 $OPTDEC  > ${DECDIR}/0858_QP27.log
        echo "[INFO] 0858_QP27 decoded"
      else
        echo "[INFO] 0858_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP27 already decoded";
 fi
fi

if (( $1 == 574 )); then
 if [ ! -f ${ENCDIR}/0858_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP29.bin $OPTENC > ${ENCDIR}/0858_QP29.log
    echo "[INFO] 0858_QP29 encoded"
    rm -f ${DECDIR}/0858_QP29.log; # force decode
 else
    echo "[CACHED] 0858_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP29.log ]; then
    if [ -f ${ENCDIR}/0858_QP29.bin -a -f ${ENCDIR}/0858_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP29.log; then
        $DEC -b ${ENCDIR}/0858_QP29.bin --DumpBasename=${DUMPDIR}/0858_QP29 $OPTDEC  > ${DECDIR}/0858_QP29.log
        echo "[INFO] 0858_QP29 decoded"
      else
        echo "[INFO] 0858_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP29 already decoded";
 fi
fi

if (( $1 == 575 )); then
 if [ ! -f ${ENCDIR}/0858_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP32.bin $OPTENC > ${ENCDIR}/0858_QP32.log
    echo "[INFO] 0858_QP32 encoded"
    rm -f ${DECDIR}/0858_QP32.log; # force decode
 else
    echo "[CACHED] 0858_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP32.log ]; then
    if [ -f ${ENCDIR}/0858_QP32.bin -a -f ${ENCDIR}/0858_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP32.log; then
        $DEC -b ${ENCDIR}/0858_QP32.bin --DumpBasename=${DUMPDIR}/0858_QP32 $OPTDEC  > ${DECDIR}/0858_QP32.log
        echo "[INFO] 0858_QP32 decoded"
      else
        echo "[INFO] 0858_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP32 already decoded";
 fi
fi

if (( $1 == 576 )); then
 if [ ! -f ${ENCDIR}/0858_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP34.bin $OPTENC > ${ENCDIR}/0858_QP34.log
    echo "[INFO] 0858_QP34 encoded"
    rm -f ${DECDIR}/0858_QP34.log; # force decode
 else
    echo "[CACHED] 0858_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP34.log ]; then
    if [ -f ${ENCDIR}/0858_QP34.bin -a -f ${ENCDIR}/0858_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP34.log; then
        $DEC -b ${ENCDIR}/0858_QP34.bin --DumpBasename=${DUMPDIR}/0858_QP34 $OPTDEC  > ${DECDIR}/0858_QP34.log
        echo "[INFO] 0858_QP34 decoded"
      else
        echo "[INFO] 0858_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP34 already decoded";
 fi
fi

if (( $1 == 577 )); then
 if [ ! -f ${ENCDIR}/0858_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP37.bin $OPTENC > ${ENCDIR}/0858_QP37.log
    echo "[INFO] 0858_QP37 encoded"
    rm -f ${DECDIR}/0858_QP37.log; # force decode
 else
    echo "[CACHED] 0858_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP37.log ]; then
    if [ -f ${ENCDIR}/0858_QP37.bin -a -f ${ENCDIR}/0858_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP37.log; then
        $DEC -b ${ENCDIR}/0858_QP37.bin --DumpBasename=${DUMPDIR}/0858_QP37 $OPTDEC  > ${DECDIR}/0858_QP37.log
        echo "[INFO] 0858_QP37 decoded"
      else
        echo "[INFO] 0858_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP37 already decoded";
 fi
fi

if (( $1 == 578 )); then
 if [ ! -f ${ENCDIR}/0858_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP39.bin $OPTENC > ${ENCDIR}/0858_QP39.log
    echo "[INFO] 0858_QP39 encoded"
    rm -f ${DECDIR}/0858_QP39.log; # force decode
 else
    echo "[CACHED] 0858_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP39.log ]; then
    if [ -f ${ENCDIR}/0858_QP39.bin -a -f ${ENCDIR}/0858_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP39.log; then
        $DEC -b ${ENCDIR}/0858_QP39.bin --DumpBasename=${DUMPDIR}/0858_QP39 $OPTDEC  > ${DECDIR}/0858_QP39.log
        echo "[INFO] 0858_QP39 decoded"
      else
        echo "[INFO] 0858_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP39 already decoded";
 fi
fi

if (( $1 == 579 )); then
 if [ ! -f ${ENCDIR}/0858_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0858.cfg -i ${YUVDIR}/0858.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0858_QP42.bin $OPTENC > ${ENCDIR}/0858_QP42.log
    echo "[INFO] 0858_QP42 encoded"
    rm -f ${DECDIR}/0858_QP42.log; # force decode
 else
    echo "[CACHED] 0858_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0858_QP42.log ]; then
    if [ -f ${ENCDIR}/0858_QP42.bin -a -f ${ENCDIR}/0858_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0858_QP42.log; then
        $DEC -b ${ENCDIR}/0858_QP42.bin --DumpBasename=${DUMPDIR}/0858_QP42 $OPTDEC  > ${DECDIR}/0858_QP42.log
        echo "[INFO] 0858_QP42 decoded"
      else
        echo "[INFO] 0858_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0858_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0858_QP42 already decoded";
 fi
fi

if (( $1 == 580 )); then
 if [ ! -f ${ENCDIR}/0859_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP19.bin $OPTENC > ${ENCDIR}/0859_QP19.log
    echo "[INFO] 0859_QP19 encoded"
    rm -f ${DECDIR}/0859_QP19.log; # force decode
 else
    echo "[CACHED] 0859_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP19.log ]; then
    if [ -f ${ENCDIR}/0859_QP19.bin -a -f ${ENCDIR}/0859_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP19.log; then
        $DEC -b ${ENCDIR}/0859_QP19.bin --DumpBasename=${DUMPDIR}/0859_QP19 $OPTDEC  > ${DECDIR}/0859_QP19.log
        echo "[INFO] 0859_QP19 decoded"
      else
        echo "[INFO] 0859_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP19 already decoded";
 fi
fi

if (( $1 == 581 )); then
 if [ ! -f ${ENCDIR}/0859_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP22.bin $OPTENC > ${ENCDIR}/0859_QP22.log
    echo "[INFO] 0859_QP22 encoded"
    rm -f ${DECDIR}/0859_QP22.log; # force decode
 else
    echo "[CACHED] 0859_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP22.log ]; then
    if [ -f ${ENCDIR}/0859_QP22.bin -a -f ${ENCDIR}/0859_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP22.log; then
        $DEC -b ${ENCDIR}/0859_QP22.bin --DumpBasename=${DUMPDIR}/0859_QP22 $OPTDEC  > ${DECDIR}/0859_QP22.log
        echo "[INFO] 0859_QP22 decoded"
      else
        echo "[INFO] 0859_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP22 already decoded";
 fi
fi

if (( $1 == 582 )); then
 if [ ! -f ${ENCDIR}/0859_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP24.bin $OPTENC > ${ENCDIR}/0859_QP24.log
    echo "[INFO] 0859_QP24 encoded"
    rm -f ${DECDIR}/0859_QP24.log; # force decode
 else
    echo "[CACHED] 0859_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP24.log ]; then
    if [ -f ${ENCDIR}/0859_QP24.bin -a -f ${ENCDIR}/0859_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP24.log; then
        $DEC -b ${ENCDIR}/0859_QP24.bin --DumpBasename=${DUMPDIR}/0859_QP24 $OPTDEC  > ${DECDIR}/0859_QP24.log
        echo "[INFO] 0859_QP24 decoded"
      else
        echo "[INFO] 0859_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP24 already decoded";
 fi
fi

if (( $1 == 583 )); then
 if [ ! -f ${ENCDIR}/0859_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP27.bin $OPTENC > ${ENCDIR}/0859_QP27.log
    echo "[INFO] 0859_QP27 encoded"
    rm -f ${DECDIR}/0859_QP27.log; # force decode
 else
    echo "[CACHED] 0859_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP27.log ]; then
    if [ -f ${ENCDIR}/0859_QP27.bin -a -f ${ENCDIR}/0859_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP27.log; then
        $DEC -b ${ENCDIR}/0859_QP27.bin --DumpBasename=${DUMPDIR}/0859_QP27 $OPTDEC  > ${DECDIR}/0859_QP27.log
        echo "[INFO] 0859_QP27 decoded"
      else
        echo "[INFO] 0859_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP27 already decoded";
 fi
fi

if (( $1 == 584 )); then
 if [ ! -f ${ENCDIR}/0859_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP29.bin $OPTENC > ${ENCDIR}/0859_QP29.log
    echo "[INFO] 0859_QP29 encoded"
    rm -f ${DECDIR}/0859_QP29.log; # force decode
 else
    echo "[CACHED] 0859_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP29.log ]; then
    if [ -f ${ENCDIR}/0859_QP29.bin -a -f ${ENCDIR}/0859_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP29.log; then
        $DEC -b ${ENCDIR}/0859_QP29.bin --DumpBasename=${DUMPDIR}/0859_QP29 $OPTDEC  > ${DECDIR}/0859_QP29.log
        echo "[INFO] 0859_QP29 decoded"
      else
        echo "[INFO] 0859_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP29 already decoded";
 fi
fi

if (( $1 == 585 )); then
 if [ ! -f ${ENCDIR}/0859_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP32.bin $OPTENC > ${ENCDIR}/0859_QP32.log
    echo "[INFO] 0859_QP32 encoded"
    rm -f ${DECDIR}/0859_QP32.log; # force decode
 else
    echo "[CACHED] 0859_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP32.log ]; then
    if [ -f ${ENCDIR}/0859_QP32.bin -a -f ${ENCDIR}/0859_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP32.log; then
        $DEC -b ${ENCDIR}/0859_QP32.bin --DumpBasename=${DUMPDIR}/0859_QP32 $OPTDEC  > ${DECDIR}/0859_QP32.log
        echo "[INFO] 0859_QP32 decoded"
      else
        echo "[INFO] 0859_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP32 already decoded";
 fi
fi

if (( $1 == 586 )); then
 if [ ! -f ${ENCDIR}/0859_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP34.bin $OPTENC > ${ENCDIR}/0859_QP34.log
    echo "[INFO] 0859_QP34 encoded"
    rm -f ${DECDIR}/0859_QP34.log; # force decode
 else
    echo "[CACHED] 0859_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP34.log ]; then
    if [ -f ${ENCDIR}/0859_QP34.bin -a -f ${ENCDIR}/0859_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP34.log; then
        $DEC -b ${ENCDIR}/0859_QP34.bin --DumpBasename=${DUMPDIR}/0859_QP34 $OPTDEC  > ${DECDIR}/0859_QP34.log
        echo "[INFO] 0859_QP34 decoded"
      else
        echo "[INFO] 0859_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP34 already decoded";
 fi
fi

if (( $1 == 587 )); then
 if [ ! -f ${ENCDIR}/0859_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP37.bin $OPTENC > ${ENCDIR}/0859_QP37.log
    echo "[INFO] 0859_QP37 encoded"
    rm -f ${DECDIR}/0859_QP37.log; # force decode
 else
    echo "[CACHED] 0859_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP37.log ]; then
    if [ -f ${ENCDIR}/0859_QP37.bin -a -f ${ENCDIR}/0859_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP37.log; then
        $DEC -b ${ENCDIR}/0859_QP37.bin --DumpBasename=${DUMPDIR}/0859_QP37 $OPTDEC  > ${DECDIR}/0859_QP37.log
        echo "[INFO] 0859_QP37 decoded"
      else
        echo "[INFO] 0859_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP37 already decoded";
 fi
fi

if (( $1 == 588 )); then
 if [ ! -f ${ENCDIR}/0859_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP39.bin $OPTENC > ${ENCDIR}/0859_QP39.log
    echo "[INFO] 0859_QP39 encoded"
    rm -f ${DECDIR}/0859_QP39.log; # force decode
 else
    echo "[CACHED] 0859_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP39.log ]; then
    if [ -f ${ENCDIR}/0859_QP39.bin -a -f ${ENCDIR}/0859_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP39.log; then
        $DEC -b ${ENCDIR}/0859_QP39.bin --DumpBasename=${DUMPDIR}/0859_QP39 $OPTDEC  > ${DECDIR}/0859_QP39.log
        echo "[INFO] 0859_QP39 decoded"
      else
        echo "[INFO] 0859_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP39 already decoded";
 fi
fi

if (( $1 == 589 )); then
 if [ ! -f ${ENCDIR}/0859_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0859.cfg -i ${YUVDIR}/0859.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0859_QP42.bin $OPTENC > ${ENCDIR}/0859_QP42.log
    echo "[INFO] 0859_QP42 encoded"
    rm -f ${DECDIR}/0859_QP42.log; # force decode
 else
    echo "[CACHED] 0859_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0859_QP42.log ]; then
    if [ -f ${ENCDIR}/0859_QP42.bin -a -f ${ENCDIR}/0859_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0859_QP42.log; then
        $DEC -b ${ENCDIR}/0859_QP42.bin --DumpBasename=${DUMPDIR}/0859_QP42 $OPTDEC  > ${DECDIR}/0859_QP42.log
        echo "[INFO] 0859_QP42 decoded"
      else
        echo "[INFO] 0859_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0859_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0859_QP42 already decoded";
 fi
fi

if (( $1 == 590 )); then
 if [ ! -f ${ENCDIR}/0860_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP19.bin $OPTENC > ${ENCDIR}/0860_QP19.log
    echo "[INFO] 0860_QP19 encoded"
    rm -f ${DECDIR}/0860_QP19.log; # force decode
 else
    echo "[CACHED] 0860_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP19.log ]; then
    if [ -f ${ENCDIR}/0860_QP19.bin -a -f ${ENCDIR}/0860_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP19.log; then
        $DEC -b ${ENCDIR}/0860_QP19.bin --DumpBasename=${DUMPDIR}/0860_QP19 $OPTDEC  > ${DECDIR}/0860_QP19.log
        echo "[INFO] 0860_QP19 decoded"
      else
        echo "[INFO] 0860_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP19 already decoded";
 fi
fi

if (( $1 == 591 )); then
 if [ ! -f ${ENCDIR}/0860_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP22.bin $OPTENC > ${ENCDIR}/0860_QP22.log
    echo "[INFO] 0860_QP22 encoded"
    rm -f ${DECDIR}/0860_QP22.log; # force decode
 else
    echo "[CACHED] 0860_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP22.log ]; then
    if [ -f ${ENCDIR}/0860_QP22.bin -a -f ${ENCDIR}/0860_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP22.log; then
        $DEC -b ${ENCDIR}/0860_QP22.bin --DumpBasename=${DUMPDIR}/0860_QP22 $OPTDEC  > ${DECDIR}/0860_QP22.log
        echo "[INFO] 0860_QP22 decoded"
      else
        echo "[INFO] 0860_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP22 already decoded";
 fi
fi

if (( $1 == 592 )); then
 if [ ! -f ${ENCDIR}/0860_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP24.bin $OPTENC > ${ENCDIR}/0860_QP24.log
    echo "[INFO] 0860_QP24 encoded"
    rm -f ${DECDIR}/0860_QP24.log; # force decode
 else
    echo "[CACHED] 0860_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP24.log ]; then
    if [ -f ${ENCDIR}/0860_QP24.bin -a -f ${ENCDIR}/0860_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP24.log; then
        $DEC -b ${ENCDIR}/0860_QP24.bin --DumpBasename=${DUMPDIR}/0860_QP24 $OPTDEC  > ${DECDIR}/0860_QP24.log
        echo "[INFO] 0860_QP24 decoded"
      else
        echo "[INFO] 0860_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP24 already decoded";
 fi
fi

if (( $1 == 593 )); then
 if [ ! -f ${ENCDIR}/0860_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP27.bin $OPTENC > ${ENCDIR}/0860_QP27.log
    echo "[INFO] 0860_QP27 encoded"
    rm -f ${DECDIR}/0860_QP27.log; # force decode
 else
    echo "[CACHED] 0860_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP27.log ]; then
    if [ -f ${ENCDIR}/0860_QP27.bin -a -f ${ENCDIR}/0860_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP27.log; then
        $DEC -b ${ENCDIR}/0860_QP27.bin --DumpBasename=${DUMPDIR}/0860_QP27 $OPTDEC  > ${DECDIR}/0860_QP27.log
        echo "[INFO] 0860_QP27 decoded"
      else
        echo "[INFO] 0860_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP27 already decoded";
 fi
fi

if (( $1 == 594 )); then
 if [ ! -f ${ENCDIR}/0860_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP29.bin $OPTENC > ${ENCDIR}/0860_QP29.log
    echo "[INFO] 0860_QP29 encoded"
    rm -f ${DECDIR}/0860_QP29.log; # force decode
 else
    echo "[CACHED] 0860_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP29.log ]; then
    if [ -f ${ENCDIR}/0860_QP29.bin -a -f ${ENCDIR}/0860_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP29.log; then
        $DEC -b ${ENCDIR}/0860_QP29.bin --DumpBasename=${DUMPDIR}/0860_QP29 $OPTDEC  > ${DECDIR}/0860_QP29.log
        echo "[INFO] 0860_QP29 decoded"
      else
        echo "[INFO] 0860_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP29 already decoded";
 fi
fi

if (( $1 == 595 )); then
 if [ ! -f ${ENCDIR}/0860_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP32.bin $OPTENC > ${ENCDIR}/0860_QP32.log
    echo "[INFO] 0860_QP32 encoded"
    rm -f ${DECDIR}/0860_QP32.log; # force decode
 else
    echo "[CACHED] 0860_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP32.log ]; then
    if [ -f ${ENCDIR}/0860_QP32.bin -a -f ${ENCDIR}/0860_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP32.log; then
        $DEC -b ${ENCDIR}/0860_QP32.bin --DumpBasename=${DUMPDIR}/0860_QP32 $OPTDEC  > ${DECDIR}/0860_QP32.log
        echo "[INFO] 0860_QP32 decoded"
      else
        echo "[INFO] 0860_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP32 already decoded";
 fi
fi

if (( $1 == 596 )); then
 if [ ! -f ${ENCDIR}/0860_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP34.bin $OPTENC > ${ENCDIR}/0860_QP34.log
    echo "[INFO] 0860_QP34 encoded"
    rm -f ${DECDIR}/0860_QP34.log; # force decode
 else
    echo "[CACHED] 0860_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP34.log ]; then
    if [ -f ${ENCDIR}/0860_QP34.bin -a -f ${ENCDIR}/0860_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP34.log; then
        $DEC -b ${ENCDIR}/0860_QP34.bin --DumpBasename=${DUMPDIR}/0860_QP34 $OPTDEC  > ${DECDIR}/0860_QP34.log
        echo "[INFO] 0860_QP34 decoded"
      else
        echo "[INFO] 0860_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP34 already decoded";
 fi
fi

if (( $1 == 597 )); then
 if [ ! -f ${ENCDIR}/0860_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP37.bin $OPTENC > ${ENCDIR}/0860_QP37.log
    echo "[INFO] 0860_QP37 encoded"
    rm -f ${DECDIR}/0860_QP37.log; # force decode
 else
    echo "[CACHED] 0860_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP37.log ]; then
    if [ -f ${ENCDIR}/0860_QP37.bin -a -f ${ENCDIR}/0860_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP37.log; then
        $DEC -b ${ENCDIR}/0860_QP37.bin --DumpBasename=${DUMPDIR}/0860_QP37 $OPTDEC  > ${DECDIR}/0860_QP37.log
        echo "[INFO] 0860_QP37 decoded"
      else
        echo "[INFO] 0860_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP37 already decoded";
 fi
fi

if (( $1 == 598 )); then
 if [ ! -f ${ENCDIR}/0860_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP39.bin $OPTENC > ${ENCDIR}/0860_QP39.log
    echo "[INFO] 0860_QP39 encoded"
    rm -f ${DECDIR}/0860_QP39.log; # force decode
 else
    echo "[CACHED] 0860_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP39.log ]; then
    if [ -f ${ENCDIR}/0860_QP39.bin -a -f ${ENCDIR}/0860_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP39.log; then
        $DEC -b ${ENCDIR}/0860_QP39.bin --DumpBasename=${DUMPDIR}/0860_QP39 $OPTDEC  > ${DECDIR}/0860_QP39.log
        echo "[INFO] 0860_QP39 decoded"
      else
        echo "[INFO] 0860_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP39 already decoded";
 fi
fi

if (( $1 == 599 )); then
 if [ ! -f ${ENCDIR}/0860_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0860.cfg -i ${YUVDIR}/0860.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0860_QP42.bin $OPTENC > ${ENCDIR}/0860_QP42.log
    echo "[INFO] 0860_QP42 encoded"
    rm -f ${DECDIR}/0860_QP42.log; # force decode
 else
    echo "[CACHED] 0860_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0860_QP42.log ]; then
    if [ -f ${ENCDIR}/0860_QP42.bin -a -f ${ENCDIR}/0860_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0860_QP42.log; then
        $DEC -b ${ENCDIR}/0860_QP42.bin --DumpBasename=${DUMPDIR}/0860_QP42 $OPTDEC  > ${DECDIR}/0860_QP42.log
        echo "[INFO] 0860_QP42 decoded"
      else
        echo "[INFO] 0860_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0860_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0860_QP42 already decoded";
 fi
fi

if (( $1 == 600 )); then
 if [ ! -f ${ENCDIR}/0861_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP19.bin $OPTENC > ${ENCDIR}/0861_QP19.log
    echo "[INFO] 0861_QP19 encoded"
    rm -f ${DECDIR}/0861_QP19.log; # force decode
 else
    echo "[CACHED] 0861_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP19.log ]; then
    if [ -f ${ENCDIR}/0861_QP19.bin -a -f ${ENCDIR}/0861_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP19.log; then
        $DEC -b ${ENCDIR}/0861_QP19.bin --DumpBasename=${DUMPDIR}/0861_QP19 $OPTDEC  > ${DECDIR}/0861_QP19.log
        echo "[INFO] 0861_QP19 decoded"
      else
        echo "[INFO] 0861_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP19 already decoded";
 fi
fi

if (( $1 == 601 )); then
 if [ ! -f ${ENCDIR}/0861_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP22.bin $OPTENC > ${ENCDIR}/0861_QP22.log
    echo "[INFO] 0861_QP22 encoded"
    rm -f ${DECDIR}/0861_QP22.log; # force decode
 else
    echo "[CACHED] 0861_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP22.log ]; then
    if [ -f ${ENCDIR}/0861_QP22.bin -a -f ${ENCDIR}/0861_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP22.log; then
        $DEC -b ${ENCDIR}/0861_QP22.bin --DumpBasename=${DUMPDIR}/0861_QP22 $OPTDEC  > ${DECDIR}/0861_QP22.log
        echo "[INFO] 0861_QP22 decoded"
      else
        echo "[INFO] 0861_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP22 already decoded";
 fi
fi

if (( $1 == 602 )); then
 if [ ! -f ${ENCDIR}/0861_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP24.bin $OPTENC > ${ENCDIR}/0861_QP24.log
    echo "[INFO] 0861_QP24 encoded"
    rm -f ${DECDIR}/0861_QP24.log; # force decode
 else
    echo "[CACHED] 0861_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP24.log ]; then
    if [ -f ${ENCDIR}/0861_QP24.bin -a -f ${ENCDIR}/0861_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP24.log; then
        $DEC -b ${ENCDIR}/0861_QP24.bin --DumpBasename=${DUMPDIR}/0861_QP24 $OPTDEC  > ${DECDIR}/0861_QP24.log
        echo "[INFO] 0861_QP24 decoded"
      else
        echo "[INFO] 0861_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP24 already decoded";
 fi
fi

if (( $1 == 603 )); then
 if [ ! -f ${ENCDIR}/0861_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP27.bin $OPTENC > ${ENCDIR}/0861_QP27.log
    echo "[INFO] 0861_QP27 encoded"
    rm -f ${DECDIR}/0861_QP27.log; # force decode
 else
    echo "[CACHED] 0861_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP27.log ]; then
    if [ -f ${ENCDIR}/0861_QP27.bin -a -f ${ENCDIR}/0861_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP27.log; then
        $DEC -b ${ENCDIR}/0861_QP27.bin --DumpBasename=${DUMPDIR}/0861_QP27 $OPTDEC  > ${DECDIR}/0861_QP27.log
        echo "[INFO] 0861_QP27 decoded"
      else
        echo "[INFO] 0861_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP27 already decoded";
 fi
fi

if (( $1 == 604 )); then
 if [ ! -f ${ENCDIR}/0861_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP29.bin $OPTENC > ${ENCDIR}/0861_QP29.log
    echo "[INFO] 0861_QP29 encoded"
    rm -f ${DECDIR}/0861_QP29.log; # force decode
 else
    echo "[CACHED] 0861_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP29.log ]; then
    if [ -f ${ENCDIR}/0861_QP29.bin -a -f ${ENCDIR}/0861_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP29.log; then
        $DEC -b ${ENCDIR}/0861_QP29.bin --DumpBasename=${DUMPDIR}/0861_QP29 $OPTDEC  > ${DECDIR}/0861_QP29.log
        echo "[INFO] 0861_QP29 decoded"
      else
        echo "[INFO] 0861_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP29 already decoded";
 fi
fi

if (( $1 == 605 )); then
 if [ ! -f ${ENCDIR}/0861_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP32.bin $OPTENC > ${ENCDIR}/0861_QP32.log
    echo "[INFO] 0861_QP32 encoded"
    rm -f ${DECDIR}/0861_QP32.log; # force decode
 else
    echo "[CACHED] 0861_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP32.log ]; then
    if [ -f ${ENCDIR}/0861_QP32.bin -a -f ${ENCDIR}/0861_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP32.log; then
        $DEC -b ${ENCDIR}/0861_QP32.bin --DumpBasename=${DUMPDIR}/0861_QP32 $OPTDEC  > ${DECDIR}/0861_QP32.log
        echo "[INFO] 0861_QP32 decoded"
      else
        echo "[INFO] 0861_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP32 already decoded";
 fi
fi

if (( $1 == 606 )); then
 if [ ! -f ${ENCDIR}/0861_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP34.bin $OPTENC > ${ENCDIR}/0861_QP34.log
    echo "[INFO] 0861_QP34 encoded"
    rm -f ${DECDIR}/0861_QP34.log; # force decode
 else
    echo "[CACHED] 0861_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP34.log ]; then
    if [ -f ${ENCDIR}/0861_QP34.bin -a -f ${ENCDIR}/0861_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP34.log; then
        $DEC -b ${ENCDIR}/0861_QP34.bin --DumpBasename=${DUMPDIR}/0861_QP34 $OPTDEC  > ${DECDIR}/0861_QP34.log
        echo "[INFO] 0861_QP34 decoded"
      else
        echo "[INFO] 0861_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP34 already decoded";
 fi
fi

if (( $1 == 607 )); then
 if [ ! -f ${ENCDIR}/0861_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP37.bin $OPTENC > ${ENCDIR}/0861_QP37.log
    echo "[INFO] 0861_QP37 encoded"
    rm -f ${DECDIR}/0861_QP37.log; # force decode
 else
    echo "[CACHED] 0861_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP37.log ]; then
    if [ -f ${ENCDIR}/0861_QP37.bin -a -f ${ENCDIR}/0861_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP37.log; then
        $DEC -b ${ENCDIR}/0861_QP37.bin --DumpBasename=${DUMPDIR}/0861_QP37 $OPTDEC  > ${DECDIR}/0861_QP37.log
        echo "[INFO] 0861_QP37 decoded"
      else
        echo "[INFO] 0861_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP37 already decoded";
 fi
fi

if (( $1 == 608 )); then
 if [ ! -f ${ENCDIR}/0861_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP39.bin $OPTENC > ${ENCDIR}/0861_QP39.log
    echo "[INFO] 0861_QP39 encoded"
    rm -f ${DECDIR}/0861_QP39.log; # force decode
 else
    echo "[CACHED] 0861_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP39.log ]; then
    if [ -f ${ENCDIR}/0861_QP39.bin -a -f ${ENCDIR}/0861_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP39.log; then
        $DEC -b ${ENCDIR}/0861_QP39.bin --DumpBasename=${DUMPDIR}/0861_QP39 $OPTDEC  > ${DECDIR}/0861_QP39.log
        echo "[INFO] 0861_QP39 decoded"
      else
        echo "[INFO] 0861_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP39 already decoded";
 fi
fi

if (( $1 == 609 )); then
 if [ ! -f ${ENCDIR}/0861_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0861.cfg -i ${YUVDIR}/0861.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0861_QP42.bin $OPTENC > ${ENCDIR}/0861_QP42.log
    echo "[INFO] 0861_QP42 encoded"
    rm -f ${DECDIR}/0861_QP42.log; # force decode
 else
    echo "[CACHED] 0861_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0861_QP42.log ]; then
    if [ -f ${ENCDIR}/0861_QP42.bin -a -f ${ENCDIR}/0861_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0861_QP42.log; then
        $DEC -b ${ENCDIR}/0861_QP42.bin --DumpBasename=${DUMPDIR}/0861_QP42 $OPTDEC  > ${DECDIR}/0861_QP42.log
        echo "[INFO] 0861_QP42 decoded"
      else
        echo "[INFO] 0861_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0861_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0861_QP42 already decoded";
 fi
fi

if (( $1 == 610 )); then
 if [ ! -f ${ENCDIR}/0862_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP19.bin $OPTENC > ${ENCDIR}/0862_QP19.log
    echo "[INFO] 0862_QP19 encoded"
    rm -f ${DECDIR}/0862_QP19.log; # force decode
 else
    echo "[CACHED] 0862_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP19.log ]; then
    if [ -f ${ENCDIR}/0862_QP19.bin -a -f ${ENCDIR}/0862_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP19.log; then
        $DEC -b ${ENCDIR}/0862_QP19.bin --DumpBasename=${DUMPDIR}/0862_QP19 $OPTDEC  > ${DECDIR}/0862_QP19.log
        echo "[INFO] 0862_QP19 decoded"
      else
        echo "[INFO] 0862_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP19 already decoded";
 fi
fi

if (( $1 == 611 )); then
 if [ ! -f ${ENCDIR}/0862_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP22.bin $OPTENC > ${ENCDIR}/0862_QP22.log
    echo "[INFO] 0862_QP22 encoded"
    rm -f ${DECDIR}/0862_QP22.log; # force decode
 else
    echo "[CACHED] 0862_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP22.log ]; then
    if [ -f ${ENCDIR}/0862_QP22.bin -a -f ${ENCDIR}/0862_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP22.log; then
        $DEC -b ${ENCDIR}/0862_QP22.bin --DumpBasename=${DUMPDIR}/0862_QP22 $OPTDEC  > ${DECDIR}/0862_QP22.log
        echo "[INFO] 0862_QP22 decoded"
      else
        echo "[INFO] 0862_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP22 already decoded";
 fi
fi

if (( $1 == 612 )); then
 if [ ! -f ${ENCDIR}/0862_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP24.bin $OPTENC > ${ENCDIR}/0862_QP24.log
    echo "[INFO] 0862_QP24 encoded"
    rm -f ${DECDIR}/0862_QP24.log; # force decode
 else
    echo "[CACHED] 0862_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP24.log ]; then
    if [ -f ${ENCDIR}/0862_QP24.bin -a -f ${ENCDIR}/0862_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP24.log; then
        $DEC -b ${ENCDIR}/0862_QP24.bin --DumpBasename=${DUMPDIR}/0862_QP24 $OPTDEC  > ${DECDIR}/0862_QP24.log
        echo "[INFO] 0862_QP24 decoded"
      else
        echo "[INFO] 0862_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP24 already decoded";
 fi
fi

if (( $1 == 613 )); then
 if [ ! -f ${ENCDIR}/0862_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP27.bin $OPTENC > ${ENCDIR}/0862_QP27.log
    echo "[INFO] 0862_QP27 encoded"
    rm -f ${DECDIR}/0862_QP27.log; # force decode
 else
    echo "[CACHED] 0862_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP27.log ]; then
    if [ -f ${ENCDIR}/0862_QP27.bin -a -f ${ENCDIR}/0862_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP27.log; then
        $DEC -b ${ENCDIR}/0862_QP27.bin --DumpBasename=${DUMPDIR}/0862_QP27 $OPTDEC  > ${DECDIR}/0862_QP27.log
        echo "[INFO] 0862_QP27 decoded"
      else
        echo "[INFO] 0862_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP27 already decoded";
 fi
fi

if (( $1 == 614 )); then
 if [ ! -f ${ENCDIR}/0862_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP29.bin $OPTENC > ${ENCDIR}/0862_QP29.log
    echo "[INFO] 0862_QP29 encoded"
    rm -f ${DECDIR}/0862_QP29.log; # force decode
 else
    echo "[CACHED] 0862_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP29.log ]; then
    if [ -f ${ENCDIR}/0862_QP29.bin -a -f ${ENCDIR}/0862_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP29.log; then
        $DEC -b ${ENCDIR}/0862_QP29.bin --DumpBasename=${DUMPDIR}/0862_QP29 $OPTDEC  > ${DECDIR}/0862_QP29.log
        echo "[INFO] 0862_QP29 decoded"
      else
        echo "[INFO] 0862_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP29 already decoded";
 fi
fi

if (( $1 == 615 )); then
 if [ ! -f ${ENCDIR}/0862_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP32.bin $OPTENC > ${ENCDIR}/0862_QP32.log
    echo "[INFO] 0862_QP32 encoded"
    rm -f ${DECDIR}/0862_QP32.log; # force decode
 else
    echo "[CACHED] 0862_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP32.log ]; then
    if [ -f ${ENCDIR}/0862_QP32.bin -a -f ${ENCDIR}/0862_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP32.log; then
        $DEC -b ${ENCDIR}/0862_QP32.bin --DumpBasename=${DUMPDIR}/0862_QP32 $OPTDEC  > ${DECDIR}/0862_QP32.log
        echo "[INFO] 0862_QP32 decoded"
      else
        echo "[INFO] 0862_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP32 already decoded";
 fi
fi

if (( $1 == 616 )); then
 if [ ! -f ${ENCDIR}/0862_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP34.bin $OPTENC > ${ENCDIR}/0862_QP34.log
    echo "[INFO] 0862_QP34 encoded"
    rm -f ${DECDIR}/0862_QP34.log; # force decode
 else
    echo "[CACHED] 0862_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP34.log ]; then
    if [ -f ${ENCDIR}/0862_QP34.bin -a -f ${ENCDIR}/0862_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP34.log; then
        $DEC -b ${ENCDIR}/0862_QP34.bin --DumpBasename=${DUMPDIR}/0862_QP34 $OPTDEC  > ${DECDIR}/0862_QP34.log
        echo "[INFO] 0862_QP34 decoded"
      else
        echo "[INFO] 0862_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP34 already decoded";
 fi
fi

if (( $1 == 617 )); then
 if [ ! -f ${ENCDIR}/0862_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP37.bin $OPTENC > ${ENCDIR}/0862_QP37.log
    echo "[INFO] 0862_QP37 encoded"
    rm -f ${DECDIR}/0862_QP37.log; # force decode
 else
    echo "[CACHED] 0862_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP37.log ]; then
    if [ -f ${ENCDIR}/0862_QP37.bin -a -f ${ENCDIR}/0862_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP37.log; then
        $DEC -b ${ENCDIR}/0862_QP37.bin --DumpBasename=${DUMPDIR}/0862_QP37 $OPTDEC  > ${DECDIR}/0862_QP37.log
        echo "[INFO] 0862_QP37 decoded"
      else
        echo "[INFO] 0862_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP37 already decoded";
 fi
fi

if (( $1 == 618 )); then
 if [ ! -f ${ENCDIR}/0862_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP39.bin $OPTENC > ${ENCDIR}/0862_QP39.log
    echo "[INFO] 0862_QP39 encoded"
    rm -f ${DECDIR}/0862_QP39.log; # force decode
 else
    echo "[CACHED] 0862_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP39.log ]; then
    if [ -f ${ENCDIR}/0862_QP39.bin -a -f ${ENCDIR}/0862_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP39.log; then
        $DEC -b ${ENCDIR}/0862_QP39.bin --DumpBasename=${DUMPDIR}/0862_QP39 $OPTDEC  > ${DECDIR}/0862_QP39.log
        echo "[INFO] 0862_QP39 decoded"
      else
        echo "[INFO] 0862_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP39 already decoded";
 fi
fi

if (( $1 == 619 )); then
 if [ ! -f ${ENCDIR}/0862_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0862.cfg -i ${YUVDIR}/0862.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0862_QP42.bin $OPTENC > ${ENCDIR}/0862_QP42.log
    echo "[INFO] 0862_QP42 encoded"
    rm -f ${DECDIR}/0862_QP42.log; # force decode
 else
    echo "[CACHED] 0862_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0862_QP42.log ]; then
    if [ -f ${ENCDIR}/0862_QP42.bin -a -f ${ENCDIR}/0862_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0862_QP42.log; then
        $DEC -b ${ENCDIR}/0862_QP42.bin --DumpBasename=${DUMPDIR}/0862_QP42 $OPTDEC  > ${DECDIR}/0862_QP42.log
        echo "[INFO] 0862_QP42 decoded"
      else
        echo "[INFO] 0862_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0862_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0862_QP42 already decoded";
 fi
fi

if (( $1 == 620 )); then
 if [ ! -f ${ENCDIR}/0863_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP19.bin $OPTENC > ${ENCDIR}/0863_QP19.log
    echo "[INFO] 0863_QP19 encoded"
    rm -f ${DECDIR}/0863_QP19.log; # force decode
 else
    echo "[CACHED] 0863_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP19.log ]; then
    if [ -f ${ENCDIR}/0863_QP19.bin -a -f ${ENCDIR}/0863_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP19.log; then
        $DEC -b ${ENCDIR}/0863_QP19.bin --DumpBasename=${DUMPDIR}/0863_QP19 $OPTDEC  > ${DECDIR}/0863_QP19.log
        echo "[INFO] 0863_QP19 decoded"
      else
        echo "[INFO] 0863_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP19 already decoded";
 fi
fi

if (( $1 == 621 )); then
 if [ ! -f ${ENCDIR}/0863_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP22.bin $OPTENC > ${ENCDIR}/0863_QP22.log
    echo "[INFO] 0863_QP22 encoded"
    rm -f ${DECDIR}/0863_QP22.log; # force decode
 else
    echo "[CACHED] 0863_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP22.log ]; then
    if [ -f ${ENCDIR}/0863_QP22.bin -a -f ${ENCDIR}/0863_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP22.log; then
        $DEC -b ${ENCDIR}/0863_QP22.bin --DumpBasename=${DUMPDIR}/0863_QP22 $OPTDEC  > ${DECDIR}/0863_QP22.log
        echo "[INFO] 0863_QP22 decoded"
      else
        echo "[INFO] 0863_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP22 already decoded";
 fi
fi

if (( $1 == 622 )); then
 if [ ! -f ${ENCDIR}/0863_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP24.bin $OPTENC > ${ENCDIR}/0863_QP24.log
    echo "[INFO] 0863_QP24 encoded"
    rm -f ${DECDIR}/0863_QP24.log; # force decode
 else
    echo "[CACHED] 0863_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP24.log ]; then
    if [ -f ${ENCDIR}/0863_QP24.bin -a -f ${ENCDIR}/0863_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP24.log; then
        $DEC -b ${ENCDIR}/0863_QP24.bin --DumpBasename=${DUMPDIR}/0863_QP24 $OPTDEC  > ${DECDIR}/0863_QP24.log
        echo "[INFO] 0863_QP24 decoded"
      else
        echo "[INFO] 0863_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP24 already decoded";
 fi
fi

if (( $1 == 623 )); then
 if [ ! -f ${ENCDIR}/0863_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP27.bin $OPTENC > ${ENCDIR}/0863_QP27.log
    echo "[INFO] 0863_QP27 encoded"
    rm -f ${DECDIR}/0863_QP27.log; # force decode
 else
    echo "[CACHED] 0863_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP27.log ]; then
    if [ -f ${ENCDIR}/0863_QP27.bin -a -f ${ENCDIR}/0863_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP27.log; then
        $DEC -b ${ENCDIR}/0863_QP27.bin --DumpBasename=${DUMPDIR}/0863_QP27 $OPTDEC  > ${DECDIR}/0863_QP27.log
        echo "[INFO] 0863_QP27 decoded"
      else
        echo "[INFO] 0863_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP27 already decoded";
 fi
fi

if (( $1 == 624 )); then
 if [ ! -f ${ENCDIR}/0863_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP29.bin $OPTENC > ${ENCDIR}/0863_QP29.log
    echo "[INFO] 0863_QP29 encoded"
    rm -f ${DECDIR}/0863_QP29.log; # force decode
 else
    echo "[CACHED] 0863_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP29.log ]; then
    if [ -f ${ENCDIR}/0863_QP29.bin -a -f ${ENCDIR}/0863_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP29.log; then
        $DEC -b ${ENCDIR}/0863_QP29.bin --DumpBasename=${DUMPDIR}/0863_QP29 $OPTDEC  > ${DECDIR}/0863_QP29.log
        echo "[INFO] 0863_QP29 decoded"
      else
        echo "[INFO] 0863_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP29 already decoded";
 fi
fi

if (( $1 == 625 )); then
 if [ ! -f ${ENCDIR}/0863_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP32.bin $OPTENC > ${ENCDIR}/0863_QP32.log
    echo "[INFO] 0863_QP32 encoded"
    rm -f ${DECDIR}/0863_QP32.log; # force decode
 else
    echo "[CACHED] 0863_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP32.log ]; then
    if [ -f ${ENCDIR}/0863_QP32.bin -a -f ${ENCDIR}/0863_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP32.log; then
        $DEC -b ${ENCDIR}/0863_QP32.bin --DumpBasename=${DUMPDIR}/0863_QP32 $OPTDEC  > ${DECDIR}/0863_QP32.log
        echo "[INFO] 0863_QP32 decoded"
      else
        echo "[INFO] 0863_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP32 already decoded";
 fi
fi

if (( $1 == 626 )); then
 if [ ! -f ${ENCDIR}/0863_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP34.bin $OPTENC > ${ENCDIR}/0863_QP34.log
    echo "[INFO] 0863_QP34 encoded"
    rm -f ${DECDIR}/0863_QP34.log; # force decode
 else
    echo "[CACHED] 0863_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP34.log ]; then
    if [ -f ${ENCDIR}/0863_QP34.bin -a -f ${ENCDIR}/0863_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP34.log; then
        $DEC -b ${ENCDIR}/0863_QP34.bin --DumpBasename=${DUMPDIR}/0863_QP34 $OPTDEC  > ${DECDIR}/0863_QP34.log
        echo "[INFO] 0863_QP34 decoded"
      else
        echo "[INFO] 0863_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP34 already decoded";
 fi
fi

if (( $1 == 627 )); then
 if [ ! -f ${ENCDIR}/0863_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP37.bin $OPTENC > ${ENCDIR}/0863_QP37.log
    echo "[INFO] 0863_QP37 encoded"
    rm -f ${DECDIR}/0863_QP37.log; # force decode
 else
    echo "[CACHED] 0863_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP37.log ]; then
    if [ -f ${ENCDIR}/0863_QP37.bin -a -f ${ENCDIR}/0863_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP37.log; then
        $DEC -b ${ENCDIR}/0863_QP37.bin --DumpBasename=${DUMPDIR}/0863_QP37 $OPTDEC  > ${DECDIR}/0863_QP37.log
        echo "[INFO] 0863_QP37 decoded"
      else
        echo "[INFO] 0863_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP37 already decoded";
 fi
fi

if (( $1 == 628 )); then
 if [ ! -f ${ENCDIR}/0863_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP39.bin $OPTENC > ${ENCDIR}/0863_QP39.log
    echo "[INFO] 0863_QP39 encoded"
    rm -f ${DECDIR}/0863_QP39.log; # force decode
 else
    echo "[CACHED] 0863_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP39.log ]; then
    if [ -f ${ENCDIR}/0863_QP39.bin -a -f ${ENCDIR}/0863_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP39.log; then
        $DEC -b ${ENCDIR}/0863_QP39.bin --DumpBasename=${DUMPDIR}/0863_QP39 $OPTDEC  > ${DECDIR}/0863_QP39.log
        echo "[INFO] 0863_QP39 decoded"
      else
        echo "[INFO] 0863_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP39 already decoded";
 fi
fi

if (( $1 == 629 )); then
 if [ ! -f ${ENCDIR}/0863_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0863.cfg -i ${YUVDIR}/0863.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0863_QP42.bin $OPTENC > ${ENCDIR}/0863_QP42.log
    echo "[INFO] 0863_QP42 encoded"
    rm -f ${DECDIR}/0863_QP42.log; # force decode
 else
    echo "[CACHED] 0863_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0863_QP42.log ]; then
    if [ -f ${ENCDIR}/0863_QP42.bin -a -f ${ENCDIR}/0863_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0863_QP42.log; then
        $DEC -b ${ENCDIR}/0863_QP42.bin --DumpBasename=${DUMPDIR}/0863_QP42 $OPTDEC  > ${DECDIR}/0863_QP42.log
        echo "[INFO] 0863_QP42 decoded"
      else
        echo "[INFO] 0863_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0863_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0863_QP42 already decoded";
 fi
fi

if (( $1 == 630 )); then
 if [ ! -f ${ENCDIR}/0864_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP19.bin $OPTENC > ${ENCDIR}/0864_QP19.log
    echo "[INFO] 0864_QP19 encoded"
    rm -f ${DECDIR}/0864_QP19.log; # force decode
 else
    echo "[CACHED] 0864_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP19.log ]; then
    if [ -f ${ENCDIR}/0864_QP19.bin -a -f ${ENCDIR}/0864_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP19.log; then
        $DEC -b ${ENCDIR}/0864_QP19.bin --DumpBasename=${DUMPDIR}/0864_QP19 $OPTDEC  > ${DECDIR}/0864_QP19.log
        echo "[INFO] 0864_QP19 decoded"
      else
        echo "[INFO] 0864_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP19 already decoded";
 fi
fi

if (( $1 == 631 )); then
 if [ ! -f ${ENCDIR}/0864_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP22.bin $OPTENC > ${ENCDIR}/0864_QP22.log
    echo "[INFO] 0864_QP22 encoded"
    rm -f ${DECDIR}/0864_QP22.log; # force decode
 else
    echo "[CACHED] 0864_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP22.log ]; then
    if [ -f ${ENCDIR}/0864_QP22.bin -a -f ${ENCDIR}/0864_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP22.log; then
        $DEC -b ${ENCDIR}/0864_QP22.bin --DumpBasename=${DUMPDIR}/0864_QP22 $OPTDEC  > ${DECDIR}/0864_QP22.log
        echo "[INFO] 0864_QP22 decoded"
      else
        echo "[INFO] 0864_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP22 already decoded";
 fi
fi

if (( $1 == 632 )); then
 if [ ! -f ${ENCDIR}/0864_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP24.bin $OPTENC > ${ENCDIR}/0864_QP24.log
    echo "[INFO] 0864_QP24 encoded"
    rm -f ${DECDIR}/0864_QP24.log; # force decode
 else
    echo "[CACHED] 0864_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP24.log ]; then
    if [ -f ${ENCDIR}/0864_QP24.bin -a -f ${ENCDIR}/0864_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP24.log; then
        $DEC -b ${ENCDIR}/0864_QP24.bin --DumpBasename=${DUMPDIR}/0864_QP24 $OPTDEC  > ${DECDIR}/0864_QP24.log
        echo "[INFO] 0864_QP24 decoded"
      else
        echo "[INFO] 0864_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP24 already decoded";
 fi
fi

if (( $1 == 633 )); then
 if [ ! -f ${ENCDIR}/0864_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP27.bin $OPTENC > ${ENCDIR}/0864_QP27.log
    echo "[INFO] 0864_QP27 encoded"
    rm -f ${DECDIR}/0864_QP27.log; # force decode
 else
    echo "[CACHED] 0864_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP27.log ]; then
    if [ -f ${ENCDIR}/0864_QP27.bin -a -f ${ENCDIR}/0864_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP27.log; then
        $DEC -b ${ENCDIR}/0864_QP27.bin --DumpBasename=${DUMPDIR}/0864_QP27 $OPTDEC  > ${DECDIR}/0864_QP27.log
        echo "[INFO] 0864_QP27 decoded"
      else
        echo "[INFO] 0864_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP27 already decoded";
 fi
fi

if (( $1 == 634 )); then
 if [ ! -f ${ENCDIR}/0864_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP29.bin $OPTENC > ${ENCDIR}/0864_QP29.log
    echo "[INFO] 0864_QP29 encoded"
    rm -f ${DECDIR}/0864_QP29.log; # force decode
 else
    echo "[CACHED] 0864_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP29.log ]; then
    if [ -f ${ENCDIR}/0864_QP29.bin -a -f ${ENCDIR}/0864_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP29.log; then
        $DEC -b ${ENCDIR}/0864_QP29.bin --DumpBasename=${DUMPDIR}/0864_QP29 $OPTDEC  > ${DECDIR}/0864_QP29.log
        echo "[INFO] 0864_QP29 decoded"
      else
        echo "[INFO] 0864_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP29 already decoded";
 fi
fi

if (( $1 == 635 )); then
 if [ ! -f ${ENCDIR}/0864_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP32.bin $OPTENC > ${ENCDIR}/0864_QP32.log
    echo "[INFO] 0864_QP32 encoded"
    rm -f ${DECDIR}/0864_QP32.log; # force decode
 else
    echo "[CACHED] 0864_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP32.log ]; then
    if [ -f ${ENCDIR}/0864_QP32.bin -a -f ${ENCDIR}/0864_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP32.log; then
        $DEC -b ${ENCDIR}/0864_QP32.bin --DumpBasename=${DUMPDIR}/0864_QP32 $OPTDEC  > ${DECDIR}/0864_QP32.log
        echo "[INFO] 0864_QP32 decoded"
      else
        echo "[INFO] 0864_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP32 already decoded";
 fi
fi

if (( $1 == 636 )); then
 if [ ! -f ${ENCDIR}/0864_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP34.bin $OPTENC > ${ENCDIR}/0864_QP34.log
    echo "[INFO] 0864_QP34 encoded"
    rm -f ${DECDIR}/0864_QP34.log; # force decode
 else
    echo "[CACHED] 0864_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP34.log ]; then
    if [ -f ${ENCDIR}/0864_QP34.bin -a -f ${ENCDIR}/0864_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP34.log; then
        $DEC -b ${ENCDIR}/0864_QP34.bin --DumpBasename=${DUMPDIR}/0864_QP34 $OPTDEC  > ${DECDIR}/0864_QP34.log
        echo "[INFO] 0864_QP34 decoded"
      else
        echo "[INFO] 0864_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP34 already decoded";
 fi
fi

if (( $1 == 637 )); then
 if [ ! -f ${ENCDIR}/0864_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP37.bin $OPTENC > ${ENCDIR}/0864_QP37.log
    echo "[INFO] 0864_QP37 encoded"
    rm -f ${DECDIR}/0864_QP37.log; # force decode
 else
    echo "[CACHED] 0864_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP37.log ]; then
    if [ -f ${ENCDIR}/0864_QP37.bin -a -f ${ENCDIR}/0864_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP37.log; then
        $DEC -b ${ENCDIR}/0864_QP37.bin --DumpBasename=${DUMPDIR}/0864_QP37 $OPTDEC  > ${DECDIR}/0864_QP37.log
        echo "[INFO] 0864_QP37 decoded"
      else
        echo "[INFO] 0864_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP37 already decoded";
 fi
fi

if (( $1 == 638 )); then
 if [ ! -f ${ENCDIR}/0864_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP39.bin $OPTENC > ${ENCDIR}/0864_QP39.log
    echo "[INFO] 0864_QP39 encoded"
    rm -f ${DECDIR}/0864_QP39.log; # force decode
 else
    echo "[CACHED] 0864_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP39.log ]; then
    if [ -f ${ENCDIR}/0864_QP39.bin -a -f ${ENCDIR}/0864_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP39.log; then
        $DEC -b ${ENCDIR}/0864_QP39.bin --DumpBasename=${DUMPDIR}/0864_QP39 $OPTDEC  > ${DECDIR}/0864_QP39.log
        echo "[INFO] 0864_QP39 decoded"
      else
        echo "[INFO] 0864_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP39 already decoded";
 fi
fi

if (( $1 == 639 )); then
 if [ ! -f ${ENCDIR}/0864_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0864.cfg -i ${YUVDIR}/0864.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0864_QP42.bin $OPTENC > ${ENCDIR}/0864_QP42.log
    echo "[INFO] 0864_QP42 encoded"
    rm -f ${DECDIR}/0864_QP42.log; # force decode
 else
    echo "[CACHED] 0864_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0864_QP42.log ]; then
    if [ -f ${ENCDIR}/0864_QP42.bin -a -f ${ENCDIR}/0864_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0864_QP42.log; then
        $DEC -b ${ENCDIR}/0864_QP42.bin --DumpBasename=${DUMPDIR}/0864_QP42 $OPTDEC  > ${DECDIR}/0864_QP42.log
        echo "[INFO] 0864_QP42 decoded"
      else
        echo "[INFO] 0864_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0864_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0864_QP42 already decoded";
 fi
fi

if (( $1 == 640 )); then
 if [ ! -f ${ENCDIR}/0865_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP19.bin $OPTENC > ${ENCDIR}/0865_QP19.log
    echo "[INFO] 0865_QP19 encoded"
    rm -f ${DECDIR}/0865_QP19.log; # force decode
 else
    echo "[CACHED] 0865_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP19.log ]; then
    if [ -f ${ENCDIR}/0865_QP19.bin -a -f ${ENCDIR}/0865_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP19.log; then
        $DEC -b ${ENCDIR}/0865_QP19.bin --DumpBasename=${DUMPDIR}/0865_QP19 $OPTDEC  > ${DECDIR}/0865_QP19.log
        echo "[INFO] 0865_QP19 decoded"
      else
        echo "[INFO] 0865_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP19 already decoded";
 fi
fi

if (( $1 == 641 )); then
 if [ ! -f ${ENCDIR}/0865_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP22.bin $OPTENC > ${ENCDIR}/0865_QP22.log
    echo "[INFO] 0865_QP22 encoded"
    rm -f ${DECDIR}/0865_QP22.log; # force decode
 else
    echo "[CACHED] 0865_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP22.log ]; then
    if [ -f ${ENCDIR}/0865_QP22.bin -a -f ${ENCDIR}/0865_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP22.log; then
        $DEC -b ${ENCDIR}/0865_QP22.bin --DumpBasename=${DUMPDIR}/0865_QP22 $OPTDEC  > ${DECDIR}/0865_QP22.log
        echo "[INFO] 0865_QP22 decoded"
      else
        echo "[INFO] 0865_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP22 already decoded";
 fi
fi

if (( $1 == 642 )); then
 if [ ! -f ${ENCDIR}/0865_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP24.bin $OPTENC > ${ENCDIR}/0865_QP24.log
    echo "[INFO] 0865_QP24 encoded"
    rm -f ${DECDIR}/0865_QP24.log; # force decode
 else
    echo "[CACHED] 0865_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP24.log ]; then
    if [ -f ${ENCDIR}/0865_QP24.bin -a -f ${ENCDIR}/0865_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP24.log; then
        $DEC -b ${ENCDIR}/0865_QP24.bin --DumpBasename=${DUMPDIR}/0865_QP24 $OPTDEC  > ${DECDIR}/0865_QP24.log
        echo "[INFO] 0865_QP24 decoded"
      else
        echo "[INFO] 0865_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP24 already decoded";
 fi
fi

if (( $1 == 643 )); then
 if [ ! -f ${ENCDIR}/0865_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP27.bin $OPTENC > ${ENCDIR}/0865_QP27.log
    echo "[INFO] 0865_QP27 encoded"
    rm -f ${DECDIR}/0865_QP27.log; # force decode
 else
    echo "[CACHED] 0865_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP27.log ]; then
    if [ -f ${ENCDIR}/0865_QP27.bin -a -f ${ENCDIR}/0865_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP27.log; then
        $DEC -b ${ENCDIR}/0865_QP27.bin --DumpBasename=${DUMPDIR}/0865_QP27 $OPTDEC  > ${DECDIR}/0865_QP27.log
        echo "[INFO] 0865_QP27 decoded"
      else
        echo "[INFO] 0865_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP27 already decoded";
 fi
fi

if (( $1 == 644 )); then
 if [ ! -f ${ENCDIR}/0865_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP29.bin $OPTENC > ${ENCDIR}/0865_QP29.log
    echo "[INFO] 0865_QP29 encoded"
    rm -f ${DECDIR}/0865_QP29.log; # force decode
 else
    echo "[CACHED] 0865_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP29.log ]; then
    if [ -f ${ENCDIR}/0865_QP29.bin -a -f ${ENCDIR}/0865_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP29.log; then
        $DEC -b ${ENCDIR}/0865_QP29.bin --DumpBasename=${DUMPDIR}/0865_QP29 $OPTDEC  > ${DECDIR}/0865_QP29.log
        echo "[INFO] 0865_QP29 decoded"
      else
        echo "[INFO] 0865_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP29 already decoded";
 fi
fi

if (( $1 == 645 )); then
 if [ ! -f ${ENCDIR}/0865_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP32.bin $OPTENC > ${ENCDIR}/0865_QP32.log
    echo "[INFO] 0865_QP32 encoded"
    rm -f ${DECDIR}/0865_QP32.log; # force decode
 else
    echo "[CACHED] 0865_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP32.log ]; then
    if [ -f ${ENCDIR}/0865_QP32.bin -a -f ${ENCDIR}/0865_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP32.log; then
        $DEC -b ${ENCDIR}/0865_QP32.bin --DumpBasename=${DUMPDIR}/0865_QP32 $OPTDEC  > ${DECDIR}/0865_QP32.log
        echo "[INFO] 0865_QP32 decoded"
      else
        echo "[INFO] 0865_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP32 already decoded";
 fi
fi

if (( $1 == 646 )); then
 if [ ! -f ${ENCDIR}/0865_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP34.bin $OPTENC > ${ENCDIR}/0865_QP34.log
    echo "[INFO] 0865_QP34 encoded"
    rm -f ${DECDIR}/0865_QP34.log; # force decode
 else
    echo "[CACHED] 0865_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP34.log ]; then
    if [ -f ${ENCDIR}/0865_QP34.bin -a -f ${ENCDIR}/0865_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP34.log; then
        $DEC -b ${ENCDIR}/0865_QP34.bin --DumpBasename=${DUMPDIR}/0865_QP34 $OPTDEC  > ${DECDIR}/0865_QP34.log
        echo "[INFO] 0865_QP34 decoded"
      else
        echo "[INFO] 0865_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP34 already decoded";
 fi
fi

if (( $1 == 647 )); then
 if [ ! -f ${ENCDIR}/0865_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP37.bin $OPTENC > ${ENCDIR}/0865_QP37.log
    echo "[INFO] 0865_QP37 encoded"
    rm -f ${DECDIR}/0865_QP37.log; # force decode
 else
    echo "[CACHED] 0865_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP37.log ]; then
    if [ -f ${ENCDIR}/0865_QP37.bin -a -f ${ENCDIR}/0865_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP37.log; then
        $DEC -b ${ENCDIR}/0865_QP37.bin --DumpBasename=${DUMPDIR}/0865_QP37 $OPTDEC  > ${DECDIR}/0865_QP37.log
        echo "[INFO] 0865_QP37 decoded"
      else
        echo "[INFO] 0865_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP37 already decoded";
 fi
fi

if (( $1 == 648 )); then
 if [ ! -f ${ENCDIR}/0865_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP39.bin $OPTENC > ${ENCDIR}/0865_QP39.log
    echo "[INFO] 0865_QP39 encoded"
    rm -f ${DECDIR}/0865_QP39.log; # force decode
 else
    echo "[CACHED] 0865_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP39.log ]; then
    if [ -f ${ENCDIR}/0865_QP39.bin -a -f ${ENCDIR}/0865_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP39.log; then
        $DEC -b ${ENCDIR}/0865_QP39.bin --DumpBasename=${DUMPDIR}/0865_QP39 $OPTDEC  > ${DECDIR}/0865_QP39.log
        echo "[INFO] 0865_QP39 decoded"
      else
        echo "[INFO] 0865_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP39 already decoded";
 fi
fi

if (( $1 == 649 )); then
 if [ ! -f ${ENCDIR}/0865_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0865.cfg -i ${YUVDIR}/0865.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0865_QP42.bin $OPTENC > ${ENCDIR}/0865_QP42.log
    echo "[INFO] 0865_QP42 encoded"
    rm -f ${DECDIR}/0865_QP42.log; # force decode
 else
    echo "[CACHED] 0865_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0865_QP42.log ]; then
    if [ -f ${ENCDIR}/0865_QP42.bin -a -f ${ENCDIR}/0865_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0865_QP42.log; then
        $DEC -b ${ENCDIR}/0865_QP42.bin --DumpBasename=${DUMPDIR}/0865_QP42 $OPTDEC  > ${DECDIR}/0865_QP42.log
        echo "[INFO] 0865_QP42 decoded"
      else
        echo "[INFO] 0865_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0865_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0865_QP42 already decoded";
 fi
fi

if (( $1 == 650 )); then
 if [ ! -f ${ENCDIR}/0866_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP19.bin $OPTENC > ${ENCDIR}/0866_QP19.log
    echo "[INFO] 0866_QP19 encoded"
    rm -f ${DECDIR}/0866_QP19.log; # force decode
 else
    echo "[CACHED] 0866_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP19.log ]; then
    if [ -f ${ENCDIR}/0866_QP19.bin -a -f ${ENCDIR}/0866_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP19.log; then
        $DEC -b ${ENCDIR}/0866_QP19.bin --DumpBasename=${DUMPDIR}/0866_QP19 $OPTDEC  > ${DECDIR}/0866_QP19.log
        echo "[INFO] 0866_QP19 decoded"
      else
        echo "[INFO] 0866_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP19 already decoded";
 fi
fi

if (( $1 == 651 )); then
 if [ ! -f ${ENCDIR}/0866_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP22.bin $OPTENC > ${ENCDIR}/0866_QP22.log
    echo "[INFO] 0866_QP22 encoded"
    rm -f ${DECDIR}/0866_QP22.log; # force decode
 else
    echo "[CACHED] 0866_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP22.log ]; then
    if [ -f ${ENCDIR}/0866_QP22.bin -a -f ${ENCDIR}/0866_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP22.log; then
        $DEC -b ${ENCDIR}/0866_QP22.bin --DumpBasename=${DUMPDIR}/0866_QP22 $OPTDEC  > ${DECDIR}/0866_QP22.log
        echo "[INFO] 0866_QP22 decoded"
      else
        echo "[INFO] 0866_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP22 already decoded";
 fi
fi

if (( $1 == 652 )); then
 if [ ! -f ${ENCDIR}/0866_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP24.bin $OPTENC > ${ENCDIR}/0866_QP24.log
    echo "[INFO] 0866_QP24 encoded"
    rm -f ${DECDIR}/0866_QP24.log; # force decode
 else
    echo "[CACHED] 0866_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP24.log ]; then
    if [ -f ${ENCDIR}/0866_QP24.bin -a -f ${ENCDIR}/0866_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP24.log; then
        $DEC -b ${ENCDIR}/0866_QP24.bin --DumpBasename=${DUMPDIR}/0866_QP24 $OPTDEC  > ${DECDIR}/0866_QP24.log
        echo "[INFO] 0866_QP24 decoded"
      else
        echo "[INFO] 0866_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP24 already decoded";
 fi
fi

if (( $1 == 653 )); then
 if [ ! -f ${ENCDIR}/0866_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP27.bin $OPTENC > ${ENCDIR}/0866_QP27.log
    echo "[INFO] 0866_QP27 encoded"
    rm -f ${DECDIR}/0866_QP27.log; # force decode
 else
    echo "[CACHED] 0866_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP27.log ]; then
    if [ -f ${ENCDIR}/0866_QP27.bin -a -f ${ENCDIR}/0866_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP27.log; then
        $DEC -b ${ENCDIR}/0866_QP27.bin --DumpBasename=${DUMPDIR}/0866_QP27 $OPTDEC  > ${DECDIR}/0866_QP27.log
        echo "[INFO] 0866_QP27 decoded"
      else
        echo "[INFO] 0866_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP27 already decoded";
 fi
fi

if (( $1 == 654 )); then
 if [ ! -f ${ENCDIR}/0866_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP29.bin $OPTENC > ${ENCDIR}/0866_QP29.log
    echo "[INFO] 0866_QP29 encoded"
    rm -f ${DECDIR}/0866_QP29.log; # force decode
 else
    echo "[CACHED] 0866_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP29.log ]; then
    if [ -f ${ENCDIR}/0866_QP29.bin -a -f ${ENCDIR}/0866_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP29.log; then
        $DEC -b ${ENCDIR}/0866_QP29.bin --DumpBasename=${DUMPDIR}/0866_QP29 $OPTDEC  > ${DECDIR}/0866_QP29.log
        echo "[INFO] 0866_QP29 decoded"
      else
        echo "[INFO] 0866_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP29 already decoded";
 fi
fi

if (( $1 == 655 )); then
 if [ ! -f ${ENCDIR}/0866_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP32.bin $OPTENC > ${ENCDIR}/0866_QP32.log
    echo "[INFO] 0866_QP32 encoded"
    rm -f ${DECDIR}/0866_QP32.log; # force decode
 else
    echo "[CACHED] 0866_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP32.log ]; then
    if [ -f ${ENCDIR}/0866_QP32.bin -a -f ${ENCDIR}/0866_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP32.log; then
        $DEC -b ${ENCDIR}/0866_QP32.bin --DumpBasename=${DUMPDIR}/0866_QP32 $OPTDEC  > ${DECDIR}/0866_QP32.log
        echo "[INFO] 0866_QP32 decoded"
      else
        echo "[INFO] 0866_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP32 already decoded";
 fi
fi

if (( $1 == 656 )); then
 if [ ! -f ${ENCDIR}/0866_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP34.bin $OPTENC > ${ENCDIR}/0866_QP34.log
    echo "[INFO] 0866_QP34 encoded"
    rm -f ${DECDIR}/0866_QP34.log; # force decode
 else
    echo "[CACHED] 0866_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP34.log ]; then
    if [ -f ${ENCDIR}/0866_QP34.bin -a -f ${ENCDIR}/0866_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP34.log; then
        $DEC -b ${ENCDIR}/0866_QP34.bin --DumpBasename=${DUMPDIR}/0866_QP34 $OPTDEC  > ${DECDIR}/0866_QP34.log
        echo "[INFO] 0866_QP34 decoded"
      else
        echo "[INFO] 0866_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP34 already decoded";
 fi
fi

if (( $1 == 657 )); then
 if [ ! -f ${ENCDIR}/0866_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP37.bin $OPTENC > ${ENCDIR}/0866_QP37.log
    echo "[INFO] 0866_QP37 encoded"
    rm -f ${DECDIR}/0866_QP37.log; # force decode
 else
    echo "[CACHED] 0866_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP37.log ]; then
    if [ -f ${ENCDIR}/0866_QP37.bin -a -f ${ENCDIR}/0866_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP37.log; then
        $DEC -b ${ENCDIR}/0866_QP37.bin --DumpBasename=${DUMPDIR}/0866_QP37 $OPTDEC  > ${DECDIR}/0866_QP37.log
        echo "[INFO] 0866_QP37 decoded"
      else
        echo "[INFO] 0866_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP37 already decoded";
 fi
fi

if (( $1 == 658 )); then
 if [ ! -f ${ENCDIR}/0866_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP39.bin $OPTENC > ${ENCDIR}/0866_QP39.log
    echo "[INFO] 0866_QP39 encoded"
    rm -f ${DECDIR}/0866_QP39.log; # force decode
 else
    echo "[CACHED] 0866_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP39.log ]; then
    if [ -f ${ENCDIR}/0866_QP39.bin -a -f ${ENCDIR}/0866_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP39.log; then
        $DEC -b ${ENCDIR}/0866_QP39.bin --DumpBasename=${DUMPDIR}/0866_QP39 $OPTDEC  > ${DECDIR}/0866_QP39.log
        echo "[INFO] 0866_QP39 decoded"
      else
        echo "[INFO] 0866_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP39 already decoded";
 fi
fi

if (( $1 == 659 )); then
 if [ ! -f ${ENCDIR}/0866_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0866.cfg -i ${YUVDIR}/0866.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0866_QP42.bin $OPTENC > ${ENCDIR}/0866_QP42.log
    echo "[INFO] 0866_QP42 encoded"
    rm -f ${DECDIR}/0866_QP42.log; # force decode
 else
    echo "[CACHED] 0866_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0866_QP42.log ]; then
    if [ -f ${ENCDIR}/0866_QP42.bin -a -f ${ENCDIR}/0866_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0866_QP42.log; then
        $DEC -b ${ENCDIR}/0866_QP42.bin --DumpBasename=${DUMPDIR}/0866_QP42 $OPTDEC  > ${DECDIR}/0866_QP42.log
        echo "[INFO] 0866_QP42 decoded"
      else
        echo "[INFO] 0866_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0866_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0866_QP42 already decoded";
 fi
fi

if (( $1 == 660 )); then
 if [ ! -f ${ENCDIR}/0867_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP19.bin $OPTENC > ${ENCDIR}/0867_QP19.log
    echo "[INFO] 0867_QP19 encoded"
    rm -f ${DECDIR}/0867_QP19.log; # force decode
 else
    echo "[CACHED] 0867_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP19.log ]; then
    if [ -f ${ENCDIR}/0867_QP19.bin -a -f ${ENCDIR}/0867_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP19.log; then
        $DEC -b ${ENCDIR}/0867_QP19.bin --DumpBasename=${DUMPDIR}/0867_QP19 $OPTDEC  > ${DECDIR}/0867_QP19.log
        echo "[INFO] 0867_QP19 decoded"
      else
        echo "[INFO] 0867_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP19 already decoded";
 fi
fi

if (( $1 == 661 )); then
 if [ ! -f ${ENCDIR}/0867_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP22.bin $OPTENC > ${ENCDIR}/0867_QP22.log
    echo "[INFO] 0867_QP22 encoded"
    rm -f ${DECDIR}/0867_QP22.log; # force decode
 else
    echo "[CACHED] 0867_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP22.log ]; then
    if [ -f ${ENCDIR}/0867_QP22.bin -a -f ${ENCDIR}/0867_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP22.log; then
        $DEC -b ${ENCDIR}/0867_QP22.bin --DumpBasename=${DUMPDIR}/0867_QP22 $OPTDEC  > ${DECDIR}/0867_QP22.log
        echo "[INFO] 0867_QP22 decoded"
      else
        echo "[INFO] 0867_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP22 already decoded";
 fi
fi

if (( $1 == 662 )); then
 if [ ! -f ${ENCDIR}/0867_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP24.bin $OPTENC > ${ENCDIR}/0867_QP24.log
    echo "[INFO] 0867_QP24 encoded"
    rm -f ${DECDIR}/0867_QP24.log; # force decode
 else
    echo "[CACHED] 0867_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP24.log ]; then
    if [ -f ${ENCDIR}/0867_QP24.bin -a -f ${ENCDIR}/0867_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP24.log; then
        $DEC -b ${ENCDIR}/0867_QP24.bin --DumpBasename=${DUMPDIR}/0867_QP24 $OPTDEC  > ${DECDIR}/0867_QP24.log
        echo "[INFO] 0867_QP24 decoded"
      else
        echo "[INFO] 0867_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP24 already decoded";
 fi
fi

if (( $1 == 663 )); then
 if [ ! -f ${ENCDIR}/0867_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP27.bin $OPTENC > ${ENCDIR}/0867_QP27.log
    echo "[INFO] 0867_QP27 encoded"
    rm -f ${DECDIR}/0867_QP27.log; # force decode
 else
    echo "[CACHED] 0867_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP27.log ]; then
    if [ -f ${ENCDIR}/0867_QP27.bin -a -f ${ENCDIR}/0867_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP27.log; then
        $DEC -b ${ENCDIR}/0867_QP27.bin --DumpBasename=${DUMPDIR}/0867_QP27 $OPTDEC  > ${DECDIR}/0867_QP27.log
        echo "[INFO] 0867_QP27 decoded"
      else
        echo "[INFO] 0867_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP27 already decoded";
 fi
fi

if (( $1 == 664 )); then
 if [ ! -f ${ENCDIR}/0867_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP29.bin $OPTENC > ${ENCDIR}/0867_QP29.log
    echo "[INFO] 0867_QP29 encoded"
    rm -f ${DECDIR}/0867_QP29.log; # force decode
 else
    echo "[CACHED] 0867_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP29.log ]; then
    if [ -f ${ENCDIR}/0867_QP29.bin -a -f ${ENCDIR}/0867_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP29.log; then
        $DEC -b ${ENCDIR}/0867_QP29.bin --DumpBasename=${DUMPDIR}/0867_QP29 $OPTDEC  > ${DECDIR}/0867_QP29.log
        echo "[INFO] 0867_QP29 decoded"
      else
        echo "[INFO] 0867_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP29 already decoded";
 fi
fi

if (( $1 == 665 )); then
 if [ ! -f ${ENCDIR}/0867_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP32.bin $OPTENC > ${ENCDIR}/0867_QP32.log
    echo "[INFO] 0867_QP32 encoded"
    rm -f ${DECDIR}/0867_QP32.log; # force decode
 else
    echo "[CACHED] 0867_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP32.log ]; then
    if [ -f ${ENCDIR}/0867_QP32.bin -a -f ${ENCDIR}/0867_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP32.log; then
        $DEC -b ${ENCDIR}/0867_QP32.bin --DumpBasename=${DUMPDIR}/0867_QP32 $OPTDEC  > ${DECDIR}/0867_QP32.log
        echo "[INFO] 0867_QP32 decoded"
      else
        echo "[INFO] 0867_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP32 already decoded";
 fi
fi

if (( $1 == 666 )); then
 if [ ! -f ${ENCDIR}/0867_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP34.bin $OPTENC > ${ENCDIR}/0867_QP34.log
    echo "[INFO] 0867_QP34 encoded"
    rm -f ${DECDIR}/0867_QP34.log; # force decode
 else
    echo "[CACHED] 0867_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP34.log ]; then
    if [ -f ${ENCDIR}/0867_QP34.bin -a -f ${ENCDIR}/0867_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP34.log; then
        $DEC -b ${ENCDIR}/0867_QP34.bin --DumpBasename=${DUMPDIR}/0867_QP34 $OPTDEC  > ${DECDIR}/0867_QP34.log
        echo "[INFO] 0867_QP34 decoded"
      else
        echo "[INFO] 0867_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP34 already decoded";
 fi
fi

if (( $1 == 667 )); then
 if [ ! -f ${ENCDIR}/0867_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP37.bin $OPTENC > ${ENCDIR}/0867_QP37.log
    echo "[INFO] 0867_QP37 encoded"
    rm -f ${DECDIR}/0867_QP37.log; # force decode
 else
    echo "[CACHED] 0867_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP37.log ]; then
    if [ -f ${ENCDIR}/0867_QP37.bin -a -f ${ENCDIR}/0867_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP37.log; then
        $DEC -b ${ENCDIR}/0867_QP37.bin --DumpBasename=${DUMPDIR}/0867_QP37 $OPTDEC  > ${DECDIR}/0867_QP37.log
        echo "[INFO] 0867_QP37 decoded"
      else
        echo "[INFO] 0867_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP37 already decoded";
 fi
fi

if (( $1 == 668 )); then
 if [ ! -f ${ENCDIR}/0867_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP39.bin $OPTENC > ${ENCDIR}/0867_QP39.log
    echo "[INFO] 0867_QP39 encoded"
    rm -f ${DECDIR}/0867_QP39.log; # force decode
 else
    echo "[CACHED] 0867_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP39.log ]; then
    if [ -f ${ENCDIR}/0867_QP39.bin -a -f ${ENCDIR}/0867_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP39.log; then
        $DEC -b ${ENCDIR}/0867_QP39.bin --DumpBasename=${DUMPDIR}/0867_QP39 $OPTDEC  > ${DECDIR}/0867_QP39.log
        echo "[INFO] 0867_QP39 decoded"
      else
        echo "[INFO] 0867_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP39 already decoded";
 fi
fi

if (( $1 == 669 )); then
 if [ ! -f ${ENCDIR}/0867_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0867.cfg -i ${YUVDIR}/0867.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0867_QP42.bin $OPTENC > ${ENCDIR}/0867_QP42.log
    echo "[INFO] 0867_QP42 encoded"
    rm -f ${DECDIR}/0867_QP42.log; # force decode
 else
    echo "[CACHED] 0867_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0867_QP42.log ]; then
    if [ -f ${ENCDIR}/0867_QP42.bin -a -f ${ENCDIR}/0867_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0867_QP42.log; then
        $DEC -b ${ENCDIR}/0867_QP42.bin --DumpBasename=${DUMPDIR}/0867_QP42 $OPTDEC  > ${DECDIR}/0867_QP42.log
        echo "[INFO] 0867_QP42 decoded"
      else
        echo "[INFO] 0867_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0867_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0867_QP42 already decoded";
 fi
fi

if (( $1 == 670 )); then
 if [ ! -f ${ENCDIR}/0868_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP19.bin $OPTENC > ${ENCDIR}/0868_QP19.log
    echo "[INFO] 0868_QP19 encoded"
    rm -f ${DECDIR}/0868_QP19.log; # force decode
 else
    echo "[CACHED] 0868_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP19.log ]; then
    if [ -f ${ENCDIR}/0868_QP19.bin -a -f ${ENCDIR}/0868_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP19.log; then
        $DEC -b ${ENCDIR}/0868_QP19.bin --DumpBasename=${DUMPDIR}/0868_QP19 $OPTDEC  > ${DECDIR}/0868_QP19.log
        echo "[INFO] 0868_QP19 decoded"
      else
        echo "[INFO] 0868_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP19 already decoded";
 fi
fi

if (( $1 == 671 )); then
 if [ ! -f ${ENCDIR}/0868_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP22.bin $OPTENC > ${ENCDIR}/0868_QP22.log
    echo "[INFO] 0868_QP22 encoded"
    rm -f ${DECDIR}/0868_QP22.log; # force decode
 else
    echo "[CACHED] 0868_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP22.log ]; then
    if [ -f ${ENCDIR}/0868_QP22.bin -a -f ${ENCDIR}/0868_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP22.log; then
        $DEC -b ${ENCDIR}/0868_QP22.bin --DumpBasename=${DUMPDIR}/0868_QP22 $OPTDEC  > ${DECDIR}/0868_QP22.log
        echo "[INFO] 0868_QP22 decoded"
      else
        echo "[INFO] 0868_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP22 already decoded";
 fi
fi

if (( $1 == 672 )); then
 if [ ! -f ${ENCDIR}/0868_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP24.bin $OPTENC > ${ENCDIR}/0868_QP24.log
    echo "[INFO] 0868_QP24 encoded"
    rm -f ${DECDIR}/0868_QP24.log; # force decode
 else
    echo "[CACHED] 0868_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP24.log ]; then
    if [ -f ${ENCDIR}/0868_QP24.bin -a -f ${ENCDIR}/0868_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP24.log; then
        $DEC -b ${ENCDIR}/0868_QP24.bin --DumpBasename=${DUMPDIR}/0868_QP24 $OPTDEC  > ${DECDIR}/0868_QP24.log
        echo "[INFO] 0868_QP24 decoded"
      else
        echo "[INFO] 0868_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP24 already decoded";
 fi
fi

if (( $1 == 673 )); then
 if [ ! -f ${ENCDIR}/0868_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP27.bin $OPTENC > ${ENCDIR}/0868_QP27.log
    echo "[INFO] 0868_QP27 encoded"
    rm -f ${DECDIR}/0868_QP27.log; # force decode
 else
    echo "[CACHED] 0868_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP27.log ]; then
    if [ -f ${ENCDIR}/0868_QP27.bin -a -f ${ENCDIR}/0868_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP27.log; then
        $DEC -b ${ENCDIR}/0868_QP27.bin --DumpBasename=${DUMPDIR}/0868_QP27 $OPTDEC  > ${DECDIR}/0868_QP27.log
        echo "[INFO] 0868_QP27 decoded"
      else
        echo "[INFO] 0868_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP27 already decoded";
 fi
fi

if (( $1 == 674 )); then
 if [ ! -f ${ENCDIR}/0868_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP29.bin $OPTENC > ${ENCDIR}/0868_QP29.log
    echo "[INFO] 0868_QP29 encoded"
    rm -f ${DECDIR}/0868_QP29.log; # force decode
 else
    echo "[CACHED] 0868_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP29.log ]; then
    if [ -f ${ENCDIR}/0868_QP29.bin -a -f ${ENCDIR}/0868_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP29.log; then
        $DEC -b ${ENCDIR}/0868_QP29.bin --DumpBasename=${DUMPDIR}/0868_QP29 $OPTDEC  > ${DECDIR}/0868_QP29.log
        echo "[INFO] 0868_QP29 decoded"
      else
        echo "[INFO] 0868_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP29 already decoded";
 fi
fi

if (( $1 == 675 )); then
 if [ ! -f ${ENCDIR}/0868_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP32.bin $OPTENC > ${ENCDIR}/0868_QP32.log
    echo "[INFO] 0868_QP32 encoded"
    rm -f ${DECDIR}/0868_QP32.log; # force decode
 else
    echo "[CACHED] 0868_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP32.log ]; then
    if [ -f ${ENCDIR}/0868_QP32.bin -a -f ${ENCDIR}/0868_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP32.log; then
        $DEC -b ${ENCDIR}/0868_QP32.bin --DumpBasename=${DUMPDIR}/0868_QP32 $OPTDEC  > ${DECDIR}/0868_QP32.log
        echo "[INFO] 0868_QP32 decoded"
      else
        echo "[INFO] 0868_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP32 already decoded";
 fi
fi

if (( $1 == 676 )); then
 if [ ! -f ${ENCDIR}/0868_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP34.bin $OPTENC > ${ENCDIR}/0868_QP34.log
    echo "[INFO] 0868_QP34 encoded"
    rm -f ${DECDIR}/0868_QP34.log; # force decode
 else
    echo "[CACHED] 0868_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP34.log ]; then
    if [ -f ${ENCDIR}/0868_QP34.bin -a -f ${ENCDIR}/0868_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP34.log; then
        $DEC -b ${ENCDIR}/0868_QP34.bin --DumpBasename=${DUMPDIR}/0868_QP34 $OPTDEC  > ${DECDIR}/0868_QP34.log
        echo "[INFO] 0868_QP34 decoded"
      else
        echo "[INFO] 0868_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP34 already decoded";
 fi
fi

if (( $1 == 677 )); then
 if [ ! -f ${ENCDIR}/0868_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP37.bin $OPTENC > ${ENCDIR}/0868_QP37.log
    echo "[INFO] 0868_QP37 encoded"
    rm -f ${DECDIR}/0868_QP37.log; # force decode
 else
    echo "[CACHED] 0868_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP37.log ]; then
    if [ -f ${ENCDIR}/0868_QP37.bin -a -f ${ENCDIR}/0868_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP37.log; then
        $DEC -b ${ENCDIR}/0868_QP37.bin --DumpBasename=${DUMPDIR}/0868_QP37 $OPTDEC  > ${DECDIR}/0868_QP37.log
        echo "[INFO] 0868_QP37 decoded"
      else
        echo "[INFO] 0868_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP37 already decoded";
 fi
fi

if (( $1 == 678 )); then
 if [ ! -f ${ENCDIR}/0868_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP39.bin $OPTENC > ${ENCDIR}/0868_QP39.log
    echo "[INFO] 0868_QP39 encoded"
    rm -f ${DECDIR}/0868_QP39.log; # force decode
 else
    echo "[CACHED] 0868_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP39.log ]; then
    if [ -f ${ENCDIR}/0868_QP39.bin -a -f ${ENCDIR}/0868_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP39.log; then
        $DEC -b ${ENCDIR}/0868_QP39.bin --DumpBasename=${DUMPDIR}/0868_QP39 $OPTDEC  > ${DECDIR}/0868_QP39.log
        echo "[INFO] 0868_QP39 decoded"
      else
        echo "[INFO] 0868_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP39 already decoded";
 fi
fi

if (( $1 == 679 )); then
 if [ ! -f ${ENCDIR}/0868_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0868.cfg -i ${YUVDIR}/0868.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0868_QP42.bin $OPTENC > ${ENCDIR}/0868_QP42.log
    echo "[INFO] 0868_QP42 encoded"
    rm -f ${DECDIR}/0868_QP42.log; # force decode
 else
    echo "[CACHED] 0868_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0868_QP42.log ]; then
    if [ -f ${ENCDIR}/0868_QP42.bin -a -f ${ENCDIR}/0868_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0868_QP42.log; then
        $DEC -b ${ENCDIR}/0868_QP42.bin --DumpBasename=${DUMPDIR}/0868_QP42 $OPTDEC  > ${DECDIR}/0868_QP42.log
        echo "[INFO] 0868_QP42 decoded"
      else
        echo "[INFO] 0868_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0868_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0868_QP42 already decoded";
 fi
fi

if (( $1 == 680 )); then
 if [ ! -f ${ENCDIR}/0869_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP19.bin $OPTENC > ${ENCDIR}/0869_QP19.log
    echo "[INFO] 0869_QP19 encoded"
    rm -f ${DECDIR}/0869_QP19.log; # force decode
 else
    echo "[CACHED] 0869_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP19.log ]; then
    if [ -f ${ENCDIR}/0869_QP19.bin -a -f ${ENCDIR}/0869_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP19.log; then
        $DEC -b ${ENCDIR}/0869_QP19.bin --DumpBasename=${DUMPDIR}/0869_QP19 $OPTDEC  > ${DECDIR}/0869_QP19.log
        echo "[INFO] 0869_QP19 decoded"
      else
        echo "[INFO] 0869_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP19 already decoded";
 fi
fi

if (( $1 == 681 )); then
 if [ ! -f ${ENCDIR}/0869_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP22.bin $OPTENC > ${ENCDIR}/0869_QP22.log
    echo "[INFO] 0869_QP22 encoded"
    rm -f ${DECDIR}/0869_QP22.log; # force decode
 else
    echo "[CACHED] 0869_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP22.log ]; then
    if [ -f ${ENCDIR}/0869_QP22.bin -a -f ${ENCDIR}/0869_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP22.log; then
        $DEC -b ${ENCDIR}/0869_QP22.bin --DumpBasename=${DUMPDIR}/0869_QP22 $OPTDEC  > ${DECDIR}/0869_QP22.log
        echo "[INFO] 0869_QP22 decoded"
      else
        echo "[INFO] 0869_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP22 already decoded";
 fi
fi

if (( $1 == 682 )); then
 if [ ! -f ${ENCDIR}/0869_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP24.bin $OPTENC > ${ENCDIR}/0869_QP24.log
    echo "[INFO] 0869_QP24 encoded"
    rm -f ${DECDIR}/0869_QP24.log; # force decode
 else
    echo "[CACHED] 0869_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP24.log ]; then
    if [ -f ${ENCDIR}/0869_QP24.bin -a -f ${ENCDIR}/0869_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP24.log; then
        $DEC -b ${ENCDIR}/0869_QP24.bin --DumpBasename=${DUMPDIR}/0869_QP24 $OPTDEC  > ${DECDIR}/0869_QP24.log
        echo "[INFO] 0869_QP24 decoded"
      else
        echo "[INFO] 0869_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP24 already decoded";
 fi
fi

if (( $1 == 683 )); then
 if [ ! -f ${ENCDIR}/0869_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP27.bin $OPTENC > ${ENCDIR}/0869_QP27.log
    echo "[INFO] 0869_QP27 encoded"
    rm -f ${DECDIR}/0869_QP27.log; # force decode
 else
    echo "[CACHED] 0869_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP27.log ]; then
    if [ -f ${ENCDIR}/0869_QP27.bin -a -f ${ENCDIR}/0869_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP27.log; then
        $DEC -b ${ENCDIR}/0869_QP27.bin --DumpBasename=${DUMPDIR}/0869_QP27 $OPTDEC  > ${DECDIR}/0869_QP27.log
        echo "[INFO] 0869_QP27 decoded"
      else
        echo "[INFO] 0869_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP27 already decoded";
 fi
fi

if (( $1 == 684 )); then
 if [ ! -f ${ENCDIR}/0869_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP29.bin $OPTENC > ${ENCDIR}/0869_QP29.log
    echo "[INFO] 0869_QP29 encoded"
    rm -f ${DECDIR}/0869_QP29.log; # force decode
 else
    echo "[CACHED] 0869_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP29.log ]; then
    if [ -f ${ENCDIR}/0869_QP29.bin -a -f ${ENCDIR}/0869_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP29.log; then
        $DEC -b ${ENCDIR}/0869_QP29.bin --DumpBasename=${DUMPDIR}/0869_QP29 $OPTDEC  > ${DECDIR}/0869_QP29.log
        echo "[INFO] 0869_QP29 decoded"
      else
        echo "[INFO] 0869_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP29 already decoded";
 fi
fi

if (( $1 == 685 )); then
 if [ ! -f ${ENCDIR}/0869_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP32.bin $OPTENC > ${ENCDIR}/0869_QP32.log
    echo "[INFO] 0869_QP32 encoded"
    rm -f ${DECDIR}/0869_QP32.log; # force decode
 else
    echo "[CACHED] 0869_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP32.log ]; then
    if [ -f ${ENCDIR}/0869_QP32.bin -a -f ${ENCDIR}/0869_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP32.log; then
        $DEC -b ${ENCDIR}/0869_QP32.bin --DumpBasename=${DUMPDIR}/0869_QP32 $OPTDEC  > ${DECDIR}/0869_QP32.log
        echo "[INFO] 0869_QP32 decoded"
      else
        echo "[INFO] 0869_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP32 already decoded";
 fi
fi

if (( $1 == 686 )); then
 if [ ! -f ${ENCDIR}/0869_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP34.bin $OPTENC > ${ENCDIR}/0869_QP34.log
    echo "[INFO] 0869_QP34 encoded"
    rm -f ${DECDIR}/0869_QP34.log; # force decode
 else
    echo "[CACHED] 0869_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP34.log ]; then
    if [ -f ${ENCDIR}/0869_QP34.bin -a -f ${ENCDIR}/0869_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP34.log; then
        $DEC -b ${ENCDIR}/0869_QP34.bin --DumpBasename=${DUMPDIR}/0869_QP34 $OPTDEC  > ${DECDIR}/0869_QP34.log
        echo "[INFO] 0869_QP34 decoded"
      else
        echo "[INFO] 0869_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP34 already decoded";
 fi
fi

if (( $1 == 687 )); then
 if [ ! -f ${ENCDIR}/0869_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP37.bin $OPTENC > ${ENCDIR}/0869_QP37.log
    echo "[INFO] 0869_QP37 encoded"
    rm -f ${DECDIR}/0869_QP37.log; # force decode
 else
    echo "[CACHED] 0869_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP37.log ]; then
    if [ -f ${ENCDIR}/0869_QP37.bin -a -f ${ENCDIR}/0869_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP37.log; then
        $DEC -b ${ENCDIR}/0869_QP37.bin --DumpBasename=${DUMPDIR}/0869_QP37 $OPTDEC  > ${DECDIR}/0869_QP37.log
        echo "[INFO] 0869_QP37 decoded"
      else
        echo "[INFO] 0869_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP37 already decoded";
 fi
fi

if (( $1 == 688 )); then
 if [ ! -f ${ENCDIR}/0869_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP39.bin $OPTENC > ${ENCDIR}/0869_QP39.log
    echo "[INFO] 0869_QP39 encoded"
    rm -f ${DECDIR}/0869_QP39.log; # force decode
 else
    echo "[CACHED] 0869_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP39.log ]; then
    if [ -f ${ENCDIR}/0869_QP39.bin -a -f ${ENCDIR}/0869_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP39.log; then
        $DEC -b ${ENCDIR}/0869_QP39.bin --DumpBasename=${DUMPDIR}/0869_QP39 $OPTDEC  > ${DECDIR}/0869_QP39.log
        echo "[INFO] 0869_QP39 decoded"
      else
        echo "[INFO] 0869_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP39 already decoded";
 fi
fi

if (( $1 == 689 )); then
 if [ ! -f ${ENCDIR}/0869_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0869.cfg -i ${YUVDIR}/0869.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0869_QP42.bin $OPTENC > ${ENCDIR}/0869_QP42.log
    echo "[INFO] 0869_QP42 encoded"
    rm -f ${DECDIR}/0869_QP42.log; # force decode
 else
    echo "[CACHED] 0869_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0869_QP42.log ]; then
    if [ -f ${ENCDIR}/0869_QP42.bin -a -f ${ENCDIR}/0869_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0869_QP42.log; then
        $DEC -b ${ENCDIR}/0869_QP42.bin --DumpBasename=${DUMPDIR}/0869_QP42 $OPTDEC  > ${DECDIR}/0869_QP42.log
        echo "[INFO] 0869_QP42 decoded"
      else
        echo "[INFO] 0869_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0869_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0869_QP42 already decoded";
 fi
fi

if (( $1 == 690 )); then
 if [ ! -f ${ENCDIR}/0870_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP19.bin $OPTENC > ${ENCDIR}/0870_QP19.log
    echo "[INFO] 0870_QP19 encoded"
    rm -f ${DECDIR}/0870_QP19.log; # force decode
 else
    echo "[CACHED] 0870_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP19.log ]; then
    if [ -f ${ENCDIR}/0870_QP19.bin -a -f ${ENCDIR}/0870_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP19.log; then
        $DEC -b ${ENCDIR}/0870_QP19.bin --DumpBasename=${DUMPDIR}/0870_QP19 $OPTDEC  > ${DECDIR}/0870_QP19.log
        echo "[INFO] 0870_QP19 decoded"
      else
        echo "[INFO] 0870_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP19 already decoded";
 fi
fi

if (( $1 == 691 )); then
 if [ ! -f ${ENCDIR}/0870_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP22.bin $OPTENC > ${ENCDIR}/0870_QP22.log
    echo "[INFO] 0870_QP22 encoded"
    rm -f ${DECDIR}/0870_QP22.log; # force decode
 else
    echo "[CACHED] 0870_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP22.log ]; then
    if [ -f ${ENCDIR}/0870_QP22.bin -a -f ${ENCDIR}/0870_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP22.log; then
        $DEC -b ${ENCDIR}/0870_QP22.bin --DumpBasename=${DUMPDIR}/0870_QP22 $OPTDEC  > ${DECDIR}/0870_QP22.log
        echo "[INFO] 0870_QP22 decoded"
      else
        echo "[INFO] 0870_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP22 already decoded";
 fi
fi

if (( $1 == 692 )); then
 if [ ! -f ${ENCDIR}/0870_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP24.bin $OPTENC > ${ENCDIR}/0870_QP24.log
    echo "[INFO] 0870_QP24 encoded"
    rm -f ${DECDIR}/0870_QP24.log; # force decode
 else
    echo "[CACHED] 0870_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP24.log ]; then
    if [ -f ${ENCDIR}/0870_QP24.bin -a -f ${ENCDIR}/0870_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP24.log; then
        $DEC -b ${ENCDIR}/0870_QP24.bin --DumpBasename=${DUMPDIR}/0870_QP24 $OPTDEC  > ${DECDIR}/0870_QP24.log
        echo "[INFO] 0870_QP24 decoded"
      else
        echo "[INFO] 0870_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP24 already decoded";
 fi
fi

if (( $1 == 693 )); then
 if [ ! -f ${ENCDIR}/0870_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP27.bin $OPTENC > ${ENCDIR}/0870_QP27.log
    echo "[INFO] 0870_QP27 encoded"
    rm -f ${DECDIR}/0870_QP27.log; # force decode
 else
    echo "[CACHED] 0870_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP27.log ]; then
    if [ -f ${ENCDIR}/0870_QP27.bin -a -f ${ENCDIR}/0870_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP27.log; then
        $DEC -b ${ENCDIR}/0870_QP27.bin --DumpBasename=${DUMPDIR}/0870_QP27 $OPTDEC  > ${DECDIR}/0870_QP27.log
        echo "[INFO] 0870_QP27 decoded"
      else
        echo "[INFO] 0870_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP27 already decoded";
 fi
fi

if (( $1 == 694 )); then
 if [ ! -f ${ENCDIR}/0870_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP29.bin $OPTENC > ${ENCDIR}/0870_QP29.log
    echo "[INFO] 0870_QP29 encoded"
    rm -f ${DECDIR}/0870_QP29.log; # force decode
 else
    echo "[CACHED] 0870_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP29.log ]; then
    if [ -f ${ENCDIR}/0870_QP29.bin -a -f ${ENCDIR}/0870_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP29.log; then
        $DEC -b ${ENCDIR}/0870_QP29.bin --DumpBasename=${DUMPDIR}/0870_QP29 $OPTDEC  > ${DECDIR}/0870_QP29.log
        echo "[INFO] 0870_QP29 decoded"
      else
        echo "[INFO] 0870_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP29 already decoded";
 fi
fi

if (( $1 == 695 )); then
 if [ ! -f ${ENCDIR}/0870_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP32.bin $OPTENC > ${ENCDIR}/0870_QP32.log
    echo "[INFO] 0870_QP32 encoded"
    rm -f ${DECDIR}/0870_QP32.log; # force decode
 else
    echo "[CACHED] 0870_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP32.log ]; then
    if [ -f ${ENCDIR}/0870_QP32.bin -a -f ${ENCDIR}/0870_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP32.log; then
        $DEC -b ${ENCDIR}/0870_QP32.bin --DumpBasename=${DUMPDIR}/0870_QP32 $OPTDEC  > ${DECDIR}/0870_QP32.log
        echo "[INFO] 0870_QP32 decoded"
      else
        echo "[INFO] 0870_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP32 already decoded";
 fi
fi

if (( $1 == 696 )); then
 if [ ! -f ${ENCDIR}/0870_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP34.bin $OPTENC > ${ENCDIR}/0870_QP34.log
    echo "[INFO] 0870_QP34 encoded"
    rm -f ${DECDIR}/0870_QP34.log; # force decode
 else
    echo "[CACHED] 0870_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP34.log ]; then
    if [ -f ${ENCDIR}/0870_QP34.bin -a -f ${ENCDIR}/0870_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP34.log; then
        $DEC -b ${ENCDIR}/0870_QP34.bin --DumpBasename=${DUMPDIR}/0870_QP34 $OPTDEC  > ${DECDIR}/0870_QP34.log
        echo "[INFO] 0870_QP34 decoded"
      else
        echo "[INFO] 0870_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP34 already decoded";
 fi
fi

if (( $1 == 697 )); then
 if [ ! -f ${ENCDIR}/0870_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP37.bin $OPTENC > ${ENCDIR}/0870_QP37.log
    echo "[INFO] 0870_QP37 encoded"
    rm -f ${DECDIR}/0870_QP37.log; # force decode
 else
    echo "[CACHED] 0870_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP37.log ]; then
    if [ -f ${ENCDIR}/0870_QP37.bin -a -f ${ENCDIR}/0870_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP37.log; then
        $DEC -b ${ENCDIR}/0870_QP37.bin --DumpBasename=${DUMPDIR}/0870_QP37 $OPTDEC  > ${DECDIR}/0870_QP37.log
        echo "[INFO] 0870_QP37 decoded"
      else
        echo "[INFO] 0870_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP37 already decoded";
 fi
fi

if (( $1 == 698 )); then
 if [ ! -f ${ENCDIR}/0870_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP39.bin $OPTENC > ${ENCDIR}/0870_QP39.log
    echo "[INFO] 0870_QP39 encoded"
    rm -f ${DECDIR}/0870_QP39.log; # force decode
 else
    echo "[CACHED] 0870_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP39.log ]; then
    if [ -f ${ENCDIR}/0870_QP39.bin -a -f ${ENCDIR}/0870_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP39.log; then
        $DEC -b ${ENCDIR}/0870_QP39.bin --DumpBasename=${DUMPDIR}/0870_QP39 $OPTDEC  > ${DECDIR}/0870_QP39.log
        echo "[INFO] 0870_QP39 decoded"
      else
        echo "[INFO] 0870_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP39 already decoded";
 fi
fi

if (( $1 == 699 )); then
 if [ ! -f ${ENCDIR}/0870_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0870.cfg -i ${YUVDIR}/0870.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0870_QP42.bin $OPTENC > ${ENCDIR}/0870_QP42.log
    echo "[INFO] 0870_QP42 encoded"
    rm -f ${DECDIR}/0870_QP42.log; # force decode
 else
    echo "[CACHED] 0870_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0870_QP42.log ]; then
    if [ -f ${ENCDIR}/0870_QP42.bin -a -f ${ENCDIR}/0870_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0870_QP42.log; then
        $DEC -b ${ENCDIR}/0870_QP42.bin --DumpBasename=${DUMPDIR}/0870_QP42 $OPTDEC  > ${DECDIR}/0870_QP42.log
        echo "[INFO] 0870_QP42 decoded"
      else
        echo "[INFO] 0870_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0870_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0870_QP42 already decoded";
 fi
fi

if (( $1 == 700 )); then
 if [ ! -f ${ENCDIR}/0871_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP19.bin $OPTENC > ${ENCDIR}/0871_QP19.log
    echo "[INFO] 0871_QP19 encoded"
    rm -f ${DECDIR}/0871_QP19.log; # force decode
 else
    echo "[CACHED] 0871_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP19.log ]; then
    if [ -f ${ENCDIR}/0871_QP19.bin -a -f ${ENCDIR}/0871_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP19.log; then
        $DEC -b ${ENCDIR}/0871_QP19.bin --DumpBasename=${DUMPDIR}/0871_QP19 $OPTDEC  > ${DECDIR}/0871_QP19.log
        echo "[INFO] 0871_QP19 decoded"
      else
        echo "[INFO] 0871_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP19 already decoded";
 fi
fi

if (( $1 == 701 )); then
 if [ ! -f ${ENCDIR}/0871_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP22.bin $OPTENC > ${ENCDIR}/0871_QP22.log
    echo "[INFO] 0871_QP22 encoded"
    rm -f ${DECDIR}/0871_QP22.log; # force decode
 else
    echo "[CACHED] 0871_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP22.log ]; then
    if [ -f ${ENCDIR}/0871_QP22.bin -a -f ${ENCDIR}/0871_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP22.log; then
        $DEC -b ${ENCDIR}/0871_QP22.bin --DumpBasename=${DUMPDIR}/0871_QP22 $OPTDEC  > ${DECDIR}/0871_QP22.log
        echo "[INFO] 0871_QP22 decoded"
      else
        echo "[INFO] 0871_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP22 already decoded";
 fi
fi

if (( $1 == 702 )); then
 if [ ! -f ${ENCDIR}/0871_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP24.bin $OPTENC > ${ENCDIR}/0871_QP24.log
    echo "[INFO] 0871_QP24 encoded"
    rm -f ${DECDIR}/0871_QP24.log; # force decode
 else
    echo "[CACHED] 0871_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP24.log ]; then
    if [ -f ${ENCDIR}/0871_QP24.bin -a -f ${ENCDIR}/0871_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP24.log; then
        $DEC -b ${ENCDIR}/0871_QP24.bin --DumpBasename=${DUMPDIR}/0871_QP24 $OPTDEC  > ${DECDIR}/0871_QP24.log
        echo "[INFO] 0871_QP24 decoded"
      else
        echo "[INFO] 0871_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP24 already decoded";
 fi
fi

if (( $1 == 703 )); then
 if [ ! -f ${ENCDIR}/0871_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP27.bin $OPTENC > ${ENCDIR}/0871_QP27.log
    echo "[INFO] 0871_QP27 encoded"
    rm -f ${DECDIR}/0871_QP27.log; # force decode
 else
    echo "[CACHED] 0871_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP27.log ]; then
    if [ -f ${ENCDIR}/0871_QP27.bin -a -f ${ENCDIR}/0871_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP27.log; then
        $DEC -b ${ENCDIR}/0871_QP27.bin --DumpBasename=${DUMPDIR}/0871_QP27 $OPTDEC  > ${DECDIR}/0871_QP27.log
        echo "[INFO] 0871_QP27 decoded"
      else
        echo "[INFO] 0871_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP27 already decoded";
 fi
fi

if (( $1 == 704 )); then
 if [ ! -f ${ENCDIR}/0871_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP29.bin $OPTENC > ${ENCDIR}/0871_QP29.log
    echo "[INFO] 0871_QP29 encoded"
    rm -f ${DECDIR}/0871_QP29.log; # force decode
 else
    echo "[CACHED] 0871_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP29.log ]; then
    if [ -f ${ENCDIR}/0871_QP29.bin -a -f ${ENCDIR}/0871_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP29.log; then
        $DEC -b ${ENCDIR}/0871_QP29.bin --DumpBasename=${DUMPDIR}/0871_QP29 $OPTDEC  > ${DECDIR}/0871_QP29.log
        echo "[INFO] 0871_QP29 decoded"
      else
        echo "[INFO] 0871_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP29 already decoded";
 fi
fi

if (( $1 == 705 )); then
 if [ ! -f ${ENCDIR}/0871_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP32.bin $OPTENC > ${ENCDIR}/0871_QP32.log
    echo "[INFO] 0871_QP32 encoded"
    rm -f ${DECDIR}/0871_QP32.log; # force decode
 else
    echo "[CACHED] 0871_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP32.log ]; then
    if [ -f ${ENCDIR}/0871_QP32.bin -a -f ${ENCDIR}/0871_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP32.log; then
        $DEC -b ${ENCDIR}/0871_QP32.bin --DumpBasename=${DUMPDIR}/0871_QP32 $OPTDEC  > ${DECDIR}/0871_QP32.log
        echo "[INFO] 0871_QP32 decoded"
      else
        echo "[INFO] 0871_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP32 already decoded";
 fi
fi

if (( $1 == 706 )); then
 if [ ! -f ${ENCDIR}/0871_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP34.bin $OPTENC > ${ENCDIR}/0871_QP34.log
    echo "[INFO] 0871_QP34 encoded"
    rm -f ${DECDIR}/0871_QP34.log; # force decode
 else
    echo "[CACHED] 0871_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP34.log ]; then
    if [ -f ${ENCDIR}/0871_QP34.bin -a -f ${ENCDIR}/0871_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP34.log; then
        $DEC -b ${ENCDIR}/0871_QP34.bin --DumpBasename=${DUMPDIR}/0871_QP34 $OPTDEC  > ${DECDIR}/0871_QP34.log
        echo "[INFO] 0871_QP34 decoded"
      else
        echo "[INFO] 0871_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP34 already decoded";
 fi
fi

if (( $1 == 707 )); then
 if [ ! -f ${ENCDIR}/0871_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP37.bin $OPTENC > ${ENCDIR}/0871_QP37.log
    echo "[INFO] 0871_QP37 encoded"
    rm -f ${DECDIR}/0871_QP37.log; # force decode
 else
    echo "[CACHED] 0871_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP37.log ]; then
    if [ -f ${ENCDIR}/0871_QP37.bin -a -f ${ENCDIR}/0871_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP37.log; then
        $DEC -b ${ENCDIR}/0871_QP37.bin --DumpBasename=${DUMPDIR}/0871_QP37 $OPTDEC  > ${DECDIR}/0871_QP37.log
        echo "[INFO] 0871_QP37 decoded"
      else
        echo "[INFO] 0871_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP37 already decoded";
 fi
fi

if (( $1 == 708 )); then
 if [ ! -f ${ENCDIR}/0871_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP39.bin $OPTENC > ${ENCDIR}/0871_QP39.log
    echo "[INFO] 0871_QP39 encoded"
    rm -f ${DECDIR}/0871_QP39.log; # force decode
 else
    echo "[CACHED] 0871_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP39.log ]; then
    if [ -f ${ENCDIR}/0871_QP39.bin -a -f ${ENCDIR}/0871_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP39.log; then
        $DEC -b ${ENCDIR}/0871_QP39.bin --DumpBasename=${DUMPDIR}/0871_QP39 $OPTDEC  > ${DECDIR}/0871_QP39.log
        echo "[INFO] 0871_QP39 decoded"
      else
        echo "[INFO] 0871_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP39 already decoded";
 fi
fi

if (( $1 == 709 )); then
 if [ ! -f ${ENCDIR}/0871_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0871.cfg -i ${YUVDIR}/0871.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0871_QP42.bin $OPTENC > ${ENCDIR}/0871_QP42.log
    echo "[INFO] 0871_QP42 encoded"
    rm -f ${DECDIR}/0871_QP42.log; # force decode
 else
    echo "[CACHED] 0871_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0871_QP42.log ]; then
    if [ -f ${ENCDIR}/0871_QP42.bin -a -f ${ENCDIR}/0871_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0871_QP42.log; then
        $DEC -b ${ENCDIR}/0871_QP42.bin --DumpBasename=${DUMPDIR}/0871_QP42 $OPTDEC  > ${DECDIR}/0871_QP42.log
        echo "[INFO] 0871_QP42 decoded"
      else
        echo "[INFO] 0871_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0871_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0871_QP42 already decoded";
 fi
fi

if (( $1 == 710 )); then
 if [ ! -f ${ENCDIR}/0872_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP19.bin $OPTENC > ${ENCDIR}/0872_QP19.log
    echo "[INFO] 0872_QP19 encoded"
    rm -f ${DECDIR}/0872_QP19.log; # force decode
 else
    echo "[CACHED] 0872_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP19.log ]; then
    if [ -f ${ENCDIR}/0872_QP19.bin -a -f ${ENCDIR}/0872_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP19.log; then
        $DEC -b ${ENCDIR}/0872_QP19.bin --DumpBasename=${DUMPDIR}/0872_QP19 $OPTDEC  > ${DECDIR}/0872_QP19.log
        echo "[INFO] 0872_QP19 decoded"
      else
        echo "[INFO] 0872_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP19 already decoded";
 fi
fi

if (( $1 == 711 )); then
 if [ ! -f ${ENCDIR}/0872_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP22.bin $OPTENC > ${ENCDIR}/0872_QP22.log
    echo "[INFO] 0872_QP22 encoded"
    rm -f ${DECDIR}/0872_QP22.log; # force decode
 else
    echo "[CACHED] 0872_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP22.log ]; then
    if [ -f ${ENCDIR}/0872_QP22.bin -a -f ${ENCDIR}/0872_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP22.log; then
        $DEC -b ${ENCDIR}/0872_QP22.bin --DumpBasename=${DUMPDIR}/0872_QP22 $OPTDEC  > ${DECDIR}/0872_QP22.log
        echo "[INFO] 0872_QP22 decoded"
      else
        echo "[INFO] 0872_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP22 already decoded";
 fi
fi

if (( $1 == 712 )); then
 if [ ! -f ${ENCDIR}/0872_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP24.bin $OPTENC > ${ENCDIR}/0872_QP24.log
    echo "[INFO] 0872_QP24 encoded"
    rm -f ${DECDIR}/0872_QP24.log; # force decode
 else
    echo "[CACHED] 0872_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP24.log ]; then
    if [ -f ${ENCDIR}/0872_QP24.bin -a -f ${ENCDIR}/0872_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP24.log; then
        $DEC -b ${ENCDIR}/0872_QP24.bin --DumpBasename=${DUMPDIR}/0872_QP24 $OPTDEC  > ${DECDIR}/0872_QP24.log
        echo "[INFO] 0872_QP24 decoded"
      else
        echo "[INFO] 0872_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP24 already decoded";
 fi
fi

if (( $1 == 713 )); then
 if [ ! -f ${ENCDIR}/0872_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP27.bin $OPTENC > ${ENCDIR}/0872_QP27.log
    echo "[INFO] 0872_QP27 encoded"
    rm -f ${DECDIR}/0872_QP27.log; # force decode
 else
    echo "[CACHED] 0872_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP27.log ]; then
    if [ -f ${ENCDIR}/0872_QP27.bin -a -f ${ENCDIR}/0872_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP27.log; then
        $DEC -b ${ENCDIR}/0872_QP27.bin --DumpBasename=${DUMPDIR}/0872_QP27 $OPTDEC  > ${DECDIR}/0872_QP27.log
        echo "[INFO] 0872_QP27 decoded"
      else
        echo "[INFO] 0872_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP27 already decoded";
 fi
fi

if (( $1 == 714 )); then
 if [ ! -f ${ENCDIR}/0872_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP29.bin $OPTENC > ${ENCDIR}/0872_QP29.log
    echo "[INFO] 0872_QP29 encoded"
    rm -f ${DECDIR}/0872_QP29.log; # force decode
 else
    echo "[CACHED] 0872_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP29.log ]; then
    if [ -f ${ENCDIR}/0872_QP29.bin -a -f ${ENCDIR}/0872_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP29.log; then
        $DEC -b ${ENCDIR}/0872_QP29.bin --DumpBasename=${DUMPDIR}/0872_QP29 $OPTDEC  > ${DECDIR}/0872_QP29.log
        echo "[INFO] 0872_QP29 decoded"
      else
        echo "[INFO] 0872_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP29 already decoded";
 fi
fi

if (( $1 == 715 )); then
 if [ ! -f ${ENCDIR}/0872_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP32.bin $OPTENC > ${ENCDIR}/0872_QP32.log
    echo "[INFO] 0872_QP32 encoded"
    rm -f ${DECDIR}/0872_QP32.log; # force decode
 else
    echo "[CACHED] 0872_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP32.log ]; then
    if [ -f ${ENCDIR}/0872_QP32.bin -a -f ${ENCDIR}/0872_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP32.log; then
        $DEC -b ${ENCDIR}/0872_QP32.bin --DumpBasename=${DUMPDIR}/0872_QP32 $OPTDEC  > ${DECDIR}/0872_QP32.log
        echo "[INFO] 0872_QP32 decoded"
      else
        echo "[INFO] 0872_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP32 already decoded";
 fi
fi

if (( $1 == 716 )); then
 if [ ! -f ${ENCDIR}/0872_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP34.bin $OPTENC > ${ENCDIR}/0872_QP34.log
    echo "[INFO] 0872_QP34 encoded"
    rm -f ${DECDIR}/0872_QP34.log; # force decode
 else
    echo "[CACHED] 0872_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP34.log ]; then
    if [ -f ${ENCDIR}/0872_QP34.bin -a -f ${ENCDIR}/0872_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP34.log; then
        $DEC -b ${ENCDIR}/0872_QP34.bin --DumpBasename=${DUMPDIR}/0872_QP34 $OPTDEC  > ${DECDIR}/0872_QP34.log
        echo "[INFO] 0872_QP34 decoded"
      else
        echo "[INFO] 0872_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP34 already decoded";
 fi
fi

if (( $1 == 717 )); then
 if [ ! -f ${ENCDIR}/0872_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP37.bin $OPTENC > ${ENCDIR}/0872_QP37.log
    echo "[INFO] 0872_QP37 encoded"
    rm -f ${DECDIR}/0872_QP37.log; # force decode
 else
    echo "[CACHED] 0872_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP37.log ]; then
    if [ -f ${ENCDIR}/0872_QP37.bin -a -f ${ENCDIR}/0872_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP37.log; then
        $DEC -b ${ENCDIR}/0872_QP37.bin --DumpBasename=${DUMPDIR}/0872_QP37 $OPTDEC  > ${DECDIR}/0872_QP37.log
        echo "[INFO] 0872_QP37 decoded"
      else
        echo "[INFO] 0872_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP37 already decoded";
 fi
fi

if (( $1 == 718 )); then
 if [ ! -f ${ENCDIR}/0872_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP39.bin $OPTENC > ${ENCDIR}/0872_QP39.log
    echo "[INFO] 0872_QP39 encoded"
    rm -f ${DECDIR}/0872_QP39.log; # force decode
 else
    echo "[CACHED] 0872_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP39.log ]; then
    if [ -f ${ENCDIR}/0872_QP39.bin -a -f ${ENCDIR}/0872_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP39.log; then
        $DEC -b ${ENCDIR}/0872_QP39.bin --DumpBasename=${DUMPDIR}/0872_QP39 $OPTDEC  > ${DECDIR}/0872_QP39.log
        echo "[INFO] 0872_QP39 decoded"
      else
        echo "[INFO] 0872_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP39 already decoded";
 fi
fi

if (( $1 == 719 )); then
 if [ ! -f ${ENCDIR}/0872_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0872.cfg -i ${YUVDIR}/0872.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0872_QP42.bin $OPTENC > ${ENCDIR}/0872_QP42.log
    echo "[INFO] 0872_QP42 encoded"
    rm -f ${DECDIR}/0872_QP42.log; # force decode
 else
    echo "[CACHED] 0872_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0872_QP42.log ]; then
    if [ -f ${ENCDIR}/0872_QP42.bin -a -f ${ENCDIR}/0872_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0872_QP42.log; then
        $DEC -b ${ENCDIR}/0872_QP42.bin --DumpBasename=${DUMPDIR}/0872_QP42 $OPTDEC  > ${DECDIR}/0872_QP42.log
        echo "[INFO] 0872_QP42 decoded"
      else
        echo "[INFO] 0872_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0872_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0872_QP42 already decoded";
 fi
fi

if (( $1 == 720 )); then
 if [ ! -f ${ENCDIR}/0873_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP19.bin $OPTENC > ${ENCDIR}/0873_QP19.log
    echo "[INFO] 0873_QP19 encoded"
    rm -f ${DECDIR}/0873_QP19.log; # force decode
 else
    echo "[CACHED] 0873_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP19.log ]; then
    if [ -f ${ENCDIR}/0873_QP19.bin -a -f ${ENCDIR}/0873_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP19.log; then
        $DEC -b ${ENCDIR}/0873_QP19.bin --DumpBasename=${DUMPDIR}/0873_QP19 $OPTDEC  > ${DECDIR}/0873_QP19.log
        echo "[INFO] 0873_QP19 decoded"
      else
        echo "[INFO] 0873_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP19 already decoded";
 fi
fi

if (( $1 == 721 )); then
 if [ ! -f ${ENCDIR}/0873_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP22.bin $OPTENC > ${ENCDIR}/0873_QP22.log
    echo "[INFO] 0873_QP22 encoded"
    rm -f ${DECDIR}/0873_QP22.log; # force decode
 else
    echo "[CACHED] 0873_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP22.log ]; then
    if [ -f ${ENCDIR}/0873_QP22.bin -a -f ${ENCDIR}/0873_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP22.log; then
        $DEC -b ${ENCDIR}/0873_QP22.bin --DumpBasename=${DUMPDIR}/0873_QP22 $OPTDEC  > ${DECDIR}/0873_QP22.log
        echo "[INFO] 0873_QP22 decoded"
      else
        echo "[INFO] 0873_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP22 already decoded";
 fi
fi

if (( $1 == 722 )); then
 if [ ! -f ${ENCDIR}/0873_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP24.bin $OPTENC > ${ENCDIR}/0873_QP24.log
    echo "[INFO] 0873_QP24 encoded"
    rm -f ${DECDIR}/0873_QP24.log; # force decode
 else
    echo "[CACHED] 0873_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP24.log ]; then
    if [ -f ${ENCDIR}/0873_QP24.bin -a -f ${ENCDIR}/0873_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP24.log; then
        $DEC -b ${ENCDIR}/0873_QP24.bin --DumpBasename=${DUMPDIR}/0873_QP24 $OPTDEC  > ${DECDIR}/0873_QP24.log
        echo "[INFO] 0873_QP24 decoded"
      else
        echo "[INFO] 0873_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP24 already decoded";
 fi
fi

if (( $1 == 723 )); then
 if [ ! -f ${ENCDIR}/0873_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP27.bin $OPTENC > ${ENCDIR}/0873_QP27.log
    echo "[INFO] 0873_QP27 encoded"
    rm -f ${DECDIR}/0873_QP27.log; # force decode
 else
    echo "[CACHED] 0873_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP27.log ]; then
    if [ -f ${ENCDIR}/0873_QP27.bin -a -f ${ENCDIR}/0873_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP27.log; then
        $DEC -b ${ENCDIR}/0873_QP27.bin --DumpBasename=${DUMPDIR}/0873_QP27 $OPTDEC  > ${DECDIR}/0873_QP27.log
        echo "[INFO] 0873_QP27 decoded"
      else
        echo "[INFO] 0873_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP27 already decoded";
 fi
fi

if (( $1 == 724 )); then
 if [ ! -f ${ENCDIR}/0873_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP29.bin $OPTENC > ${ENCDIR}/0873_QP29.log
    echo "[INFO] 0873_QP29 encoded"
    rm -f ${DECDIR}/0873_QP29.log; # force decode
 else
    echo "[CACHED] 0873_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP29.log ]; then
    if [ -f ${ENCDIR}/0873_QP29.bin -a -f ${ENCDIR}/0873_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP29.log; then
        $DEC -b ${ENCDIR}/0873_QP29.bin --DumpBasename=${DUMPDIR}/0873_QP29 $OPTDEC  > ${DECDIR}/0873_QP29.log
        echo "[INFO] 0873_QP29 decoded"
      else
        echo "[INFO] 0873_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP29 already decoded";
 fi
fi

if (( $1 == 725 )); then
 if [ ! -f ${ENCDIR}/0873_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP32.bin $OPTENC > ${ENCDIR}/0873_QP32.log
    echo "[INFO] 0873_QP32 encoded"
    rm -f ${DECDIR}/0873_QP32.log; # force decode
 else
    echo "[CACHED] 0873_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP32.log ]; then
    if [ -f ${ENCDIR}/0873_QP32.bin -a -f ${ENCDIR}/0873_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP32.log; then
        $DEC -b ${ENCDIR}/0873_QP32.bin --DumpBasename=${DUMPDIR}/0873_QP32 $OPTDEC  > ${DECDIR}/0873_QP32.log
        echo "[INFO] 0873_QP32 decoded"
      else
        echo "[INFO] 0873_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP32 already decoded";
 fi
fi

if (( $1 == 726 )); then
 if [ ! -f ${ENCDIR}/0873_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP34.bin $OPTENC > ${ENCDIR}/0873_QP34.log
    echo "[INFO] 0873_QP34 encoded"
    rm -f ${DECDIR}/0873_QP34.log; # force decode
 else
    echo "[CACHED] 0873_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP34.log ]; then
    if [ -f ${ENCDIR}/0873_QP34.bin -a -f ${ENCDIR}/0873_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP34.log; then
        $DEC -b ${ENCDIR}/0873_QP34.bin --DumpBasename=${DUMPDIR}/0873_QP34 $OPTDEC  > ${DECDIR}/0873_QP34.log
        echo "[INFO] 0873_QP34 decoded"
      else
        echo "[INFO] 0873_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP34 already decoded";
 fi
fi

if (( $1 == 727 )); then
 if [ ! -f ${ENCDIR}/0873_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP37.bin $OPTENC > ${ENCDIR}/0873_QP37.log
    echo "[INFO] 0873_QP37 encoded"
    rm -f ${DECDIR}/0873_QP37.log; # force decode
 else
    echo "[CACHED] 0873_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP37.log ]; then
    if [ -f ${ENCDIR}/0873_QP37.bin -a -f ${ENCDIR}/0873_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP37.log; then
        $DEC -b ${ENCDIR}/0873_QP37.bin --DumpBasename=${DUMPDIR}/0873_QP37 $OPTDEC  > ${DECDIR}/0873_QP37.log
        echo "[INFO] 0873_QP37 decoded"
      else
        echo "[INFO] 0873_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP37 already decoded";
 fi
fi

if (( $1 == 728 )); then
 if [ ! -f ${ENCDIR}/0873_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP39.bin $OPTENC > ${ENCDIR}/0873_QP39.log
    echo "[INFO] 0873_QP39 encoded"
    rm -f ${DECDIR}/0873_QP39.log; # force decode
 else
    echo "[CACHED] 0873_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP39.log ]; then
    if [ -f ${ENCDIR}/0873_QP39.bin -a -f ${ENCDIR}/0873_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP39.log; then
        $DEC -b ${ENCDIR}/0873_QP39.bin --DumpBasename=${DUMPDIR}/0873_QP39 $OPTDEC  > ${DECDIR}/0873_QP39.log
        echo "[INFO] 0873_QP39 decoded"
      else
        echo "[INFO] 0873_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP39 already decoded";
 fi
fi

if (( $1 == 729 )); then
 if [ ! -f ${ENCDIR}/0873_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0873.cfg -i ${YUVDIR}/0873.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0873_QP42.bin $OPTENC > ${ENCDIR}/0873_QP42.log
    echo "[INFO] 0873_QP42 encoded"
    rm -f ${DECDIR}/0873_QP42.log; # force decode
 else
    echo "[CACHED] 0873_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0873_QP42.log ]; then
    if [ -f ${ENCDIR}/0873_QP42.bin -a -f ${ENCDIR}/0873_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0873_QP42.log; then
        $DEC -b ${ENCDIR}/0873_QP42.bin --DumpBasename=${DUMPDIR}/0873_QP42 $OPTDEC  > ${DECDIR}/0873_QP42.log
        echo "[INFO] 0873_QP42 decoded"
      else
        echo "[INFO] 0873_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0873_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0873_QP42 already decoded";
 fi
fi

if (( $1 == 730 )); then
 if [ ! -f ${ENCDIR}/0874_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP19.bin $OPTENC > ${ENCDIR}/0874_QP19.log
    echo "[INFO] 0874_QP19 encoded"
    rm -f ${DECDIR}/0874_QP19.log; # force decode
 else
    echo "[CACHED] 0874_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP19.log ]; then
    if [ -f ${ENCDIR}/0874_QP19.bin -a -f ${ENCDIR}/0874_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP19.log; then
        $DEC -b ${ENCDIR}/0874_QP19.bin --DumpBasename=${DUMPDIR}/0874_QP19 $OPTDEC  > ${DECDIR}/0874_QP19.log
        echo "[INFO] 0874_QP19 decoded"
      else
        echo "[INFO] 0874_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP19 already decoded";
 fi
fi

if (( $1 == 731 )); then
 if [ ! -f ${ENCDIR}/0874_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP22.bin $OPTENC > ${ENCDIR}/0874_QP22.log
    echo "[INFO] 0874_QP22 encoded"
    rm -f ${DECDIR}/0874_QP22.log; # force decode
 else
    echo "[CACHED] 0874_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP22.log ]; then
    if [ -f ${ENCDIR}/0874_QP22.bin -a -f ${ENCDIR}/0874_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP22.log; then
        $DEC -b ${ENCDIR}/0874_QP22.bin --DumpBasename=${DUMPDIR}/0874_QP22 $OPTDEC  > ${DECDIR}/0874_QP22.log
        echo "[INFO] 0874_QP22 decoded"
      else
        echo "[INFO] 0874_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP22 already decoded";
 fi
fi

if (( $1 == 732 )); then
 if [ ! -f ${ENCDIR}/0874_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP24.bin $OPTENC > ${ENCDIR}/0874_QP24.log
    echo "[INFO] 0874_QP24 encoded"
    rm -f ${DECDIR}/0874_QP24.log; # force decode
 else
    echo "[CACHED] 0874_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP24.log ]; then
    if [ -f ${ENCDIR}/0874_QP24.bin -a -f ${ENCDIR}/0874_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP24.log; then
        $DEC -b ${ENCDIR}/0874_QP24.bin --DumpBasename=${DUMPDIR}/0874_QP24 $OPTDEC  > ${DECDIR}/0874_QP24.log
        echo "[INFO] 0874_QP24 decoded"
      else
        echo "[INFO] 0874_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP24 already decoded";
 fi
fi

if (( $1 == 733 )); then
 if [ ! -f ${ENCDIR}/0874_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP27.bin $OPTENC > ${ENCDIR}/0874_QP27.log
    echo "[INFO] 0874_QP27 encoded"
    rm -f ${DECDIR}/0874_QP27.log; # force decode
 else
    echo "[CACHED] 0874_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP27.log ]; then
    if [ -f ${ENCDIR}/0874_QP27.bin -a -f ${ENCDIR}/0874_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP27.log; then
        $DEC -b ${ENCDIR}/0874_QP27.bin --DumpBasename=${DUMPDIR}/0874_QP27 $OPTDEC  > ${DECDIR}/0874_QP27.log
        echo "[INFO] 0874_QP27 decoded"
      else
        echo "[INFO] 0874_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP27 already decoded";
 fi
fi

if (( $1 == 734 )); then
 if [ ! -f ${ENCDIR}/0874_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP29.bin $OPTENC > ${ENCDIR}/0874_QP29.log
    echo "[INFO] 0874_QP29 encoded"
    rm -f ${DECDIR}/0874_QP29.log; # force decode
 else
    echo "[CACHED] 0874_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP29.log ]; then
    if [ -f ${ENCDIR}/0874_QP29.bin -a -f ${ENCDIR}/0874_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP29.log; then
        $DEC -b ${ENCDIR}/0874_QP29.bin --DumpBasename=${DUMPDIR}/0874_QP29 $OPTDEC  > ${DECDIR}/0874_QP29.log
        echo "[INFO] 0874_QP29 decoded"
      else
        echo "[INFO] 0874_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP29 already decoded";
 fi
fi

if (( $1 == 735 )); then
 if [ ! -f ${ENCDIR}/0874_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP32.bin $OPTENC > ${ENCDIR}/0874_QP32.log
    echo "[INFO] 0874_QP32 encoded"
    rm -f ${DECDIR}/0874_QP32.log; # force decode
 else
    echo "[CACHED] 0874_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP32.log ]; then
    if [ -f ${ENCDIR}/0874_QP32.bin -a -f ${ENCDIR}/0874_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP32.log; then
        $DEC -b ${ENCDIR}/0874_QP32.bin --DumpBasename=${DUMPDIR}/0874_QP32 $OPTDEC  > ${DECDIR}/0874_QP32.log
        echo "[INFO] 0874_QP32 decoded"
      else
        echo "[INFO] 0874_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP32 already decoded";
 fi
fi

if (( $1 == 736 )); then
 if [ ! -f ${ENCDIR}/0874_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP34.bin $OPTENC > ${ENCDIR}/0874_QP34.log
    echo "[INFO] 0874_QP34 encoded"
    rm -f ${DECDIR}/0874_QP34.log; # force decode
 else
    echo "[CACHED] 0874_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP34.log ]; then
    if [ -f ${ENCDIR}/0874_QP34.bin -a -f ${ENCDIR}/0874_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP34.log; then
        $DEC -b ${ENCDIR}/0874_QP34.bin --DumpBasename=${DUMPDIR}/0874_QP34 $OPTDEC  > ${DECDIR}/0874_QP34.log
        echo "[INFO] 0874_QP34 decoded"
      else
        echo "[INFO] 0874_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP34 already decoded";
 fi
fi

if (( $1 == 737 )); then
 if [ ! -f ${ENCDIR}/0874_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP37.bin $OPTENC > ${ENCDIR}/0874_QP37.log
    echo "[INFO] 0874_QP37 encoded"
    rm -f ${DECDIR}/0874_QP37.log; # force decode
 else
    echo "[CACHED] 0874_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP37.log ]; then
    if [ -f ${ENCDIR}/0874_QP37.bin -a -f ${ENCDIR}/0874_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP37.log; then
        $DEC -b ${ENCDIR}/0874_QP37.bin --DumpBasename=${DUMPDIR}/0874_QP37 $OPTDEC  > ${DECDIR}/0874_QP37.log
        echo "[INFO] 0874_QP37 decoded"
      else
        echo "[INFO] 0874_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP37 already decoded";
 fi
fi

if (( $1 == 738 )); then
 if [ ! -f ${ENCDIR}/0874_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP39.bin $OPTENC > ${ENCDIR}/0874_QP39.log
    echo "[INFO] 0874_QP39 encoded"
    rm -f ${DECDIR}/0874_QP39.log; # force decode
 else
    echo "[CACHED] 0874_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP39.log ]; then
    if [ -f ${ENCDIR}/0874_QP39.bin -a -f ${ENCDIR}/0874_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP39.log; then
        $DEC -b ${ENCDIR}/0874_QP39.bin --DumpBasename=${DUMPDIR}/0874_QP39 $OPTDEC  > ${DECDIR}/0874_QP39.log
        echo "[INFO] 0874_QP39 decoded"
      else
        echo "[INFO] 0874_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP39 already decoded";
 fi
fi

if (( $1 == 739 )); then
 if [ ! -f ${ENCDIR}/0874_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0874.cfg -i ${YUVDIR}/0874.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0874_QP42.bin $OPTENC > ${ENCDIR}/0874_QP42.log
    echo "[INFO] 0874_QP42 encoded"
    rm -f ${DECDIR}/0874_QP42.log; # force decode
 else
    echo "[CACHED] 0874_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0874_QP42.log ]; then
    if [ -f ${ENCDIR}/0874_QP42.bin -a -f ${ENCDIR}/0874_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0874_QP42.log; then
        $DEC -b ${ENCDIR}/0874_QP42.bin --DumpBasename=${DUMPDIR}/0874_QP42 $OPTDEC  > ${DECDIR}/0874_QP42.log
        echo "[INFO] 0874_QP42 decoded"
      else
        echo "[INFO] 0874_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0874_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0874_QP42 already decoded";
 fi
fi

if (( $1 == 740 )); then
 if [ ! -f ${ENCDIR}/0875_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP19.bin $OPTENC > ${ENCDIR}/0875_QP19.log
    echo "[INFO] 0875_QP19 encoded"
    rm -f ${DECDIR}/0875_QP19.log; # force decode
 else
    echo "[CACHED] 0875_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP19.log ]; then
    if [ -f ${ENCDIR}/0875_QP19.bin -a -f ${ENCDIR}/0875_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP19.log; then
        $DEC -b ${ENCDIR}/0875_QP19.bin --DumpBasename=${DUMPDIR}/0875_QP19 $OPTDEC  > ${DECDIR}/0875_QP19.log
        echo "[INFO] 0875_QP19 decoded"
      else
        echo "[INFO] 0875_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP19 already decoded";
 fi
fi

if (( $1 == 741 )); then
 if [ ! -f ${ENCDIR}/0875_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP22.bin $OPTENC > ${ENCDIR}/0875_QP22.log
    echo "[INFO] 0875_QP22 encoded"
    rm -f ${DECDIR}/0875_QP22.log; # force decode
 else
    echo "[CACHED] 0875_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP22.log ]; then
    if [ -f ${ENCDIR}/0875_QP22.bin -a -f ${ENCDIR}/0875_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP22.log; then
        $DEC -b ${ENCDIR}/0875_QP22.bin --DumpBasename=${DUMPDIR}/0875_QP22 $OPTDEC  > ${DECDIR}/0875_QP22.log
        echo "[INFO] 0875_QP22 decoded"
      else
        echo "[INFO] 0875_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP22 already decoded";
 fi
fi

if (( $1 == 742 )); then
 if [ ! -f ${ENCDIR}/0875_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP24.bin $OPTENC > ${ENCDIR}/0875_QP24.log
    echo "[INFO] 0875_QP24 encoded"
    rm -f ${DECDIR}/0875_QP24.log; # force decode
 else
    echo "[CACHED] 0875_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP24.log ]; then
    if [ -f ${ENCDIR}/0875_QP24.bin -a -f ${ENCDIR}/0875_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP24.log; then
        $DEC -b ${ENCDIR}/0875_QP24.bin --DumpBasename=${DUMPDIR}/0875_QP24 $OPTDEC  > ${DECDIR}/0875_QP24.log
        echo "[INFO] 0875_QP24 decoded"
      else
        echo "[INFO] 0875_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP24 already decoded";
 fi
fi

if (( $1 == 743 )); then
 if [ ! -f ${ENCDIR}/0875_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP27.bin $OPTENC > ${ENCDIR}/0875_QP27.log
    echo "[INFO] 0875_QP27 encoded"
    rm -f ${DECDIR}/0875_QP27.log; # force decode
 else
    echo "[CACHED] 0875_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP27.log ]; then
    if [ -f ${ENCDIR}/0875_QP27.bin -a -f ${ENCDIR}/0875_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP27.log; then
        $DEC -b ${ENCDIR}/0875_QP27.bin --DumpBasename=${DUMPDIR}/0875_QP27 $OPTDEC  > ${DECDIR}/0875_QP27.log
        echo "[INFO] 0875_QP27 decoded"
      else
        echo "[INFO] 0875_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP27 already decoded";
 fi
fi

if (( $1 == 744 )); then
 if [ ! -f ${ENCDIR}/0875_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP29.bin $OPTENC > ${ENCDIR}/0875_QP29.log
    echo "[INFO] 0875_QP29 encoded"
    rm -f ${DECDIR}/0875_QP29.log; # force decode
 else
    echo "[CACHED] 0875_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP29.log ]; then
    if [ -f ${ENCDIR}/0875_QP29.bin -a -f ${ENCDIR}/0875_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP29.log; then
        $DEC -b ${ENCDIR}/0875_QP29.bin --DumpBasename=${DUMPDIR}/0875_QP29 $OPTDEC  > ${DECDIR}/0875_QP29.log
        echo "[INFO] 0875_QP29 decoded"
      else
        echo "[INFO] 0875_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP29 already decoded";
 fi
fi

if (( $1 == 745 )); then
 if [ ! -f ${ENCDIR}/0875_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP32.bin $OPTENC > ${ENCDIR}/0875_QP32.log
    echo "[INFO] 0875_QP32 encoded"
    rm -f ${DECDIR}/0875_QP32.log; # force decode
 else
    echo "[CACHED] 0875_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP32.log ]; then
    if [ -f ${ENCDIR}/0875_QP32.bin -a -f ${ENCDIR}/0875_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP32.log; then
        $DEC -b ${ENCDIR}/0875_QP32.bin --DumpBasename=${DUMPDIR}/0875_QP32 $OPTDEC  > ${DECDIR}/0875_QP32.log
        echo "[INFO] 0875_QP32 decoded"
      else
        echo "[INFO] 0875_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP32 already decoded";
 fi
fi

if (( $1 == 746 )); then
 if [ ! -f ${ENCDIR}/0875_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP34.bin $OPTENC > ${ENCDIR}/0875_QP34.log
    echo "[INFO] 0875_QP34 encoded"
    rm -f ${DECDIR}/0875_QP34.log; # force decode
 else
    echo "[CACHED] 0875_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP34.log ]; then
    if [ -f ${ENCDIR}/0875_QP34.bin -a -f ${ENCDIR}/0875_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP34.log; then
        $DEC -b ${ENCDIR}/0875_QP34.bin --DumpBasename=${DUMPDIR}/0875_QP34 $OPTDEC  > ${DECDIR}/0875_QP34.log
        echo "[INFO] 0875_QP34 decoded"
      else
        echo "[INFO] 0875_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP34 already decoded";
 fi
fi

if (( $1 == 747 )); then
 if [ ! -f ${ENCDIR}/0875_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP37.bin $OPTENC > ${ENCDIR}/0875_QP37.log
    echo "[INFO] 0875_QP37 encoded"
    rm -f ${DECDIR}/0875_QP37.log; # force decode
 else
    echo "[CACHED] 0875_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP37.log ]; then
    if [ -f ${ENCDIR}/0875_QP37.bin -a -f ${ENCDIR}/0875_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP37.log; then
        $DEC -b ${ENCDIR}/0875_QP37.bin --DumpBasename=${DUMPDIR}/0875_QP37 $OPTDEC  > ${DECDIR}/0875_QP37.log
        echo "[INFO] 0875_QP37 decoded"
      else
        echo "[INFO] 0875_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP37 already decoded";
 fi
fi

if (( $1 == 748 )); then
 if [ ! -f ${ENCDIR}/0875_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP39.bin $OPTENC > ${ENCDIR}/0875_QP39.log
    echo "[INFO] 0875_QP39 encoded"
    rm -f ${DECDIR}/0875_QP39.log; # force decode
 else
    echo "[CACHED] 0875_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP39.log ]; then
    if [ -f ${ENCDIR}/0875_QP39.bin -a -f ${ENCDIR}/0875_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP39.log; then
        $DEC -b ${ENCDIR}/0875_QP39.bin --DumpBasename=${DUMPDIR}/0875_QP39 $OPTDEC  > ${DECDIR}/0875_QP39.log
        echo "[INFO] 0875_QP39 decoded"
      else
        echo "[INFO] 0875_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP39 already decoded";
 fi
fi

if (( $1 == 749 )); then
 if [ ! -f ${ENCDIR}/0875_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0875.cfg -i ${YUVDIR}/0875.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0875_QP42.bin $OPTENC > ${ENCDIR}/0875_QP42.log
    echo "[INFO] 0875_QP42 encoded"
    rm -f ${DECDIR}/0875_QP42.log; # force decode
 else
    echo "[CACHED] 0875_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0875_QP42.log ]; then
    if [ -f ${ENCDIR}/0875_QP42.bin -a -f ${ENCDIR}/0875_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0875_QP42.log; then
        $DEC -b ${ENCDIR}/0875_QP42.bin --DumpBasename=${DUMPDIR}/0875_QP42 $OPTDEC  > ${DECDIR}/0875_QP42.log
        echo "[INFO] 0875_QP42 decoded"
      else
        echo "[INFO] 0875_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0875_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0875_QP42 already decoded";
 fi
fi

if (( $1 == 750 )); then
 if [ ! -f ${ENCDIR}/0876_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP19.bin $OPTENC > ${ENCDIR}/0876_QP19.log
    echo "[INFO] 0876_QP19 encoded"
    rm -f ${DECDIR}/0876_QP19.log; # force decode
 else
    echo "[CACHED] 0876_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP19.log ]; then
    if [ -f ${ENCDIR}/0876_QP19.bin -a -f ${ENCDIR}/0876_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP19.log; then
        $DEC -b ${ENCDIR}/0876_QP19.bin --DumpBasename=${DUMPDIR}/0876_QP19 $OPTDEC  > ${DECDIR}/0876_QP19.log
        echo "[INFO] 0876_QP19 decoded"
      else
        echo "[INFO] 0876_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP19 already decoded";
 fi
fi

if (( $1 == 751 )); then
 if [ ! -f ${ENCDIR}/0876_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP22.bin $OPTENC > ${ENCDIR}/0876_QP22.log
    echo "[INFO] 0876_QP22 encoded"
    rm -f ${DECDIR}/0876_QP22.log; # force decode
 else
    echo "[CACHED] 0876_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP22.log ]; then
    if [ -f ${ENCDIR}/0876_QP22.bin -a -f ${ENCDIR}/0876_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP22.log; then
        $DEC -b ${ENCDIR}/0876_QP22.bin --DumpBasename=${DUMPDIR}/0876_QP22 $OPTDEC  > ${DECDIR}/0876_QP22.log
        echo "[INFO] 0876_QP22 decoded"
      else
        echo "[INFO] 0876_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP22 already decoded";
 fi
fi

if (( $1 == 752 )); then
 if [ ! -f ${ENCDIR}/0876_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP24.bin $OPTENC > ${ENCDIR}/0876_QP24.log
    echo "[INFO] 0876_QP24 encoded"
    rm -f ${DECDIR}/0876_QP24.log; # force decode
 else
    echo "[CACHED] 0876_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP24.log ]; then
    if [ -f ${ENCDIR}/0876_QP24.bin -a -f ${ENCDIR}/0876_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP24.log; then
        $DEC -b ${ENCDIR}/0876_QP24.bin --DumpBasename=${DUMPDIR}/0876_QP24 $OPTDEC  > ${DECDIR}/0876_QP24.log
        echo "[INFO] 0876_QP24 decoded"
      else
        echo "[INFO] 0876_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP24 already decoded";
 fi
fi

if (( $1 == 753 )); then
 if [ ! -f ${ENCDIR}/0876_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP27.bin $OPTENC > ${ENCDIR}/0876_QP27.log
    echo "[INFO] 0876_QP27 encoded"
    rm -f ${DECDIR}/0876_QP27.log; # force decode
 else
    echo "[CACHED] 0876_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP27.log ]; then
    if [ -f ${ENCDIR}/0876_QP27.bin -a -f ${ENCDIR}/0876_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP27.log; then
        $DEC -b ${ENCDIR}/0876_QP27.bin --DumpBasename=${DUMPDIR}/0876_QP27 $OPTDEC  > ${DECDIR}/0876_QP27.log
        echo "[INFO] 0876_QP27 decoded"
      else
        echo "[INFO] 0876_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP27 already decoded";
 fi
fi

if (( $1 == 754 )); then
 if [ ! -f ${ENCDIR}/0876_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP29.bin $OPTENC > ${ENCDIR}/0876_QP29.log
    echo "[INFO] 0876_QP29 encoded"
    rm -f ${DECDIR}/0876_QP29.log; # force decode
 else
    echo "[CACHED] 0876_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP29.log ]; then
    if [ -f ${ENCDIR}/0876_QP29.bin -a -f ${ENCDIR}/0876_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP29.log; then
        $DEC -b ${ENCDIR}/0876_QP29.bin --DumpBasename=${DUMPDIR}/0876_QP29 $OPTDEC  > ${DECDIR}/0876_QP29.log
        echo "[INFO] 0876_QP29 decoded"
      else
        echo "[INFO] 0876_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP29 already decoded";
 fi
fi

if (( $1 == 755 )); then
 if [ ! -f ${ENCDIR}/0876_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP32.bin $OPTENC > ${ENCDIR}/0876_QP32.log
    echo "[INFO] 0876_QP32 encoded"
    rm -f ${DECDIR}/0876_QP32.log; # force decode
 else
    echo "[CACHED] 0876_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP32.log ]; then
    if [ -f ${ENCDIR}/0876_QP32.bin -a -f ${ENCDIR}/0876_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP32.log; then
        $DEC -b ${ENCDIR}/0876_QP32.bin --DumpBasename=${DUMPDIR}/0876_QP32 $OPTDEC  > ${DECDIR}/0876_QP32.log
        echo "[INFO] 0876_QP32 decoded"
      else
        echo "[INFO] 0876_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP32 already decoded";
 fi
fi

if (( $1 == 756 )); then
 if [ ! -f ${ENCDIR}/0876_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP34.bin $OPTENC > ${ENCDIR}/0876_QP34.log
    echo "[INFO] 0876_QP34 encoded"
    rm -f ${DECDIR}/0876_QP34.log; # force decode
 else
    echo "[CACHED] 0876_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP34.log ]; then
    if [ -f ${ENCDIR}/0876_QP34.bin -a -f ${ENCDIR}/0876_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP34.log; then
        $DEC -b ${ENCDIR}/0876_QP34.bin --DumpBasename=${DUMPDIR}/0876_QP34 $OPTDEC  > ${DECDIR}/0876_QP34.log
        echo "[INFO] 0876_QP34 decoded"
      else
        echo "[INFO] 0876_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP34 already decoded";
 fi
fi

if (( $1 == 757 )); then
 if [ ! -f ${ENCDIR}/0876_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP37.bin $OPTENC > ${ENCDIR}/0876_QP37.log
    echo "[INFO] 0876_QP37 encoded"
    rm -f ${DECDIR}/0876_QP37.log; # force decode
 else
    echo "[CACHED] 0876_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP37.log ]; then
    if [ -f ${ENCDIR}/0876_QP37.bin -a -f ${ENCDIR}/0876_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP37.log; then
        $DEC -b ${ENCDIR}/0876_QP37.bin --DumpBasename=${DUMPDIR}/0876_QP37 $OPTDEC  > ${DECDIR}/0876_QP37.log
        echo "[INFO] 0876_QP37 decoded"
      else
        echo "[INFO] 0876_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP37 already decoded";
 fi
fi

if (( $1 == 758 )); then
 if [ ! -f ${ENCDIR}/0876_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP39.bin $OPTENC > ${ENCDIR}/0876_QP39.log
    echo "[INFO] 0876_QP39 encoded"
    rm -f ${DECDIR}/0876_QP39.log; # force decode
 else
    echo "[CACHED] 0876_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP39.log ]; then
    if [ -f ${ENCDIR}/0876_QP39.bin -a -f ${ENCDIR}/0876_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP39.log; then
        $DEC -b ${ENCDIR}/0876_QP39.bin --DumpBasename=${DUMPDIR}/0876_QP39 $OPTDEC  > ${DECDIR}/0876_QP39.log
        echo "[INFO] 0876_QP39 decoded"
      else
        echo "[INFO] 0876_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP39 already decoded";
 fi
fi

if (( $1 == 759 )); then
 if [ ! -f ${ENCDIR}/0876_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0876.cfg -i ${YUVDIR}/0876.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0876_QP42.bin $OPTENC > ${ENCDIR}/0876_QP42.log
    echo "[INFO] 0876_QP42 encoded"
    rm -f ${DECDIR}/0876_QP42.log; # force decode
 else
    echo "[CACHED] 0876_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0876_QP42.log ]; then
    if [ -f ${ENCDIR}/0876_QP42.bin -a -f ${ENCDIR}/0876_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0876_QP42.log; then
        $DEC -b ${ENCDIR}/0876_QP42.bin --DumpBasename=${DUMPDIR}/0876_QP42 $OPTDEC  > ${DECDIR}/0876_QP42.log
        echo "[INFO] 0876_QP42 decoded"
      else
        echo "[INFO] 0876_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0876_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0876_QP42 already decoded";
 fi
fi

if (( $1 == 760 )); then
 if [ ! -f ${ENCDIR}/0877_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP19.bin $OPTENC > ${ENCDIR}/0877_QP19.log
    echo "[INFO] 0877_QP19 encoded"
    rm -f ${DECDIR}/0877_QP19.log; # force decode
 else
    echo "[CACHED] 0877_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP19.log ]; then
    if [ -f ${ENCDIR}/0877_QP19.bin -a -f ${ENCDIR}/0877_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP19.log; then
        $DEC -b ${ENCDIR}/0877_QP19.bin --DumpBasename=${DUMPDIR}/0877_QP19 $OPTDEC  > ${DECDIR}/0877_QP19.log
        echo "[INFO] 0877_QP19 decoded"
      else
        echo "[INFO] 0877_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP19 already decoded";
 fi
fi

if (( $1 == 761 )); then
 if [ ! -f ${ENCDIR}/0877_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP22.bin $OPTENC > ${ENCDIR}/0877_QP22.log
    echo "[INFO] 0877_QP22 encoded"
    rm -f ${DECDIR}/0877_QP22.log; # force decode
 else
    echo "[CACHED] 0877_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP22.log ]; then
    if [ -f ${ENCDIR}/0877_QP22.bin -a -f ${ENCDIR}/0877_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP22.log; then
        $DEC -b ${ENCDIR}/0877_QP22.bin --DumpBasename=${DUMPDIR}/0877_QP22 $OPTDEC  > ${DECDIR}/0877_QP22.log
        echo "[INFO] 0877_QP22 decoded"
      else
        echo "[INFO] 0877_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP22 already decoded";
 fi
fi

if (( $1 == 762 )); then
 if [ ! -f ${ENCDIR}/0877_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP24.bin $OPTENC > ${ENCDIR}/0877_QP24.log
    echo "[INFO] 0877_QP24 encoded"
    rm -f ${DECDIR}/0877_QP24.log; # force decode
 else
    echo "[CACHED] 0877_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP24.log ]; then
    if [ -f ${ENCDIR}/0877_QP24.bin -a -f ${ENCDIR}/0877_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP24.log; then
        $DEC -b ${ENCDIR}/0877_QP24.bin --DumpBasename=${DUMPDIR}/0877_QP24 $OPTDEC  > ${DECDIR}/0877_QP24.log
        echo "[INFO] 0877_QP24 decoded"
      else
        echo "[INFO] 0877_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP24 already decoded";
 fi
fi

if (( $1 == 763 )); then
 if [ ! -f ${ENCDIR}/0877_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP27.bin $OPTENC > ${ENCDIR}/0877_QP27.log
    echo "[INFO] 0877_QP27 encoded"
    rm -f ${DECDIR}/0877_QP27.log; # force decode
 else
    echo "[CACHED] 0877_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP27.log ]; then
    if [ -f ${ENCDIR}/0877_QP27.bin -a -f ${ENCDIR}/0877_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP27.log; then
        $DEC -b ${ENCDIR}/0877_QP27.bin --DumpBasename=${DUMPDIR}/0877_QP27 $OPTDEC  > ${DECDIR}/0877_QP27.log
        echo "[INFO] 0877_QP27 decoded"
      else
        echo "[INFO] 0877_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP27 already decoded";
 fi
fi

if (( $1 == 764 )); then
 if [ ! -f ${ENCDIR}/0877_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP29.bin $OPTENC > ${ENCDIR}/0877_QP29.log
    echo "[INFO] 0877_QP29 encoded"
    rm -f ${DECDIR}/0877_QP29.log; # force decode
 else
    echo "[CACHED] 0877_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP29.log ]; then
    if [ -f ${ENCDIR}/0877_QP29.bin -a -f ${ENCDIR}/0877_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP29.log; then
        $DEC -b ${ENCDIR}/0877_QP29.bin --DumpBasename=${DUMPDIR}/0877_QP29 $OPTDEC  > ${DECDIR}/0877_QP29.log
        echo "[INFO] 0877_QP29 decoded"
      else
        echo "[INFO] 0877_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP29 already decoded";
 fi
fi

if (( $1 == 765 )); then
 if [ ! -f ${ENCDIR}/0877_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP32.bin $OPTENC > ${ENCDIR}/0877_QP32.log
    echo "[INFO] 0877_QP32 encoded"
    rm -f ${DECDIR}/0877_QP32.log; # force decode
 else
    echo "[CACHED] 0877_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP32.log ]; then
    if [ -f ${ENCDIR}/0877_QP32.bin -a -f ${ENCDIR}/0877_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP32.log; then
        $DEC -b ${ENCDIR}/0877_QP32.bin --DumpBasename=${DUMPDIR}/0877_QP32 $OPTDEC  > ${DECDIR}/0877_QP32.log
        echo "[INFO] 0877_QP32 decoded"
      else
        echo "[INFO] 0877_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP32 already decoded";
 fi
fi

if (( $1 == 766 )); then
 if [ ! -f ${ENCDIR}/0877_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP34.bin $OPTENC > ${ENCDIR}/0877_QP34.log
    echo "[INFO] 0877_QP34 encoded"
    rm -f ${DECDIR}/0877_QP34.log; # force decode
 else
    echo "[CACHED] 0877_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP34.log ]; then
    if [ -f ${ENCDIR}/0877_QP34.bin -a -f ${ENCDIR}/0877_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP34.log; then
        $DEC -b ${ENCDIR}/0877_QP34.bin --DumpBasename=${DUMPDIR}/0877_QP34 $OPTDEC  > ${DECDIR}/0877_QP34.log
        echo "[INFO] 0877_QP34 decoded"
      else
        echo "[INFO] 0877_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP34 already decoded";
 fi
fi

if (( $1 == 767 )); then
 if [ ! -f ${ENCDIR}/0877_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP37.bin $OPTENC > ${ENCDIR}/0877_QP37.log
    echo "[INFO] 0877_QP37 encoded"
    rm -f ${DECDIR}/0877_QP37.log; # force decode
 else
    echo "[CACHED] 0877_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP37.log ]; then
    if [ -f ${ENCDIR}/0877_QP37.bin -a -f ${ENCDIR}/0877_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP37.log; then
        $DEC -b ${ENCDIR}/0877_QP37.bin --DumpBasename=${DUMPDIR}/0877_QP37 $OPTDEC  > ${DECDIR}/0877_QP37.log
        echo "[INFO] 0877_QP37 decoded"
      else
        echo "[INFO] 0877_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP37 already decoded";
 fi
fi

if (( $1 == 768 )); then
 if [ ! -f ${ENCDIR}/0877_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP39.bin $OPTENC > ${ENCDIR}/0877_QP39.log
    echo "[INFO] 0877_QP39 encoded"
    rm -f ${DECDIR}/0877_QP39.log; # force decode
 else
    echo "[CACHED] 0877_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP39.log ]; then
    if [ -f ${ENCDIR}/0877_QP39.bin -a -f ${ENCDIR}/0877_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP39.log; then
        $DEC -b ${ENCDIR}/0877_QP39.bin --DumpBasename=${DUMPDIR}/0877_QP39 $OPTDEC  > ${DECDIR}/0877_QP39.log
        echo "[INFO] 0877_QP39 decoded"
      else
        echo "[INFO] 0877_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP39 already decoded";
 fi
fi

if (( $1 == 769 )); then
 if [ ! -f ${ENCDIR}/0877_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0877.cfg -i ${YUVDIR}/0877.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0877_QP42.bin $OPTENC > ${ENCDIR}/0877_QP42.log
    echo "[INFO] 0877_QP42 encoded"
    rm -f ${DECDIR}/0877_QP42.log; # force decode
 else
    echo "[CACHED] 0877_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0877_QP42.log ]; then
    if [ -f ${ENCDIR}/0877_QP42.bin -a -f ${ENCDIR}/0877_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0877_QP42.log; then
        $DEC -b ${ENCDIR}/0877_QP42.bin --DumpBasename=${DUMPDIR}/0877_QP42 $OPTDEC  > ${DECDIR}/0877_QP42.log
        echo "[INFO] 0877_QP42 decoded"
      else
        echo "[INFO] 0877_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0877_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0877_QP42 already decoded";
 fi
fi

if (( $1 == 770 )); then
 if [ ! -f ${ENCDIR}/0878_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP19.bin $OPTENC > ${ENCDIR}/0878_QP19.log
    echo "[INFO] 0878_QP19 encoded"
    rm -f ${DECDIR}/0878_QP19.log; # force decode
 else
    echo "[CACHED] 0878_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP19.log ]; then
    if [ -f ${ENCDIR}/0878_QP19.bin -a -f ${ENCDIR}/0878_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP19.log; then
        $DEC -b ${ENCDIR}/0878_QP19.bin --DumpBasename=${DUMPDIR}/0878_QP19 $OPTDEC  > ${DECDIR}/0878_QP19.log
        echo "[INFO] 0878_QP19 decoded"
      else
        echo "[INFO] 0878_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP19 already decoded";
 fi
fi

if (( $1 == 771 )); then
 if [ ! -f ${ENCDIR}/0878_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP22.bin $OPTENC > ${ENCDIR}/0878_QP22.log
    echo "[INFO] 0878_QP22 encoded"
    rm -f ${DECDIR}/0878_QP22.log; # force decode
 else
    echo "[CACHED] 0878_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP22.log ]; then
    if [ -f ${ENCDIR}/0878_QP22.bin -a -f ${ENCDIR}/0878_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP22.log; then
        $DEC -b ${ENCDIR}/0878_QP22.bin --DumpBasename=${DUMPDIR}/0878_QP22 $OPTDEC  > ${DECDIR}/0878_QP22.log
        echo "[INFO] 0878_QP22 decoded"
      else
        echo "[INFO] 0878_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP22 already decoded";
 fi
fi

if (( $1 == 772 )); then
 if [ ! -f ${ENCDIR}/0878_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP24.bin $OPTENC > ${ENCDIR}/0878_QP24.log
    echo "[INFO] 0878_QP24 encoded"
    rm -f ${DECDIR}/0878_QP24.log; # force decode
 else
    echo "[CACHED] 0878_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP24.log ]; then
    if [ -f ${ENCDIR}/0878_QP24.bin -a -f ${ENCDIR}/0878_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP24.log; then
        $DEC -b ${ENCDIR}/0878_QP24.bin --DumpBasename=${DUMPDIR}/0878_QP24 $OPTDEC  > ${DECDIR}/0878_QP24.log
        echo "[INFO] 0878_QP24 decoded"
      else
        echo "[INFO] 0878_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP24 already decoded";
 fi
fi

if (( $1 == 773 )); then
 if [ ! -f ${ENCDIR}/0878_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP27.bin $OPTENC > ${ENCDIR}/0878_QP27.log
    echo "[INFO] 0878_QP27 encoded"
    rm -f ${DECDIR}/0878_QP27.log; # force decode
 else
    echo "[CACHED] 0878_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP27.log ]; then
    if [ -f ${ENCDIR}/0878_QP27.bin -a -f ${ENCDIR}/0878_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP27.log; then
        $DEC -b ${ENCDIR}/0878_QP27.bin --DumpBasename=${DUMPDIR}/0878_QP27 $OPTDEC  > ${DECDIR}/0878_QP27.log
        echo "[INFO] 0878_QP27 decoded"
      else
        echo "[INFO] 0878_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP27 already decoded";
 fi
fi

if (( $1 == 774 )); then
 if [ ! -f ${ENCDIR}/0878_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP29.bin $OPTENC > ${ENCDIR}/0878_QP29.log
    echo "[INFO] 0878_QP29 encoded"
    rm -f ${DECDIR}/0878_QP29.log; # force decode
 else
    echo "[CACHED] 0878_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP29.log ]; then
    if [ -f ${ENCDIR}/0878_QP29.bin -a -f ${ENCDIR}/0878_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP29.log; then
        $DEC -b ${ENCDIR}/0878_QP29.bin --DumpBasename=${DUMPDIR}/0878_QP29 $OPTDEC  > ${DECDIR}/0878_QP29.log
        echo "[INFO] 0878_QP29 decoded"
      else
        echo "[INFO] 0878_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP29 already decoded";
 fi
fi

if (( $1 == 775 )); then
 if [ ! -f ${ENCDIR}/0878_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP32.bin $OPTENC > ${ENCDIR}/0878_QP32.log
    echo "[INFO] 0878_QP32 encoded"
    rm -f ${DECDIR}/0878_QP32.log; # force decode
 else
    echo "[CACHED] 0878_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP32.log ]; then
    if [ -f ${ENCDIR}/0878_QP32.bin -a -f ${ENCDIR}/0878_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP32.log; then
        $DEC -b ${ENCDIR}/0878_QP32.bin --DumpBasename=${DUMPDIR}/0878_QP32 $OPTDEC  > ${DECDIR}/0878_QP32.log
        echo "[INFO] 0878_QP32 decoded"
      else
        echo "[INFO] 0878_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP32 already decoded";
 fi
fi

if (( $1 == 776 )); then
 if [ ! -f ${ENCDIR}/0878_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP34.bin $OPTENC > ${ENCDIR}/0878_QP34.log
    echo "[INFO] 0878_QP34 encoded"
    rm -f ${DECDIR}/0878_QP34.log; # force decode
 else
    echo "[CACHED] 0878_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP34.log ]; then
    if [ -f ${ENCDIR}/0878_QP34.bin -a -f ${ENCDIR}/0878_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP34.log; then
        $DEC -b ${ENCDIR}/0878_QP34.bin --DumpBasename=${DUMPDIR}/0878_QP34 $OPTDEC  > ${DECDIR}/0878_QP34.log
        echo "[INFO] 0878_QP34 decoded"
      else
        echo "[INFO] 0878_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP34 already decoded";
 fi
fi

if (( $1 == 777 )); then
 if [ ! -f ${ENCDIR}/0878_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP37.bin $OPTENC > ${ENCDIR}/0878_QP37.log
    echo "[INFO] 0878_QP37 encoded"
    rm -f ${DECDIR}/0878_QP37.log; # force decode
 else
    echo "[CACHED] 0878_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP37.log ]; then
    if [ -f ${ENCDIR}/0878_QP37.bin -a -f ${ENCDIR}/0878_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP37.log; then
        $DEC -b ${ENCDIR}/0878_QP37.bin --DumpBasename=${DUMPDIR}/0878_QP37 $OPTDEC  > ${DECDIR}/0878_QP37.log
        echo "[INFO] 0878_QP37 decoded"
      else
        echo "[INFO] 0878_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP37 already decoded";
 fi
fi

if (( $1 == 778 )); then
 if [ ! -f ${ENCDIR}/0878_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP39.bin $OPTENC > ${ENCDIR}/0878_QP39.log
    echo "[INFO] 0878_QP39 encoded"
    rm -f ${DECDIR}/0878_QP39.log; # force decode
 else
    echo "[CACHED] 0878_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP39.log ]; then
    if [ -f ${ENCDIR}/0878_QP39.bin -a -f ${ENCDIR}/0878_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP39.log; then
        $DEC -b ${ENCDIR}/0878_QP39.bin --DumpBasename=${DUMPDIR}/0878_QP39 $OPTDEC  > ${DECDIR}/0878_QP39.log
        echo "[INFO] 0878_QP39 decoded"
      else
        echo "[INFO] 0878_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP39 already decoded";
 fi
fi

if (( $1 == 779 )); then
 if [ ! -f ${ENCDIR}/0878_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0878.cfg -i ${YUVDIR}/0878.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0878_QP42.bin $OPTENC > ${ENCDIR}/0878_QP42.log
    echo "[INFO] 0878_QP42 encoded"
    rm -f ${DECDIR}/0878_QP42.log; # force decode
 else
    echo "[CACHED] 0878_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0878_QP42.log ]; then
    if [ -f ${ENCDIR}/0878_QP42.bin -a -f ${ENCDIR}/0878_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0878_QP42.log; then
        $DEC -b ${ENCDIR}/0878_QP42.bin --DumpBasename=${DUMPDIR}/0878_QP42 $OPTDEC  > ${DECDIR}/0878_QP42.log
        echo "[INFO] 0878_QP42 decoded"
      else
        echo "[INFO] 0878_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0878_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0878_QP42 already decoded";
 fi
fi

if (( $1 == 780 )); then
 if [ ! -f ${ENCDIR}/0879_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP19.bin $OPTENC > ${ENCDIR}/0879_QP19.log
    echo "[INFO] 0879_QP19 encoded"
    rm -f ${DECDIR}/0879_QP19.log; # force decode
 else
    echo "[CACHED] 0879_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP19.log ]; then
    if [ -f ${ENCDIR}/0879_QP19.bin -a -f ${ENCDIR}/0879_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP19.log; then
        $DEC -b ${ENCDIR}/0879_QP19.bin --DumpBasename=${DUMPDIR}/0879_QP19 $OPTDEC  > ${DECDIR}/0879_QP19.log
        echo "[INFO] 0879_QP19 decoded"
      else
        echo "[INFO] 0879_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP19 already decoded";
 fi
fi

if (( $1 == 781 )); then
 if [ ! -f ${ENCDIR}/0879_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP22.bin $OPTENC > ${ENCDIR}/0879_QP22.log
    echo "[INFO] 0879_QP22 encoded"
    rm -f ${DECDIR}/0879_QP22.log; # force decode
 else
    echo "[CACHED] 0879_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP22.log ]; then
    if [ -f ${ENCDIR}/0879_QP22.bin -a -f ${ENCDIR}/0879_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP22.log; then
        $DEC -b ${ENCDIR}/0879_QP22.bin --DumpBasename=${DUMPDIR}/0879_QP22 $OPTDEC  > ${DECDIR}/0879_QP22.log
        echo "[INFO] 0879_QP22 decoded"
      else
        echo "[INFO] 0879_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP22 already decoded";
 fi
fi

if (( $1 == 782 )); then
 if [ ! -f ${ENCDIR}/0879_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP24.bin $OPTENC > ${ENCDIR}/0879_QP24.log
    echo "[INFO] 0879_QP24 encoded"
    rm -f ${DECDIR}/0879_QP24.log; # force decode
 else
    echo "[CACHED] 0879_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP24.log ]; then
    if [ -f ${ENCDIR}/0879_QP24.bin -a -f ${ENCDIR}/0879_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP24.log; then
        $DEC -b ${ENCDIR}/0879_QP24.bin --DumpBasename=${DUMPDIR}/0879_QP24 $OPTDEC  > ${DECDIR}/0879_QP24.log
        echo "[INFO] 0879_QP24 decoded"
      else
        echo "[INFO] 0879_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP24 already decoded";
 fi
fi

if (( $1 == 783 )); then
 if [ ! -f ${ENCDIR}/0879_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP27.bin $OPTENC > ${ENCDIR}/0879_QP27.log
    echo "[INFO] 0879_QP27 encoded"
    rm -f ${DECDIR}/0879_QP27.log; # force decode
 else
    echo "[CACHED] 0879_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP27.log ]; then
    if [ -f ${ENCDIR}/0879_QP27.bin -a -f ${ENCDIR}/0879_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP27.log; then
        $DEC -b ${ENCDIR}/0879_QP27.bin --DumpBasename=${DUMPDIR}/0879_QP27 $OPTDEC  > ${DECDIR}/0879_QP27.log
        echo "[INFO] 0879_QP27 decoded"
      else
        echo "[INFO] 0879_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP27 already decoded";
 fi
fi

if (( $1 == 784 )); then
 if [ ! -f ${ENCDIR}/0879_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP29.bin $OPTENC > ${ENCDIR}/0879_QP29.log
    echo "[INFO] 0879_QP29 encoded"
    rm -f ${DECDIR}/0879_QP29.log; # force decode
 else
    echo "[CACHED] 0879_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP29.log ]; then
    if [ -f ${ENCDIR}/0879_QP29.bin -a -f ${ENCDIR}/0879_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP29.log; then
        $DEC -b ${ENCDIR}/0879_QP29.bin --DumpBasename=${DUMPDIR}/0879_QP29 $OPTDEC  > ${DECDIR}/0879_QP29.log
        echo "[INFO] 0879_QP29 decoded"
      else
        echo "[INFO] 0879_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP29 already decoded";
 fi
fi

if (( $1 == 785 )); then
 if [ ! -f ${ENCDIR}/0879_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP32.bin $OPTENC > ${ENCDIR}/0879_QP32.log
    echo "[INFO] 0879_QP32 encoded"
    rm -f ${DECDIR}/0879_QP32.log; # force decode
 else
    echo "[CACHED] 0879_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP32.log ]; then
    if [ -f ${ENCDIR}/0879_QP32.bin -a -f ${ENCDIR}/0879_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP32.log; then
        $DEC -b ${ENCDIR}/0879_QP32.bin --DumpBasename=${DUMPDIR}/0879_QP32 $OPTDEC  > ${DECDIR}/0879_QP32.log
        echo "[INFO] 0879_QP32 decoded"
      else
        echo "[INFO] 0879_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP32 already decoded";
 fi
fi

if (( $1 == 786 )); then
 if [ ! -f ${ENCDIR}/0879_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP34.bin $OPTENC > ${ENCDIR}/0879_QP34.log
    echo "[INFO] 0879_QP34 encoded"
    rm -f ${DECDIR}/0879_QP34.log; # force decode
 else
    echo "[CACHED] 0879_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP34.log ]; then
    if [ -f ${ENCDIR}/0879_QP34.bin -a -f ${ENCDIR}/0879_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP34.log; then
        $DEC -b ${ENCDIR}/0879_QP34.bin --DumpBasename=${DUMPDIR}/0879_QP34 $OPTDEC  > ${DECDIR}/0879_QP34.log
        echo "[INFO] 0879_QP34 decoded"
      else
        echo "[INFO] 0879_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP34 already decoded";
 fi
fi

if (( $1 == 787 )); then
 if [ ! -f ${ENCDIR}/0879_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP37.bin $OPTENC > ${ENCDIR}/0879_QP37.log
    echo "[INFO] 0879_QP37 encoded"
    rm -f ${DECDIR}/0879_QP37.log; # force decode
 else
    echo "[CACHED] 0879_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP37.log ]; then
    if [ -f ${ENCDIR}/0879_QP37.bin -a -f ${ENCDIR}/0879_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP37.log; then
        $DEC -b ${ENCDIR}/0879_QP37.bin --DumpBasename=${DUMPDIR}/0879_QP37 $OPTDEC  > ${DECDIR}/0879_QP37.log
        echo "[INFO] 0879_QP37 decoded"
      else
        echo "[INFO] 0879_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP37 already decoded";
 fi
fi

if (( $1 == 788 )); then
 if [ ! -f ${ENCDIR}/0879_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP39.bin $OPTENC > ${ENCDIR}/0879_QP39.log
    echo "[INFO] 0879_QP39 encoded"
    rm -f ${DECDIR}/0879_QP39.log; # force decode
 else
    echo "[CACHED] 0879_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP39.log ]; then
    if [ -f ${ENCDIR}/0879_QP39.bin -a -f ${ENCDIR}/0879_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP39.log; then
        $DEC -b ${ENCDIR}/0879_QP39.bin --DumpBasename=${DUMPDIR}/0879_QP39 $OPTDEC  > ${DECDIR}/0879_QP39.log
        echo "[INFO] 0879_QP39 decoded"
      else
        echo "[INFO] 0879_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP39 already decoded";
 fi
fi

if (( $1 == 789 )); then
 if [ ! -f ${ENCDIR}/0879_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0879.cfg -i ${YUVDIR}/0879.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0879_QP42.bin $OPTENC > ${ENCDIR}/0879_QP42.log
    echo "[INFO] 0879_QP42 encoded"
    rm -f ${DECDIR}/0879_QP42.log; # force decode
 else
    echo "[CACHED] 0879_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0879_QP42.log ]; then
    if [ -f ${ENCDIR}/0879_QP42.bin -a -f ${ENCDIR}/0879_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0879_QP42.log; then
        $DEC -b ${ENCDIR}/0879_QP42.bin --DumpBasename=${DUMPDIR}/0879_QP42 $OPTDEC  > ${DECDIR}/0879_QP42.log
        echo "[INFO] 0879_QP42 decoded"
      else
        echo "[INFO] 0879_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0879_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0879_QP42 already decoded";
 fi
fi

if (( $1 == 790 )); then
 if [ ! -f ${ENCDIR}/0880_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP19.bin $OPTENC > ${ENCDIR}/0880_QP19.log
    echo "[INFO] 0880_QP19 encoded"
    rm -f ${DECDIR}/0880_QP19.log; # force decode
 else
    echo "[CACHED] 0880_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP19.log ]; then
    if [ -f ${ENCDIR}/0880_QP19.bin -a -f ${ENCDIR}/0880_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP19.log; then
        $DEC -b ${ENCDIR}/0880_QP19.bin --DumpBasename=${DUMPDIR}/0880_QP19 $OPTDEC  > ${DECDIR}/0880_QP19.log
        echo "[INFO] 0880_QP19 decoded"
      else
        echo "[INFO] 0880_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP19 already decoded";
 fi
fi

if (( $1 == 791 )); then
 if [ ! -f ${ENCDIR}/0880_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP22.bin $OPTENC > ${ENCDIR}/0880_QP22.log
    echo "[INFO] 0880_QP22 encoded"
    rm -f ${DECDIR}/0880_QP22.log; # force decode
 else
    echo "[CACHED] 0880_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP22.log ]; then
    if [ -f ${ENCDIR}/0880_QP22.bin -a -f ${ENCDIR}/0880_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP22.log; then
        $DEC -b ${ENCDIR}/0880_QP22.bin --DumpBasename=${DUMPDIR}/0880_QP22 $OPTDEC  > ${DECDIR}/0880_QP22.log
        echo "[INFO] 0880_QP22 decoded"
      else
        echo "[INFO] 0880_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP22 already decoded";
 fi
fi

if (( $1 == 792 )); then
 if [ ! -f ${ENCDIR}/0880_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP24.bin $OPTENC > ${ENCDIR}/0880_QP24.log
    echo "[INFO] 0880_QP24 encoded"
    rm -f ${DECDIR}/0880_QP24.log; # force decode
 else
    echo "[CACHED] 0880_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP24.log ]; then
    if [ -f ${ENCDIR}/0880_QP24.bin -a -f ${ENCDIR}/0880_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP24.log; then
        $DEC -b ${ENCDIR}/0880_QP24.bin --DumpBasename=${DUMPDIR}/0880_QP24 $OPTDEC  > ${DECDIR}/0880_QP24.log
        echo "[INFO] 0880_QP24 decoded"
      else
        echo "[INFO] 0880_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP24 already decoded";
 fi
fi

if (( $1 == 793 )); then
 if [ ! -f ${ENCDIR}/0880_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP27.bin $OPTENC > ${ENCDIR}/0880_QP27.log
    echo "[INFO] 0880_QP27 encoded"
    rm -f ${DECDIR}/0880_QP27.log; # force decode
 else
    echo "[CACHED] 0880_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP27.log ]; then
    if [ -f ${ENCDIR}/0880_QP27.bin -a -f ${ENCDIR}/0880_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP27.log; then
        $DEC -b ${ENCDIR}/0880_QP27.bin --DumpBasename=${DUMPDIR}/0880_QP27 $OPTDEC  > ${DECDIR}/0880_QP27.log
        echo "[INFO] 0880_QP27 decoded"
      else
        echo "[INFO] 0880_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP27 already decoded";
 fi
fi

if (( $1 == 794 )); then
 if [ ! -f ${ENCDIR}/0880_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP29.bin $OPTENC > ${ENCDIR}/0880_QP29.log
    echo "[INFO] 0880_QP29 encoded"
    rm -f ${DECDIR}/0880_QP29.log; # force decode
 else
    echo "[CACHED] 0880_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP29.log ]; then
    if [ -f ${ENCDIR}/0880_QP29.bin -a -f ${ENCDIR}/0880_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP29.log; then
        $DEC -b ${ENCDIR}/0880_QP29.bin --DumpBasename=${DUMPDIR}/0880_QP29 $OPTDEC  > ${DECDIR}/0880_QP29.log
        echo "[INFO] 0880_QP29 decoded"
      else
        echo "[INFO] 0880_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP29 already decoded";
 fi
fi

if (( $1 == 795 )); then
 if [ ! -f ${ENCDIR}/0880_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP32.bin $OPTENC > ${ENCDIR}/0880_QP32.log
    echo "[INFO] 0880_QP32 encoded"
    rm -f ${DECDIR}/0880_QP32.log; # force decode
 else
    echo "[CACHED] 0880_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP32.log ]; then
    if [ -f ${ENCDIR}/0880_QP32.bin -a -f ${ENCDIR}/0880_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP32.log; then
        $DEC -b ${ENCDIR}/0880_QP32.bin --DumpBasename=${DUMPDIR}/0880_QP32 $OPTDEC  > ${DECDIR}/0880_QP32.log
        echo "[INFO] 0880_QP32 decoded"
      else
        echo "[INFO] 0880_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP32 already decoded";
 fi
fi

if (( $1 == 796 )); then
 if [ ! -f ${ENCDIR}/0880_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP34.bin $OPTENC > ${ENCDIR}/0880_QP34.log
    echo "[INFO] 0880_QP34 encoded"
    rm -f ${DECDIR}/0880_QP34.log; # force decode
 else
    echo "[CACHED] 0880_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP34.log ]; then
    if [ -f ${ENCDIR}/0880_QP34.bin -a -f ${ENCDIR}/0880_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP34.log; then
        $DEC -b ${ENCDIR}/0880_QP34.bin --DumpBasename=${DUMPDIR}/0880_QP34 $OPTDEC  > ${DECDIR}/0880_QP34.log
        echo "[INFO] 0880_QP34 decoded"
      else
        echo "[INFO] 0880_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP34 already decoded";
 fi
fi

if (( $1 == 797 )); then
 if [ ! -f ${ENCDIR}/0880_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP37.bin $OPTENC > ${ENCDIR}/0880_QP37.log
    echo "[INFO] 0880_QP37 encoded"
    rm -f ${DECDIR}/0880_QP37.log; # force decode
 else
    echo "[CACHED] 0880_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP37.log ]; then
    if [ -f ${ENCDIR}/0880_QP37.bin -a -f ${ENCDIR}/0880_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP37.log; then
        $DEC -b ${ENCDIR}/0880_QP37.bin --DumpBasename=${DUMPDIR}/0880_QP37 $OPTDEC  > ${DECDIR}/0880_QP37.log
        echo "[INFO] 0880_QP37 decoded"
      else
        echo "[INFO] 0880_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP37 already decoded";
 fi
fi

if (( $1 == 798 )); then
 if [ ! -f ${ENCDIR}/0880_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP39.bin $OPTENC > ${ENCDIR}/0880_QP39.log
    echo "[INFO] 0880_QP39 encoded"
    rm -f ${DECDIR}/0880_QP39.log; # force decode
 else
    echo "[CACHED] 0880_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP39.log ]; then
    if [ -f ${ENCDIR}/0880_QP39.bin -a -f ${ENCDIR}/0880_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP39.log; then
        $DEC -b ${ENCDIR}/0880_QP39.bin --DumpBasename=${DUMPDIR}/0880_QP39 $OPTDEC  > ${DECDIR}/0880_QP39.log
        echo "[INFO] 0880_QP39 decoded"
      else
        echo "[INFO] 0880_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP39 already decoded";
 fi
fi

if (( $1 == 799 )); then
 if [ ! -f ${ENCDIR}/0880_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0880.cfg -i ${YUVDIR}/0880.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0880_QP42.bin $OPTENC > ${ENCDIR}/0880_QP42.log
    echo "[INFO] 0880_QP42 encoded"
    rm -f ${DECDIR}/0880_QP42.log; # force decode
 else
    echo "[CACHED] 0880_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0880_QP42.log ]; then
    if [ -f ${ENCDIR}/0880_QP42.bin -a -f ${ENCDIR}/0880_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0880_QP42.log; then
        $DEC -b ${ENCDIR}/0880_QP42.bin --DumpBasename=${DUMPDIR}/0880_QP42 $OPTDEC  > ${DECDIR}/0880_QP42.log
        echo "[INFO] 0880_QP42 decoded"
      else
        echo "[INFO] 0880_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0880_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0880_QP42 already decoded";
 fi
fi

if (( $1 == 800 )); then
 if [ ! -f ${ENCDIR}/0881_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP19.bin $OPTENC > ${ENCDIR}/0881_QP19.log
    echo "[INFO] 0881_QP19 encoded"
    rm -f ${DECDIR}/0881_QP19.log; # force decode
 else
    echo "[CACHED] 0881_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP19.log ]; then
    if [ -f ${ENCDIR}/0881_QP19.bin -a -f ${ENCDIR}/0881_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP19.log; then
        $DEC -b ${ENCDIR}/0881_QP19.bin --DumpBasename=${DUMPDIR}/0881_QP19 $OPTDEC  > ${DECDIR}/0881_QP19.log
        echo "[INFO] 0881_QP19 decoded"
      else
        echo "[INFO] 0881_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP19 already decoded";
 fi
fi

if (( $1 == 801 )); then
 if [ ! -f ${ENCDIR}/0881_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP22.bin $OPTENC > ${ENCDIR}/0881_QP22.log
    echo "[INFO] 0881_QP22 encoded"
    rm -f ${DECDIR}/0881_QP22.log; # force decode
 else
    echo "[CACHED] 0881_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP22.log ]; then
    if [ -f ${ENCDIR}/0881_QP22.bin -a -f ${ENCDIR}/0881_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP22.log; then
        $DEC -b ${ENCDIR}/0881_QP22.bin --DumpBasename=${DUMPDIR}/0881_QP22 $OPTDEC  > ${DECDIR}/0881_QP22.log
        echo "[INFO] 0881_QP22 decoded"
      else
        echo "[INFO] 0881_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP22 already decoded";
 fi
fi

if (( $1 == 802 )); then
 if [ ! -f ${ENCDIR}/0881_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP24.bin $OPTENC > ${ENCDIR}/0881_QP24.log
    echo "[INFO] 0881_QP24 encoded"
    rm -f ${DECDIR}/0881_QP24.log; # force decode
 else
    echo "[CACHED] 0881_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP24.log ]; then
    if [ -f ${ENCDIR}/0881_QP24.bin -a -f ${ENCDIR}/0881_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP24.log; then
        $DEC -b ${ENCDIR}/0881_QP24.bin --DumpBasename=${DUMPDIR}/0881_QP24 $OPTDEC  > ${DECDIR}/0881_QP24.log
        echo "[INFO] 0881_QP24 decoded"
      else
        echo "[INFO] 0881_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP24 already decoded";
 fi
fi

if (( $1 == 803 )); then
 if [ ! -f ${ENCDIR}/0881_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP27.bin $OPTENC > ${ENCDIR}/0881_QP27.log
    echo "[INFO] 0881_QP27 encoded"
    rm -f ${DECDIR}/0881_QP27.log; # force decode
 else
    echo "[CACHED] 0881_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP27.log ]; then
    if [ -f ${ENCDIR}/0881_QP27.bin -a -f ${ENCDIR}/0881_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP27.log; then
        $DEC -b ${ENCDIR}/0881_QP27.bin --DumpBasename=${DUMPDIR}/0881_QP27 $OPTDEC  > ${DECDIR}/0881_QP27.log
        echo "[INFO] 0881_QP27 decoded"
      else
        echo "[INFO] 0881_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP27 already decoded";
 fi
fi

if (( $1 == 804 )); then
 if [ ! -f ${ENCDIR}/0881_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP29.bin $OPTENC > ${ENCDIR}/0881_QP29.log
    echo "[INFO] 0881_QP29 encoded"
    rm -f ${DECDIR}/0881_QP29.log; # force decode
 else
    echo "[CACHED] 0881_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP29.log ]; then
    if [ -f ${ENCDIR}/0881_QP29.bin -a -f ${ENCDIR}/0881_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP29.log; then
        $DEC -b ${ENCDIR}/0881_QP29.bin --DumpBasename=${DUMPDIR}/0881_QP29 $OPTDEC  > ${DECDIR}/0881_QP29.log
        echo "[INFO] 0881_QP29 decoded"
      else
        echo "[INFO] 0881_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP29 already decoded";
 fi
fi

if (( $1 == 805 )); then
 if [ ! -f ${ENCDIR}/0881_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP32.bin $OPTENC > ${ENCDIR}/0881_QP32.log
    echo "[INFO] 0881_QP32 encoded"
    rm -f ${DECDIR}/0881_QP32.log; # force decode
 else
    echo "[CACHED] 0881_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP32.log ]; then
    if [ -f ${ENCDIR}/0881_QP32.bin -a -f ${ENCDIR}/0881_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP32.log; then
        $DEC -b ${ENCDIR}/0881_QP32.bin --DumpBasename=${DUMPDIR}/0881_QP32 $OPTDEC  > ${DECDIR}/0881_QP32.log
        echo "[INFO] 0881_QP32 decoded"
      else
        echo "[INFO] 0881_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP32 already decoded";
 fi
fi

if (( $1 == 806 )); then
 if [ ! -f ${ENCDIR}/0881_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP34.bin $OPTENC > ${ENCDIR}/0881_QP34.log
    echo "[INFO] 0881_QP34 encoded"
    rm -f ${DECDIR}/0881_QP34.log; # force decode
 else
    echo "[CACHED] 0881_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP34.log ]; then
    if [ -f ${ENCDIR}/0881_QP34.bin -a -f ${ENCDIR}/0881_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP34.log; then
        $DEC -b ${ENCDIR}/0881_QP34.bin --DumpBasename=${DUMPDIR}/0881_QP34 $OPTDEC  > ${DECDIR}/0881_QP34.log
        echo "[INFO] 0881_QP34 decoded"
      else
        echo "[INFO] 0881_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP34 already decoded";
 fi
fi

if (( $1 == 807 )); then
 if [ ! -f ${ENCDIR}/0881_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP37.bin $OPTENC > ${ENCDIR}/0881_QP37.log
    echo "[INFO] 0881_QP37 encoded"
    rm -f ${DECDIR}/0881_QP37.log; # force decode
 else
    echo "[CACHED] 0881_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP37.log ]; then
    if [ -f ${ENCDIR}/0881_QP37.bin -a -f ${ENCDIR}/0881_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP37.log; then
        $DEC -b ${ENCDIR}/0881_QP37.bin --DumpBasename=${DUMPDIR}/0881_QP37 $OPTDEC  > ${DECDIR}/0881_QP37.log
        echo "[INFO] 0881_QP37 decoded"
      else
        echo "[INFO] 0881_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP37 already decoded";
 fi
fi

if (( $1 == 808 )); then
 if [ ! -f ${ENCDIR}/0881_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP39.bin $OPTENC > ${ENCDIR}/0881_QP39.log
    echo "[INFO] 0881_QP39 encoded"
    rm -f ${DECDIR}/0881_QP39.log; # force decode
 else
    echo "[CACHED] 0881_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP39.log ]; then
    if [ -f ${ENCDIR}/0881_QP39.bin -a -f ${ENCDIR}/0881_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP39.log; then
        $DEC -b ${ENCDIR}/0881_QP39.bin --DumpBasename=${DUMPDIR}/0881_QP39 $OPTDEC  > ${DECDIR}/0881_QP39.log
        echo "[INFO] 0881_QP39 decoded"
      else
        echo "[INFO] 0881_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP39 already decoded";
 fi
fi

if (( $1 == 809 )); then
 if [ ! -f ${ENCDIR}/0881_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0881.cfg -i ${YUVDIR}/0881.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0881_QP42.bin $OPTENC > ${ENCDIR}/0881_QP42.log
    echo "[INFO] 0881_QP42 encoded"
    rm -f ${DECDIR}/0881_QP42.log; # force decode
 else
    echo "[CACHED] 0881_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0881_QP42.log ]; then
    if [ -f ${ENCDIR}/0881_QP42.bin -a -f ${ENCDIR}/0881_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0881_QP42.log; then
        $DEC -b ${ENCDIR}/0881_QP42.bin --DumpBasename=${DUMPDIR}/0881_QP42 $OPTDEC  > ${DECDIR}/0881_QP42.log
        echo "[INFO] 0881_QP42 decoded"
      else
        echo "[INFO] 0881_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0881_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0881_QP42 already decoded";
 fi
fi

if (( $1 == 810 )); then
 if [ ! -f ${ENCDIR}/0882_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP19.bin $OPTENC > ${ENCDIR}/0882_QP19.log
    echo "[INFO] 0882_QP19 encoded"
    rm -f ${DECDIR}/0882_QP19.log; # force decode
 else
    echo "[CACHED] 0882_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP19.log ]; then
    if [ -f ${ENCDIR}/0882_QP19.bin -a -f ${ENCDIR}/0882_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP19.log; then
        $DEC -b ${ENCDIR}/0882_QP19.bin --DumpBasename=${DUMPDIR}/0882_QP19 $OPTDEC  > ${DECDIR}/0882_QP19.log
        echo "[INFO] 0882_QP19 decoded"
      else
        echo "[INFO] 0882_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP19 already decoded";
 fi
fi

if (( $1 == 811 )); then
 if [ ! -f ${ENCDIR}/0882_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP22.bin $OPTENC > ${ENCDIR}/0882_QP22.log
    echo "[INFO] 0882_QP22 encoded"
    rm -f ${DECDIR}/0882_QP22.log; # force decode
 else
    echo "[CACHED] 0882_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP22.log ]; then
    if [ -f ${ENCDIR}/0882_QP22.bin -a -f ${ENCDIR}/0882_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP22.log; then
        $DEC -b ${ENCDIR}/0882_QP22.bin --DumpBasename=${DUMPDIR}/0882_QP22 $OPTDEC  > ${DECDIR}/0882_QP22.log
        echo "[INFO] 0882_QP22 decoded"
      else
        echo "[INFO] 0882_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP22 already decoded";
 fi
fi

if (( $1 == 812 )); then
 if [ ! -f ${ENCDIR}/0882_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP24.bin $OPTENC > ${ENCDIR}/0882_QP24.log
    echo "[INFO] 0882_QP24 encoded"
    rm -f ${DECDIR}/0882_QP24.log; # force decode
 else
    echo "[CACHED] 0882_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP24.log ]; then
    if [ -f ${ENCDIR}/0882_QP24.bin -a -f ${ENCDIR}/0882_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP24.log; then
        $DEC -b ${ENCDIR}/0882_QP24.bin --DumpBasename=${DUMPDIR}/0882_QP24 $OPTDEC  > ${DECDIR}/0882_QP24.log
        echo "[INFO] 0882_QP24 decoded"
      else
        echo "[INFO] 0882_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP24 already decoded";
 fi
fi

if (( $1 == 813 )); then
 if [ ! -f ${ENCDIR}/0882_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP27.bin $OPTENC > ${ENCDIR}/0882_QP27.log
    echo "[INFO] 0882_QP27 encoded"
    rm -f ${DECDIR}/0882_QP27.log; # force decode
 else
    echo "[CACHED] 0882_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP27.log ]; then
    if [ -f ${ENCDIR}/0882_QP27.bin -a -f ${ENCDIR}/0882_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP27.log; then
        $DEC -b ${ENCDIR}/0882_QP27.bin --DumpBasename=${DUMPDIR}/0882_QP27 $OPTDEC  > ${DECDIR}/0882_QP27.log
        echo "[INFO] 0882_QP27 decoded"
      else
        echo "[INFO] 0882_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP27 already decoded";
 fi
fi

if (( $1 == 814 )); then
 if [ ! -f ${ENCDIR}/0882_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP29.bin $OPTENC > ${ENCDIR}/0882_QP29.log
    echo "[INFO] 0882_QP29 encoded"
    rm -f ${DECDIR}/0882_QP29.log; # force decode
 else
    echo "[CACHED] 0882_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP29.log ]; then
    if [ -f ${ENCDIR}/0882_QP29.bin -a -f ${ENCDIR}/0882_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP29.log; then
        $DEC -b ${ENCDIR}/0882_QP29.bin --DumpBasename=${DUMPDIR}/0882_QP29 $OPTDEC  > ${DECDIR}/0882_QP29.log
        echo "[INFO] 0882_QP29 decoded"
      else
        echo "[INFO] 0882_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP29 already decoded";
 fi
fi

if (( $1 == 815 )); then
 if [ ! -f ${ENCDIR}/0882_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP32.bin $OPTENC > ${ENCDIR}/0882_QP32.log
    echo "[INFO] 0882_QP32 encoded"
    rm -f ${DECDIR}/0882_QP32.log; # force decode
 else
    echo "[CACHED] 0882_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP32.log ]; then
    if [ -f ${ENCDIR}/0882_QP32.bin -a -f ${ENCDIR}/0882_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP32.log; then
        $DEC -b ${ENCDIR}/0882_QP32.bin --DumpBasename=${DUMPDIR}/0882_QP32 $OPTDEC  > ${DECDIR}/0882_QP32.log
        echo "[INFO] 0882_QP32 decoded"
      else
        echo "[INFO] 0882_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP32 already decoded";
 fi
fi

if (( $1 == 816 )); then
 if [ ! -f ${ENCDIR}/0882_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP34.bin $OPTENC > ${ENCDIR}/0882_QP34.log
    echo "[INFO] 0882_QP34 encoded"
    rm -f ${DECDIR}/0882_QP34.log; # force decode
 else
    echo "[CACHED] 0882_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP34.log ]; then
    if [ -f ${ENCDIR}/0882_QP34.bin -a -f ${ENCDIR}/0882_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP34.log; then
        $DEC -b ${ENCDIR}/0882_QP34.bin --DumpBasename=${DUMPDIR}/0882_QP34 $OPTDEC  > ${DECDIR}/0882_QP34.log
        echo "[INFO] 0882_QP34 decoded"
      else
        echo "[INFO] 0882_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP34 already decoded";
 fi
fi

if (( $1 == 817 )); then
 if [ ! -f ${ENCDIR}/0882_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP37.bin $OPTENC > ${ENCDIR}/0882_QP37.log
    echo "[INFO] 0882_QP37 encoded"
    rm -f ${DECDIR}/0882_QP37.log; # force decode
 else
    echo "[CACHED] 0882_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP37.log ]; then
    if [ -f ${ENCDIR}/0882_QP37.bin -a -f ${ENCDIR}/0882_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP37.log; then
        $DEC -b ${ENCDIR}/0882_QP37.bin --DumpBasename=${DUMPDIR}/0882_QP37 $OPTDEC  > ${DECDIR}/0882_QP37.log
        echo "[INFO] 0882_QP37 decoded"
      else
        echo "[INFO] 0882_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP37 already decoded";
 fi
fi

if (( $1 == 818 )); then
 if [ ! -f ${ENCDIR}/0882_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP39.bin $OPTENC > ${ENCDIR}/0882_QP39.log
    echo "[INFO] 0882_QP39 encoded"
    rm -f ${DECDIR}/0882_QP39.log; # force decode
 else
    echo "[CACHED] 0882_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP39.log ]; then
    if [ -f ${ENCDIR}/0882_QP39.bin -a -f ${ENCDIR}/0882_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP39.log; then
        $DEC -b ${ENCDIR}/0882_QP39.bin --DumpBasename=${DUMPDIR}/0882_QP39 $OPTDEC  > ${DECDIR}/0882_QP39.log
        echo "[INFO] 0882_QP39 decoded"
      else
        echo "[INFO] 0882_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP39 already decoded";
 fi
fi

if (( $1 == 819 )); then
 if [ ! -f ${ENCDIR}/0882_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0882.cfg -i ${YUVDIR}/0882.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0882_QP42.bin $OPTENC > ${ENCDIR}/0882_QP42.log
    echo "[INFO] 0882_QP42 encoded"
    rm -f ${DECDIR}/0882_QP42.log; # force decode
 else
    echo "[CACHED] 0882_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0882_QP42.log ]; then
    if [ -f ${ENCDIR}/0882_QP42.bin -a -f ${ENCDIR}/0882_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0882_QP42.log; then
        $DEC -b ${ENCDIR}/0882_QP42.bin --DumpBasename=${DUMPDIR}/0882_QP42 $OPTDEC  > ${DECDIR}/0882_QP42.log
        echo "[INFO] 0882_QP42 decoded"
      else
        echo "[INFO] 0882_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0882_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0882_QP42 already decoded";
 fi
fi

if (( $1 == 820 )); then
 if [ ! -f ${ENCDIR}/0883_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP19.bin $OPTENC > ${ENCDIR}/0883_QP19.log
    echo "[INFO] 0883_QP19 encoded"
    rm -f ${DECDIR}/0883_QP19.log; # force decode
 else
    echo "[CACHED] 0883_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP19.log ]; then
    if [ -f ${ENCDIR}/0883_QP19.bin -a -f ${ENCDIR}/0883_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP19.log; then
        $DEC -b ${ENCDIR}/0883_QP19.bin --DumpBasename=${DUMPDIR}/0883_QP19 $OPTDEC  > ${DECDIR}/0883_QP19.log
        echo "[INFO] 0883_QP19 decoded"
      else
        echo "[INFO] 0883_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP19 already decoded";
 fi
fi

if (( $1 == 821 )); then
 if [ ! -f ${ENCDIR}/0883_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP22.bin $OPTENC > ${ENCDIR}/0883_QP22.log
    echo "[INFO] 0883_QP22 encoded"
    rm -f ${DECDIR}/0883_QP22.log; # force decode
 else
    echo "[CACHED] 0883_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP22.log ]; then
    if [ -f ${ENCDIR}/0883_QP22.bin -a -f ${ENCDIR}/0883_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP22.log; then
        $DEC -b ${ENCDIR}/0883_QP22.bin --DumpBasename=${DUMPDIR}/0883_QP22 $OPTDEC  > ${DECDIR}/0883_QP22.log
        echo "[INFO] 0883_QP22 decoded"
      else
        echo "[INFO] 0883_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP22 already decoded";
 fi
fi

if (( $1 == 822 )); then
 if [ ! -f ${ENCDIR}/0883_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP24.bin $OPTENC > ${ENCDIR}/0883_QP24.log
    echo "[INFO] 0883_QP24 encoded"
    rm -f ${DECDIR}/0883_QP24.log; # force decode
 else
    echo "[CACHED] 0883_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP24.log ]; then
    if [ -f ${ENCDIR}/0883_QP24.bin -a -f ${ENCDIR}/0883_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP24.log; then
        $DEC -b ${ENCDIR}/0883_QP24.bin --DumpBasename=${DUMPDIR}/0883_QP24 $OPTDEC  > ${DECDIR}/0883_QP24.log
        echo "[INFO] 0883_QP24 decoded"
      else
        echo "[INFO] 0883_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP24 already decoded";
 fi
fi

if (( $1 == 823 )); then
 if [ ! -f ${ENCDIR}/0883_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP27.bin $OPTENC > ${ENCDIR}/0883_QP27.log
    echo "[INFO] 0883_QP27 encoded"
    rm -f ${DECDIR}/0883_QP27.log; # force decode
 else
    echo "[CACHED] 0883_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP27.log ]; then
    if [ -f ${ENCDIR}/0883_QP27.bin -a -f ${ENCDIR}/0883_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP27.log; then
        $DEC -b ${ENCDIR}/0883_QP27.bin --DumpBasename=${DUMPDIR}/0883_QP27 $OPTDEC  > ${DECDIR}/0883_QP27.log
        echo "[INFO] 0883_QP27 decoded"
      else
        echo "[INFO] 0883_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP27 already decoded";
 fi
fi

if (( $1 == 824 )); then
 if [ ! -f ${ENCDIR}/0883_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP29.bin $OPTENC > ${ENCDIR}/0883_QP29.log
    echo "[INFO] 0883_QP29 encoded"
    rm -f ${DECDIR}/0883_QP29.log; # force decode
 else
    echo "[CACHED] 0883_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP29.log ]; then
    if [ -f ${ENCDIR}/0883_QP29.bin -a -f ${ENCDIR}/0883_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP29.log; then
        $DEC -b ${ENCDIR}/0883_QP29.bin --DumpBasename=${DUMPDIR}/0883_QP29 $OPTDEC  > ${DECDIR}/0883_QP29.log
        echo "[INFO] 0883_QP29 decoded"
      else
        echo "[INFO] 0883_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP29 already decoded";
 fi
fi

if (( $1 == 825 )); then
 if [ ! -f ${ENCDIR}/0883_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP32.bin $OPTENC > ${ENCDIR}/0883_QP32.log
    echo "[INFO] 0883_QP32 encoded"
    rm -f ${DECDIR}/0883_QP32.log; # force decode
 else
    echo "[CACHED] 0883_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP32.log ]; then
    if [ -f ${ENCDIR}/0883_QP32.bin -a -f ${ENCDIR}/0883_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP32.log; then
        $DEC -b ${ENCDIR}/0883_QP32.bin --DumpBasename=${DUMPDIR}/0883_QP32 $OPTDEC  > ${DECDIR}/0883_QP32.log
        echo "[INFO] 0883_QP32 decoded"
      else
        echo "[INFO] 0883_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP32 already decoded";
 fi
fi

if (( $1 == 826 )); then
 if [ ! -f ${ENCDIR}/0883_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP34.bin $OPTENC > ${ENCDIR}/0883_QP34.log
    echo "[INFO] 0883_QP34 encoded"
    rm -f ${DECDIR}/0883_QP34.log; # force decode
 else
    echo "[CACHED] 0883_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP34.log ]; then
    if [ -f ${ENCDIR}/0883_QP34.bin -a -f ${ENCDIR}/0883_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP34.log; then
        $DEC -b ${ENCDIR}/0883_QP34.bin --DumpBasename=${DUMPDIR}/0883_QP34 $OPTDEC  > ${DECDIR}/0883_QP34.log
        echo "[INFO] 0883_QP34 decoded"
      else
        echo "[INFO] 0883_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP34 already decoded";
 fi
fi

if (( $1 == 827 )); then
 if [ ! -f ${ENCDIR}/0883_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP37.bin $OPTENC > ${ENCDIR}/0883_QP37.log
    echo "[INFO] 0883_QP37 encoded"
    rm -f ${DECDIR}/0883_QP37.log; # force decode
 else
    echo "[CACHED] 0883_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP37.log ]; then
    if [ -f ${ENCDIR}/0883_QP37.bin -a -f ${ENCDIR}/0883_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP37.log; then
        $DEC -b ${ENCDIR}/0883_QP37.bin --DumpBasename=${DUMPDIR}/0883_QP37 $OPTDEC  > ${DECDIR}/0883_QP37.log
        echo "[INFO] 0883_QP37 decoded"
      else
        echo "[INFO] 0883_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP37 already decoded";
 fi
fi

if (( $1 == 828 )); then
 if [ ! -f ${ENCDIR}/0883_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP39.bin $OPTENC > ${ENCDIR}/0883_QP39.log
    echo "[INFO] 0883_QP39 encoded"
    rm -f ${DECDIR}/0883_QP39.log; # force decode
 else
    echo "[CACHED] 0883_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP39.log ]; then
    if [ -f ${ENCDIR}/0883_QP39.bin -a -f ${ENCDIR}/0883_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP39.log; then
        $DEC -b ${ENCDIR}/0883_QP39.bin --DumpBasename=${DUMPDIR}/0883_QP39 $OPTDEC  > ${DECDIR}/0883_QP39.log
        echo "[INFO] 0883_QP39 decoded"
      else
        echo "[INFO] 0883_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP39 already decoded";
 fi
fi

if (( $1 == 829 )); then
 if [ ! -f ${ENCDIR}/0883_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0883.cfg -i ${YUVDIR}/0883.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0883_QP42.bin $OPTENC > ${ENCDIR}/0883_QP42.log
    echo "[INFO] 0883_QP42 encoded"
    rm -f ${DECDIR}/0883_QP42.log; # force decode
 else
    echo "[CACHED] 0883_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0883_QP42.log ]; then
    if [ -f ${ENCDIR}/0883_QP42.bin -a -f ${ENCDIR}/0883_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0883_QP42.log; then
        $DEC -b ${ENCDIR}/0883_QP42.bin --DumpBasename=${DUMPDIR}/0883_QP42 $OPTDEC  > ${DECDIR}/0883_QP42.log
        echo "[INFO] 0883_QP42 decoded"
      else
        echo "[INFO] 0883_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0883_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0883_QP42 already decoded";
 fi
fi

if (( $1 == 830 )); then
 if [ ! -f ${ENCDIR}/0884_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP19.bin $OPTENC > ${ENCDIR}/0884_QP19.log
    echo "[INFO] 0884_QP19 encoded"
    rm -f ${DECDIR}/0884_QP19.log; # force decode
 else
    echo "[CACHED] 0884_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP19.log ]; then
    if [ -f ${ENCDIR}/0884_QP19.bin -a -f ${ENCDIR}/0884_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP19.log; then
        $DEC -b ${ENCDIR}/0884_QP19.bin --DumpBasename=${DUMPDIR}/0884_QP19 $OPTDEC  > ${DECDIR}/0884_QP19.log
        echo "[INFO] 0884_QP19 decoded"
      else
        echo "[INFO] 0884_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP19 already decoded";
 fi
fi

if (( $1 == 831 )); then
 if [ ! -f ${ENCDIR}/0884_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP22.bin $OPTENC > ${ENCDIR}/0884_QP22.log
    echo "[INFO] 0884_QP22 encoded"
    rm -f ${DECDIR}/0884_QP22.log; # force decode
 else
    echo "[CACHED] 0884_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP22.log ]; then
    if [ -f ${ENCDIR}/0884_QP22.bin -a -f ${ENCDIR}/0884_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP22.log; then
        $DEC -b ${ENCDIR}/0884_QP22.bin --DumpBasename=${DUMPDIR}/0884_QP22 $OPTDEC  > ${DECDIR}/0884_QP22.log
        echo "[INFO] 0884_QP22 decoded"
      else
        echo "[INFO] 0884_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP22 already decoded";
 fi
fi

if (( $1 == 832 )); then
 if [ ! -f ${ENCDIR}/0884_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP24.bin $OPTENC > ${ENCDIR}/0884_QP24.log
    echo "[INFO] 0884_QP24 encoded"
    rm -f ${DECDIR}/0884_QP24.log; # force decode
 else
    echo "[CACHED] 0884_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP24.log ]; then
    if [ -f ${ENCDIR}/0884_QP24.bin -a -f ${ENCDIR}/0884_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP24.log; then
        $DEC -b ${ENCDIR}/0884_QP24.bin --DumpBasename=${DUMPDIR}/0884_QP24 $OPTDEC  > ${DECDIR}/0884_QP24.log
        echo "[INFO] 0884_QP24 decoded"
      else
        echo "[INFO] 0884_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP24 already decoded";
 fi
fi

if (( $1 == 833 )); then
 if [ ! -f ${ENCDIR}/0884_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP27.bin $OPTENC > ${ENCDIR}/0884_QP27.log
    echo "[INFO] 0884_QP27 encoded"
    rm -f ${DECDIR}/0884_QP27.log; # force decode
 else
    echo "[CACHED] 0884_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP27.log ]; then
    if [ -f ${ENCDIR}/0884_QP27.bin -a -f ${ENCDIR}/0884_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP27.log; then
        $DEC -b ${ENCDIR}/0884_QP27.bin --DumpBasename=${DUMPDIR}/0884_QP27 $OPTDEC  > ${DECDIR}/0884_QP27.log
        echo "[INFO] 0884_QP27 decoded"
      else
        echo "[INFO] 0884_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP27 already decoded";
 fi
fi

if (( $1 == 834 )); then
 if [ ! -f ${ENCDIR}/0884_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP29.bin $OPTENC > ${ENCDIR}/0884_QP29.log
    echo "[INFO] 0884_QP29 encoded"
    rm -f ${DECDIR}/0884_QP29.log; # force decode
 else
    echo "[CACHED] 0884_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP29.log ]; then
    if [ -f ${ENCDIR}/0884_QP29.bin -a -f ${ENCDIR}/0884_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP29.log; then
        $DEC -b ${ENCDIR}/0884_QP29.bin --DumpBasename=${DUMPDIR}/0884_QP29 $OPTDEC  > ${DECDIR}/0884_QP29.log
        echo "[INFO] 0884_QP29 decoded"
      else
        echo "[INFO] 0884_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP29 already decoded";
 fi
fi

if (( $1 == 835 )); then
 if [ ! -f ${ENCDIR}/0884_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP32.bin $OPTENC > ${ENCDIR}/0884_QP32.log
    echo "[INFO] 0884_QP32 encoded"
    rm -f ${DECDIR}/0884_QP32.log; # force decode
 else
    echo "[CACHED] 0884_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP32.log ]; then
    if [ -f ${ENCDIR}/0884_QP32.bin -a -f ${ENCDIR}/0884_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP32.log; then
        $DEC -b ${ENCDIR}/0884_QP32.bin --DumpBasename=${DUMPDIR}/0884_QP32 $OPTDEC  > ${DECDIR}/0884_QP32.log
        echo "[INFO] 0884_QP32 decoded"
      else
        echo "[INFO] 0884_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP32 already decoded";
 fi
fi

if (( $1 == 836 )); then
 if [ ! -f ${ENCDIR}/0884_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP34.bin $OPTENC > ${ENCDIR}/0884_QP34.log
    echo "[INFO] 0884_QP34 encoded"
    rm -f ${DECDIR}/0884_QP34.log; # force decode
 else
    echo "[CACHED] 0884_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP34.log ]; then
    if [ -f ${ENCDIR}/0884_QP34.bin -a -f ${ENCDIR}/0884_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP34.log; then
        $DEC -b ${ENCDIR}/0884_QP34.bin --DumpBasename=${DUMPDIR}/0884_QP34 $OPTDEC  > ${DECDIR}/0884_QP34.log
        echo "[INFO] 0884_QP34 decoded"
      else
        echo "[INFO] 0884_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP34 already decoded";
 fi
fi

if (( $1 == 837 )); then
 if [ ! -f ${ENCDIR}/0884_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP37.bin $OPTENC > ${ENCDIR}/0884_QP37.log
    echo "[INFO] 0884_QP37 encoded"
    rm -f ${DECDIR}/0884_QP37.log; # force decode
 else
    echo "[CACHED] 0884_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP37.log ]; then
    if [ -f ${ENCDIR}/0884_QP37.bin -a -f ${ENCDIR}/0884_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP37.log; then
        $DEC -b ${ENCDIR}/0884_QP37.bin --DumpBasename=${DUMPDIR}/0884_QP37 $OPTDEC  > ${DECDIR}/0884_QP37.log
        echo "[INFO] 0884_QP37 decoded"
      else
        echo "[INFO] 0884_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP37 already decoded";
 fi
fi

if (( $1 == 838 )); then
 if [ ! -f ${ENCDIR}/0884_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP39.bin $OPTENC > ${ENCDIR}/0884_QP39.log
    echo "[INFO] 0884_QP39 encoded"
    rm -f ${DECDIR}/0884_QP39.log; # force decode
 else
    echo "[CACHED] 0884_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP39.log ]; then
    if [ -f ${ENCDIR}/0884_QP39.bin -a -f ${ENCDIR}/0884_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP39.log; then
        $DEC -b ${ENCDIR}/0884_QP39.bin --DumpBasename=${DUMPDIR}/0884_QP39 $OPTDEC  > ${DECDIR}/0884_QP39.log
        echo "[INFO] 0884_QP39 decoded"
      else
        echo "[INFO] 0884_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP39 already decoded";
 fi
fi

if (( $1 == 839 )); then
 if [ ! -f ${ENCDIR}/0884_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0884.cfg -i ${YUVDIR}/0884.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0884_QP42.bin $OPTENC > ${ENCDIR}/0884_QP42.log
    echo "[INFO] 0884_QP42 encoded"
    rm -f ${DECDIR}/0884_QP42.log; # force decode
 else
    echo "[CACHED] 0884_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0884_QP42.log ]; then
    if [ -f ${ENCDIR}/0884_QP42.bin -a -f ${ENCDIR}/0884_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0884_QP42.log; then
        $DEC -b ${ENCDIR}/0884_QP42.bin --DumpBasename=${DUMPDIR}/0884_QP42 $OPTDEC  > ${DECDIR}/0884_QP42.log
        echo "[INFO] 0884_QP42 decoded"
      else
        echo "[INFO] 0884_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0884_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0884_QP42 already decoded";
 fi
fi

if (( $1 == 840 )); then
 if [ ! -f ${ENCDIR}/0885_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP19.bin $OPTENC > ${ENCDIR}/0885_QP19.log
    echo "[INFO] 0885_QP19 encoded"
    rm -f ${DECDIR}/0885_QP19.log; # force decode
 else
    echo "[CACHED] 0885_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP19.log ]; then
    if [ -f ${ENCDIR}/0885_QP19.bin -a -f ${ENCDIR}/0885_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP19.log; then
        $DEC -b ${ENCDIR}/0885_QP19.bin --DumpBasename=${DUMPDIR}/0885_QP19 $OPTDEC  > ${DECDIR}/0885_QP19.log
        echo "[INFO] 0885_QP19 decoded"
      else
        echo "[INFO] 0885_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP19 already decoded";
 fi
fi

if (( $1 == 841 )); then
 if [ ! -f ${ENCDIR}/0885_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP22.bin $OPTENC > ${ENCDIR}/0885_QP22.log
    echo "[INFO] 0885_QP22 encoded"
    rm -f ${DECDIR}/0885_QP22.log; # force decode
 else
    echo "[CACHED] 0885_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP22.log ]; then
    if [ -f ${ENCDIR}/0885_QP22.bin -a -f ${ENCDIR}/0885_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP22.log; then
        $DEC -b ${ENCDIR}/0885_QP22.bin --DumpBasename=${DUMPDIR}/0885_QP22 $OPTDEC  > ${DECDIR}/0885_QP22.log
        echo "[INFO] 0885_QP22 decoded"
      else
        echo "[INFO] 0885_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP22 already decoded";
 fi
fi

if (( $1 == 842 )); then
 if [ ! -f ${ENCDIR}/0885_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP24.bin $OPTENC > ${ENCDIR}/0885_QP24.log
    echo "[INFO] 0885_QP24 encoded"
    rm -f ${DECDIR}/0885_QP24.log; # force decode
 else
    echo "[CACHED] 0885_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP24.log ]; then
    if [ -f ${ENCDIR}/0885_QP24.bin -a -f ${ENCDIR}/0885_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP24.log; then
        $DEC -b ${ENCDIR}/0885_QP24.bin --DumpBasename=${DUMPDIR}/0885_QP24 $OPTDEC  > ${DECDIR}/0885_QP24.log
        echo "[INFO] 0885_QP24 decoded"
      else
        echo "[INFO] 0885_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP24 already decoded";
 fi
fi

if (( $1 == 843 )); then
 if [ ! -f ${ENCDIR}/0885_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP27.bin $OPTENC > ${ENCDIR}/0885_QP27.log
    echo "[INFO] 0885_QP27 encoded"
    rm -f ${DECDIR}/0885_QP27.log; # force decode
 else
    echo "[CACHED] 0885_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP27.log ]; then
    if [ -f ${ENCDIR}/0885_QP27.bin -a -f ${ENCDIR}/0885_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP27.log; then
        $DEC -b ${ENCDIR}/0885_QP27.bin --DumpBasename=${DUMPDIR}/0885_QP27 $OPTDEC  > ${DECDIR}/0885_QP27.log
        echo "[INFO] 0885_QP27 decoded"
      else
        echo "[INFO] 0885_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP27 already decoded";
 fi
fi

if (( $1 == 844 )); then
 if [ ! -f ${ENCDIR}/0885_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP29.bin $OPTENC > ${ENCDIR}/0885_QP29.log
    echo "[INFO] 0885_QP29 encoded"
    rm -f ${DECDIR}/0885_QP29.log; # force decode
 else
    echo "[CACHED] 0885_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP29.log ]; then
    if [ -f ${ENCDIR}/0885_QP29.bin -a -f ${ENCDIR}/0885_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP29.log; then
        $DEC -b ${ENCDIR}/0885_QP29.bin --DumpBasename=${DUMPDIR}/0885_QP29 $OPTDEC  > ${DECDIR}/0885_QP29.log
        echo "[INFO] 0885_QP29 decoded"
      else
        echo "[INFO] 0885_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP29 already decoded";
 fi
fi

if (( $1 == 845 )); then
 if [ ! -f ${ENCDIR}/0885_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP32.bin $OPTENC > ${ENCDIR}/0885_QP32.log
    echo "[INFO] 0885_QP32 encoded"
    rm -f ${DECDIR}/0885_QP32.log; # force decode
 else
    echo "[CACHED] 0885_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP32.log ]; then
    if [ -f ${ENCDIR}/0885_QP32.bin -a -f ${ENCDIR}/0885_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP32.log; then
        $DEC -b ${ENCDIR}/0885_QP32.bin --DumpBasename=${DUMPDIR}/0885_QP32 $OPTDEC  > ${DECDIR}/0885_QP32.log
        echo "[INFO] 0885_QP32 decoded"
      else
        echo "[INFO] 0885_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP32 already decoded";
 fi
fi

if (( $1 == 846 )); then
 if [ ! -f ${ENCDIR}/0885_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP34.bin $OPTENC > ${ENCDIR}/0885_QP34.log
    echo "[INFO] 0885_QP34 encoded"
    rm -f ${DECDIR}/0885_QP34.log; # force decode
 else
    echo "[CACHED] 0885_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP34.log ]; then
    if [ -f ${ENCDIR}/0885_QP34.bin -a -f ${ENCDIR}/0885_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP34.log; then
        $DEC -b ${ENCDIR}/0885_QP34.bin --DumpBasename=${DUMPDIR}/0885_QP34 $OPTDEC  > ${DECDIR}/0885_QP34.log
        echo "[INFO] 0885_QP34 decoded"
      else
        echo "[INFO] 0885_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP34 already decoded";
 fi
fi

if (( $1 == 847 )); then
 if [ ! -f ${ENCDIR}/0885_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP37.bin $OPTENC > ${ENCDIR}/0885_QP37.log
    echo "[INFO] 0885_QP37 encoded"
    rm -f ${DECDIR}/0885_QP37.log; # force decode
 else
    echo "[CACHED] 0885_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP37.log ]; then
    if [ -f ${ENCDIR}/0885_QP37.bin -a -f ${ENCDIR}/0885_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP37.log; then
        $DEC -b ${ENCDIR}/0885_QP37.bin --DumpBasename=${DUMPDIR}/0885_QP37 $OPTDEC  > ${DECDIR}/0885_QP37.log
        echo "[INFO] 0885_QP37 decoded"
      else
        echo "[INFO] 0885_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP37 already decoded";
 fi
fi

if (( $1 == 848 )); then
 if [ ! -f ${ENCDIR}/0885_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP39.bin $OPTENC > ${ENCDIR}/0885_QP39.log
    echo "[INFO] 0885_QP39 encoded"
    rm -f ${DECDIR}/0885_QP39.log; # force decode
 else
    echo "[CACHED] 0885_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP39.log ]; then
    if [ -f ${ENCDIR}/0885_QP39.bin -a -f ${ENCDIR}/0885_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP39.log; then
        $DEC -b ${ENCDIR}/0885_QP39.bin --DumpBasename=${DUMPDIR}/0885_QP39 $OPTDEC  > ${DECDIR}/0885_QP39.log
        echo "[INFO] 0885_QP39 decoded"
      else
        echo "[INFO] 0885_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP39 already decoded";
 fi
fi

if (( $1 == 849 )); then
 if [ ! -f ${ENCDIR}/0885_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0885.cfg -i ${YUVDIR}/0885.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0885_QP42.bin $OPTENC > ${ENCDIR}/0885_QP42.log
    echo "[INFO] 0885_QP42 encoded"
    rm -f ${DECDIR}/0885_QP42.log; # force decode
 else
    echo "[CACHED] 0885_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0885_QP42.log ]; then
    if [ -f ${ENCDIR}/0885_QP42.bin -a -f ${ENCDIR}/0885_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0885_QP42.log; then
        $DEC -b ${ENCDIR}/0885_QP42.bin --DumpBasename=${DUMPDIR}/0885_QP42 $OPTDEC  > ${DECDIR}/0885_QP42.log
        echo "[INFO] 0885_QP42 decoded"
      else
        echo "[INFO] 0885_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0885_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0885_QP42 already decoded";
 fi
fi

if (( $1 == 850 )); then
 if [ ! -f ${ENCDIR}/0886_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP19.bin $OPTENC > ${ENCDIR}/0886_QP19.log
    echo "[INFO] 0886_QP19 encoded"
    rm -f ${DECDIR}/0886_QP19.log; # force decode
 else
    echo "[CACHED] 0886_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP19.log ]; then
    if [ -f ${ENCDIR}/0886_QP19.bin -a -f ${ENCDIR}/0886_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP19.log; then
        $DEC -b ${ENCDIR}/0886_QP19.bin --DumpBasename=${DUMPDIR}/0886_QP19 $OPTDEC  > ${DECDIR}/0886_QP19.log
        echo "[INFO] 0886_QP19 decoded"
      else
        echo "[INFO] 0886_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP19 already decoded";
 fi
fi

if (( $1 == 851 )); then
 if [ ! -f ${ENCDIR}/0886_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP22.bin $OPTENC > ${ENCDIR}/0886_QP22.log
    echo "[INFO] 0886_QP22 encoded"
    rm -f ${DECDIR}/0886_QP22.log; # force decode
 else
    echo "[CACHED] 0886_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP22.log ]; then
    if [ -f ${ENCDIR}/0886_QP22.bin -a -f ${ENCDIR}/0886_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP22.log; then
        $DEC -b ${ENCDIR}/0886_QP22.bin --DumpBasename=${DUMPDIR}/0886_QP22 $OPTDEC  > ${DECDIR}/0886_QP22.log
        echo "[INFO] 0886_QP22 decoded"
      else
        echo "[INFO] 0886_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP22 already decoded";
 fi
fi

if (( $1 == 852 )); then
 if [ ! -f ${ENCDIR}/0886_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP24.bin $OPTENC > ${ENCDIR}/0886_QP24.log
    echo "[INFO] 0886_QP24 encoded"
    rm -f ${DECDIR}/0886_QP24.log; # force decode
 else
    echo "[CACHED] 0886_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP24.log ]; then
    if [ -f ${ENCDIR}/0886_QP24.bin -a -f ${ENCDIR}/0886_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP24.log; then
        $DEC -b ${ENCDIR}/0886_QP24.bin --DumpBasename=${DUMPDIR}/0886_QP24 $OPTDEC  > ${DECDIR}/0886_QP24.log
        echo "[INFO] 0886_QP24 decoded"
      else
        echo "[INFO] 0886_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP24 already decoded";
 fi
fi

if (( $1 == 853 )); then
 if [ ! -f ${ENCDIR}/0886_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP27.bin $OPTENC > ${ENCDIR}/0886_QP27.log
    echo "[INFO] 0886_QP27 encoded"
    rm -f ${DECDIR}/0886_QP27.log; # force decode
 else
    echo "[CACHED] 0886_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP27.log ]; then
    if [ -f ${ENCDIR}/0886_QP27.bin -a -f ${ENCDIR}/0886_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP27.log; then
        $DEC -b ${ENCDIR}/0886_QP27.bin --DumpBasename=${DUMPDIR}/0886_QP27 $OPTDEC  > ${DECDIR}/0886_QP27.log
        echo "[INFO] 0886_QP27 decoded"
      else
        echo "[INFO] 0886_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP27 already decoded";
 fi
fi

if (( $1 == 854 )); then
 if [ ! -f ${ENCDIR}/0886_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP29.bin $OPTENC > ${ENCDIR}/0886_QP29.log
    echo "[INFO] 0886_QP29 encoded"
    rm -f ${DECDIR}/0886_QP29.log; # force decode
 else
    echo "[CACHED] 0886_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP29.log ]; then
    if [ -f ${ENCDIR}/0886_QP29.bin -a -f ${ENCDIR}/0886_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP29.log; then
        $DEC -b ${ENCDIR}/0886_QP29.bin --DumpBasename=${DUMPDIR}/0886_QP29 $OPTDEC  > ${DECDIR}/0886_QP29.log
        echo "[INFO] 0886_QP29 decoded"
      else
        echo "[INFO] 0886_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP29 already decoded";
 fi
fi

if (( $1 == 855 )); then
 if [ ! -f ${ENCDIR}/0886_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP32.bin $OPTENC > ${ENCDIR}/0886_QP32.log
    echo "[INFO] 0886_QP32 encoded"
    rm -f ${DECDIR}/0886_QP32.log; # force decode
 else
    echo "[CACHED] 0886_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP32.log ]; then
    if [ -f ${ENCDIR}/0886_QP32.bin -a -f ${ENCDIR}/0886_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP32.log; then
        $DEC -b ${ENCDIR}/0886_QP32.bin --DumpBasename=${DUMPDIR}/0886_QP32 $OPTDEC  > ${DECDIR}/0886_QP32.log
        echo "[INFO] 0886_QP32 decoded"
      else
        echo "[INFO] 0886_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP32 already decoded";
 fi
fi

if (( $1 == 856 )); then
 if [ ! -f ${ENCDIR}/0886_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP34.bin $OPTENC > ${ENCDIR}/0886_QP34.log
    echo "[INFO] 0886_QP34 encoded"
    rm -f ${DECDIR}/0886_QP34.log; # force decode
 else
    echo "[CACHED] 0886_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP34.log ]; then
    if [ -f ${ENCDIR}/0886_QP34.bin -a -f ${ENCDIR}/0886_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP34.log; then
        $DEC -b ${ENCDIR}/0886_QP34.bin --DumpBasename=${DUMPDIR}/0886_QP34 $OPTDEC  > ${DECDIR}/0886_QP34.log
        echo "[INFO] 0886_QP34 decoded"
      else
        echo "[INFO] 0886_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP34 already decoded";
 fi
fi

if (( $1 == 857 )); then
 if [ ! -f ${ENCDIR}/0886_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP37.bin $OPTENC > ${ENCDIR}/0886_QP37.log
    echo "[INFO] 0886_QP37 encoded"
    rm -f ${DECDIR}/0886_QP37.log; # force decode
 else
    echo "[CACHED] 0886_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP37.log ]; then
    if [ -f ${ENCDIR}/0886_QP37.bin -a -f ${ENCDIR}/0886_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP37.log; then
        $DEC -b ${ENCDIR}/0886_QP37.bin --DumpBasename=${DUMPDIR}/0886_QP37 $OPTDEC  > ${DECDIR}/0886_QP37.log
        echo "[INFO] 0886_QP37 decoded"
      else
        echo "[INFO] 0886_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP37 already decoded";
 fi
fi

if (( $1 == 858 )); then
 if [ ! -f ${ENCDIR}/0886_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP39.bin $OPTENC > ${ENCDIR}/0886_QP39.log
    echo "[INFO] 0886_QP39 encoded"
    rm -f ${DECDIR}/0886_QP39.log; # force decode
 else
    echo "[CACHED] 0886_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP39.log ]; then
    if [ -f ${ENCDIR}/0886_QP39.bin -a -f ${ENCDIR}/0886_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP39.log; then
        $DEC -b ${ENCDIR}/0886_QP39.bin --DumpBasename=${DUMPDIR}/0886_QP39 $OPTDEC  > ${DECDIR}/0886_QP39.log
        echo "[INFO] 0886_QP39 decoded"
      else
        echo "[INFO] 0886_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP39 already decoded";
 fi
fi

if (( $1 == 859 )); then
 if [ ! -f ${ENCDIR}/0886_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0886.cfg -i ${YUVDIR}/0886.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0886_QP42.bin $OPTENC > ${ENCDIR}/0886_QP42.log
    echo "[INFO] 0886_QP42 encoded"
    rm -f ${DECDIR}/0886_QP42.log; # force decode
 else
    echo "[CACHED] 0886_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0886_QP42.log ]; then
    if [ -f ${ENCDIR}/0886_QP42.bin -a -f ${ENCDIR}/0886_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0886_QP42.log; then
        $DEC -b ${ENCDIR}/0886_QP42.bin --DumpBasename=${DUMPDIR}/0886_QP42 $OPTDEC  > ${DECDIR}/0886_QP42.log
        echo "[INFO] 0886_QP42 decoded"
      else
        echo "[INFO] 0886_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0886_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0886_QP42 already decoded";
 fi
fi

if (( $1 == 860 )); then
 if [ ! -f ${ENCDIR}/0887_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP19.bin $OPTENC > ${ENCDIR}/0887_QP19.log
    echo "[INFO] 0887_QP19 encoded"
    rm -f ${DECDIR}/0887_QP19.log; # force decode
 else
    echo "[CACHED] 0887_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP19.log ]; then
    if [ -f ${ENCDIR}/0887_QP19.bin -a -f ${ENCDIR}/0887_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP19.log; then
        $DEC -b ${ENCDIR}/0887_QP19.bin --DumpBasename=${DUMPDIR}/0887_QP19 $OPTDEC  > ${DECDIR}/0887_QP19.log
        echo "[INFO] 0887_QP19 decoded"
      else
        echo "[INFO] 0887_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP19 already decoded";
 fi
fi

if (( $1 == 861 )); then
 if [ ! -f ${ENCDIR}/0887_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP22.bin $OPTENC > ${ENCDIR}/0887_QP22.log
    echo "[INFO] 0887_QP22 encoded"
    rm -f ${DECDIR}/0887_QP22.log; # force decode
 else
    echo "[CACHED] 0887_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP22.log ]; then
    if [ -f ${ENCDIR}/0887_QP22.bin -a -f ${ENCDIR}/0887_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP22.log; then
        $DEC -b ${ENCDIR}/0887_QP22.bin --DumpBasename=${DUMPDIR}/0887_QP22 $OPTDEC  > ${DECDIR}/0887_QP22.log
        echo "[INFO] 0887_QP22 decoded"
      else
        echo "[INFO] 0887_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP22 already decoded";
 fi
fi

if (( $1 == 862 )); then
 if [ ! -f ${ENCDIR}/0887_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP24.bin $OPTENC > ${ENCDIR}/0887_QP24.log
    echo "[INFO] 0887_QP24 encoded"
    rm -f ${DECDIR}/0887_QP24.log; # force decode
 else
    echo "[CACHED] 0887_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP24.log ]; then
    if [ -f ${ENCDIR}/0887_QP24.bin -a -f ${ENCDIR}/0887_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP24.log; then
        $DEC -b ${ENCDIR}/0887_QP24.bin --DumpBasename=${DUMPDIR}/0887_QP24 $OPTDEC  > ${DECDIR}/0887_QP24.log
        echo "[INFO] 0887_QP24 decoded"
      else
        echo "[INFO] 0887_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP24 already decoded";
 fi
fi

if (( $1 == 863 )); then
 if [ ! -f ${ENCDIR}/0887_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP27.bin $OPTENC > ${ENCDIR}/0887_QP27.log
    echo "[INFO] 0887_QP27 encoded"
    rm -f ${DECDIR}/0887_QP27.log; # force decode
 else
    echo "[CACHED] 0887_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP27.log ]; then
    if [ -f ${ENCDIR}/0887_QP27.bin -a -f ${ENCDIR}/0887_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP27.log; then
        $DEC -b ${ENCDIR}/0887_QP27.bin --DumpBasename=${DUMPDIR}/0887_QP27 $OPTDEC  > ${DECDIR}/0887_QP27.log
        echo "[INFO] 0887_QP27 decoded"
      else
        echo "[INFO] 0887_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP27 already decoded";
 fi
fi

if (( $1 == 864 )); then
 if [ ! -f ${ENCDIR}/0887_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP29.bin $OPTENC > ${ENCDIR}/0887_QP29.log
    echo "[INFO] 0887_QP29 encoded"
    rm -f ${DECDIR}/0887_QP29.log; # force decode
 else
    echo "[CACHED] 0887_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP29.log ]; then
    if [ -f ${ENCDIR}/0887_QP29.bin -a -f ${ENCDIR}/0887_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP29.log; then
        $DEC -b ${ENCDIR}/0887_QP29.bin --DumpBasename=${DUMPDIR}/0887_QP29 $OPTDEC  > ${DECDIR}/0887_QP29.log
        echo "[INFO] 0887_QP29 decoded"
      else
        echo "[INFO] 0887_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP29 already decoded";
 fi
fi

if (( $1 == 865 )); then
 if [ ! -f ${ENCDIR}/0887_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP32.bin $OPTENC > ${ENCDIR}/0887_QP32.log
    echo "[INFO] 0887_QP32 encoded"
    rm -f ${DECDIR}/0887_QP32.log; # force decode
 else
    echo "[CACHED] 0887_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP32.log ]; then
    if [ -f ${ENCDIR}/0887_QP32.bin -a -f ${ENCDIR}/0887_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP32.log; then
        $DEC -b ${ENCDIR}/0887_QP32.bin --DumpBasename=${DUMPDIR}/0887_QP32 $OPTDEC  > ${DECDIR}/0887_QP32.log
        echo "[INFO] 0887_QP32 decoded"
      else
        echo "[INFO] 0887_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP32 already decoded";
 fi
fi

if (( $1 == 866 )); then
 if [ ! -f ${ENCDIR}/0887_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP34.bin $OPTENC > ${ENCDIR}/0887_QP34.log
    echo "[INFO] 0887_QP34 encoded"
    rm -f ${DECDIR}/0887_QP34.log; # force decode
 else
    echo "[CACHED] 0887_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP34.log ]; then
    if [ -f ${ENCDIR}/0887_QP34.bin -a -f ${ENCDIR}/0887_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP34.log; then
        $DEC -b ${ENCDIR}/0887_QP34.bin --DumpBasename=${DUMPDIR}/0887_QP34 $OPTDEC  > ${DECDIR}/0887_QP34.log
        echo "[INFO] 0887_QP34 decoded"
      else
        echo "[INFO] 0887_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP34 already decoded";
 fi
fi

if (( $1 == 867 )); then
 if [ ! -f ${ENCDIR}/0887_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP37.bin $OPTENC > ${ENCDIR}/0887_QP37.log
    echo "[INFO] 0887_QP37 encoded"
    rm -f ${DECDIR}/0887_QP37.log; # force decode
 else
    echo "[CACHED] 0887_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP37.log ]; then
    if [ -f ${ENCDIR}/0887_QP37.bin -a -f ${ENCDIR}/0887_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP37.log; then
        $DEC -b ${ENCDIR}/0887_QP37.bin --DumpBasename=${DUMPDIR}/0887_QP37 $OPTDEC  > ${DECDIR}/0887_QP37.log
        echo "[INFO] 0887_QP37 decoded"
      else
        echo "[INFO] 0887_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP37 already decoded";
 fi
fi

if (( $1 == 868 )); then
 if [ ! -f ${ENCDIR}/0887_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP39.bin $OPTENC > ${ENCDIR}/0887_QP39.log
    echo "[INFO] 0887_QP39 encoded"
    rm -f ${DECDIR}/0887_QP39.log; # force decode
 else
    echo "[CACHED] 0887_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP39.log ]; then
    if [ -f ${ENCDIR}/0887_QP39.bin -a -f ${ENCDIR}/0887_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP39.log; then
        $DEC -b ${ENCDIR}/0887_QP39.bin --DumpBasename=${DUMPDIR}/0887_QP39 $OPTDEC  > ${DECDIR}/0887_QP39.log
        echo "[INFO] 0887_QP39 decoded"
      else
        echo "[INFO] 0887_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP39 already decoded";
 fi
fi

if (( $1 == 869 )); then
 if [ ! -f ${ENCDIR}/0887_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0887.cfg -i ${YUVDIR}/0887.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0887_QP42.bin $OPTENC > ${ENCDIR}/0887_QP42.log
    echo "[INFO] 0887_QP42 encoded"
    rm -f ${DECDIR}/0887_QP42.log; # force decode
 else
    echo "[CACHED] 0887_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0887_QP42.log ]; then
    if [ -f ${ENCDIR}/0887_QP42.bin -a -f ${ENCDIR}/0887_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0887_QP42.log; then
        $DEC -b ${ENCDIR}/0887_QP42.bin --DumpBasename=${DUMPDIR}/0887_QP42 $OPTDEC  > ${DECDIR}/0887_QP42.log
        echo "[INFO] 0887_QP42 decoded"
      else
        echo "[INFO] 0887_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0887_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0887_QP42 already decoded";
 fi
fi

if (( $1 == 870 )); then
 if [ ! -f ${ENCDIR}/0888_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP19.bin $OPTENC > ${ENCDIR}/0888_QP19.log
    echo "[INFO] 0888_QP19 encoded"
    rm -f ${DECDIR}/0888_QP19.log; # force decode
 else
    echo "[CACHED] 0888_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP19.log ]; then
    if [ -f ${ENCDIR}/0888_QP19.bin -a -f ${ENCDIR}/0888_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP19.log; then
        $DEC -b ${ENCDIR}/0888_QP19.bin --DumpBasename=${DUMPDIR}/0888_QP19 $OPTDEC  > ${DECDIR}/0888_QP19.log
        echo "[INFO] 0888_QP19 decoded"
      else
        echo "[INFO] 0888_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP19 already decoded";
 fi
fi

if (( $1 == 871 )); then
 if [ ! -f ${ENCDIR}/0888_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP22.bin $OPTENC > ${ENCDIR}/0888_QP22.log
    echo "[INFO] 0888_QP22 encoded"
    rm -f ${DECDIR}/0888_QP22.log; # force decode
 else
    echo "[CACHED] 0888_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP22.log ]; then
    if [ -f ${ENCDIR}/0888_QP22.bin -a -f ${ENCDIR}/0888_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP22.log; then
        $DEC -b ${ENCDIR}/0888_QP22.bin --DumpBasename=${DUMPDIR}/0888_QP22 $OPTDEC  > ${DECDIR}/0888_QP22.log
        echo "[INFO] 0888_QP22 decoded"
      else
        echo "[INFO] 0888_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP22 already decoded";
 fi
fi

if (( $1 == 872 )); then
 if [ ! -f ${ENCDIR}/0888_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP24.bin $OPTENC > ${ENCDIR}/0888_QP24.log
    echo "[INFO] 0888_QP24 encoded"
    rm -f ${DECDIR}/0888_QP24.log; # force decode
 else
    echo "[CACHED] 0888_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP24.log ]; then
    if [ -f ${ENCDIR}/0888_QP24.bin -a -f ${ENCDIR}/0888_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP24.log; then
        $DEC -b ${ENCDIR}/0888_QP24.bin --DumpBasename=${DUMPDIR}/0888_QP24 $OPTDEC  > ${DECDIR}/0888_QP24.log
        echo "[INFO] 0888_QP24 decoded"
      else
        echo "[INFO] 0888_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP24 already decoded";
 fi
fi

if (( $1 == 873 )); then
 if [ ! -f ${ENCDIR}/0888_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP27.bin $OPTENC > ${ENCDIR}/0888_QP27.log
    echo "[INFO] 0888_QP27 encoded"
    rm -f ${DECDIR}/0888_QP27.log; # force decode
 else
    echo "[CACHED] 0888_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP27.log ]; then
    if [ -f ${ENCDIR}/0888_QP27.bin -a -f ${ENCDIR}/0888_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP27.log; then
        $DEC -b ${ENCDIR}/0888_QP27.bin --DumpBasename=${DUMPDIR}/0888_QP27 $OPTDEC  > ${DECDIR}/0888_QP27.log
        echo "[INFO] 0888_QP27 decoded"
      else
        echo "[INFO] 0888_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP27 already decoded";
 fi
fi

if (( $1 == 874 )); then
 if [ ! -f ${ENCDIR}/0888_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP29.bin $OPTENC > ${ENCDIR}/0888_QP29.log
    echo "[INFO] 0888_QP29 encoded"
    rm -f ${DECDIR}/0888_QP29.log; # force decode
 else
    echo "[CACHED] 0888_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP29.log ]; then
    if [ -f ${ENCDIR}/0888_QP29.bin -a -f ${ENCDIR}/0888_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP29.log; then
        $DEC -b ${ENCDIR}/0888_QP29.bin --DumpBasename=${DUMPDIR}/0888_QP29 $OPTDEC  > ${DECDIR}/0888_QP29.log
        echo "[INFO] 0888_QP29 decoded"
      else
        echo "[INFO] 0888_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP29 already decoded";
 fi
fi

if (( $1 == 875 )); then
 if [ ! -f ${ENCDIR}/0888_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP32.bin $OPTENC > ${ENCDIR}/0888_QP32.log
    echo "[INFO] 0888_QP32 encoded"
    rm -f ${DECDIR}/0888_QP32.log; # force decode
 else
    echo "[CACHED] 0888_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP32.log ]; then
    if [ -f ${ENCDIR}/0888_QP32.bin -a -f ${ENCDIR}/0888_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP32.log; then
        $DEC -b ${ENCDIR}/0888_QP32.bin --DumpBasename=${DUMPDIR}/0888_QP32 $OPTDEC  > ${DECDIR}/0888_QP32.log
        echo "[INFO] 0888_QP32 decoded"
      else
        echo "[INFO] 0888_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP32 already decoded";
 fi
fi

if (( $1 == 876 )); then
 if [ ! -f ${ENCDIR}/0888_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP34.bin $OPTENC > ${ENCDIR}/0888_QP34.log
    echo "[INFO] 0888_QP34 encoded"
    rm -f ${DECDIR}/0888_QP34.log; # force decode
 else
    echo "[CACHED] 0888_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP34.log ]; then
    if [ -f ${ENCDIR}/0888_QP34.bin -a -f ${ENCDIR}/0888_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP34.log; then
        $DEC -b ${ENCDIR}/0888_QP34.bin --DumpBasename=${DUMPDIR}/0888_QP34 $OPTDEC  > ${DECDIR}/0888_QP34.log
        echo "[INFO] 0888_QP34 decoded"
      else
        echo "[INFO] 0888_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP34 already decoded";
 fi
fi

if (( $1 == 877 )); then
 if [ ! -f ${ENCDIR}/0888_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP37.bin $OPTENC > ${ENCDIR}/0888_QP37.log
    echo "[INFO] 0888_QP37 encoded"
    rm -f ${DECDIR}/0888_QP37.log; # force decode
 else
    echo "[CACHED] 0888_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP37.log ]; then
    if [ -f ${ENCDIR}/0888_QP37.bin -a -f ${ENCDIR}/0888_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP37.log; then
        $DEC -b ${ENCDIR}/0888_QP37.bin --DumpBasename=${DUMPDIR}/0888_QP37 $OPTDEC  > ${DECDIR}/0888_QP37.log
        echo "[INFO] 0888_QP37 decoded"
      else
        echo "[INFO] 0888_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP37 already decoded";
 fi
fi

if (( $1 == 878 )); then
 if [ ! -f ${ENCDIR}/0888_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP39.bin $OPTENC > ${ENCDIR}/0888_QP39.log
    echo "[INFO] 0888_QP39 encoded"
    rm -f ${DECDIR}/0888_QP39.log; # force decode
 else
    echo "[CACHED] 0888_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP39.log ]; then
    if [ -f ${ENCDIR}/0888_QP39.bin -a -f ${ENCDIR}/0888_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP39.log; then
        $DEC -b ${ENCDIR}/0888_QP39.bin --DumpBasename=${DUMPDIR}/0888_QP39 $OPTDEC  > ${DECDIR}/0888_QP39.log
        echo "[INFO] 0888_QP39 decoded"
      else
        echo "[INFO] 0888_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP39 already decoded";
 fi
fi

if (( $1 == 879 )); then
 if [ ! -f ${ENCDIR}/0888_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0888.cfg -i ${YUVDIR}/0888.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0888_QP42.bin $OPTENC > ${ENCDIR}/0888_QP42.log
    echo "[INFO] 0888_QP42 encoded"
    rm -f ${DECDIR}/0888_QP42.log; # force decode
 else
    echo "[CACHED] 0888_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0888_QP42.log ]; then
    if [ -f ${ENCDIR}/0888_QP42.bin -a -f ${ENCDIR}/0888_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0888_QP42.log; then
        $DEC -b ${ENCDIR}/0888_QP42.bin --DumpBasename=${DUMPDIR}/0888_QP42 $OPTDEC  > ${DECDIR}/0888_QP42.log
        echo "[INFO] 0888_QP42 decoded"
      else
        echo "[INFO] 0888_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0888_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0888_QP42 already decoded";
 fi
fi

if (( $1 == 880 )); then
 if [ ! -f ${ENCDIR}/0889_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP19.bin $OPTENC > ${ENCDIR}/0889_QP19.log
    echo "[INFO] 0889_QP19 encoded"
    rm -f ${DECDIR}/0889_QP19.log; # force decode
 else
    echo "[CACHED] 0889_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP19.log ]; then
    if [ -f ${ENCDIR}/0889_QP19.bin -a -f ${ENCDIR}/0889_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP19.log; then
        $DEC -b ${ENCDIR}/0889_QP19.bin --DumpBasename=${DUMPDIR}/0889_QP19 $OPTDEC  > ${DECDIR}/0889_QP19.log
        echo "[INFO] 0889_QP19 decoded"
      else
        echo "[INFO] 0889_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP19 already decoded";
 fi
fi

if (( $1 == 881 )); then
 if [ ! -f ${ENCDIR}/0889_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP22.bin $OPTENC > ${ENCDIR}/0889_QP22.log
    echo "[INFO] 0889_QP22 encoded"
    rm -f ${DECDIR}/0889_QP22.log; # force decode
 else
    echo "[CACHED] 0889_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP22.log ]; then
    if [ -f ${ENCDIR}/0889_QP22.bin -a -f ${ENCDIR}/0889_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP22.log; then
        $DEC -b ${ENCDIR}/0889_QP22.bin --DumpBasename=${DUMPDIR}/0889_QP22 $OPTDEC  > ${DECDIR}/0889_QP22.log
        echo "[INFO] 0889_QP22 decoded"
      else
        echo "[INFO] 0889_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP22 already decoded";
 fi
fi

if (( $1 == 882 )); then
 if [ ! -f ${ENCDIR}/0889_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP24.bin $OPTENC > ${ENCDIR}/0889_QP24.log
    echo "[INFO] 0889_QP24 encoded"
    rm -f ${DECDIR}/0889_QP24.log; # force decode
 else
    echo "[CACHED] 0889_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP24.log ]; then
    if [ -f ${ENCDIR}/0889_QP24.bin -a -f ${ENCDIR}/0889_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP24.log; then
        $DEC -b ${ENCDIR}/0889_QP24.bin --DumpBasename=${DUMPDIR}/0889_QP24 $OPTDEC  > ${DECDIR}/0889_QP24.log
        echo "[INFO] 0889_QP24 decoded"
      else
        echo "[INFO] 0889_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP24 already decoded";
 fi
fi

if (( $1 == 883 )); then
 if [ ! -f ${ENCDIR}/0889_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP27.bin $OPTENC > ${ENCDIR}/0889_QP27.log
    echo "[INFO] 0889_QP27 encoded"
    rm -f ${DECDIR}/0889_QP27.log; # force decode
 else
    echo "[CACHED] 0889_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP27.log ]; then
    if [ -f ${ENCDIR}/0889_QP27.bin -a -f ${ENCDIR}/0889_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP27.log; then
        $DEC -b ${ENCDIR}/0889_QP27.bin --DumpBasename=${DUMPDIR}/0889_QP27 $OPTDEC  > ${DECDIR}/0889_QP27.log
        echo "[INFO] 0889_QP27 decoded"
      else
        echo "[INFO] 0889_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP27 already decoded";
 fi
fi

if (( $1 == 884 )); then
 if [ ! -f ${ENCDIR}/0889_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP29.bin $OPTENC > ${ENCDIR}/0889_QP29.log
    echo "[INFO] 0889_QP29 encoded"
    rm -f ${DECDIR}/0889_QP29.log; # force decode
 else
    echo "[CACHED] 0889_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP29.log ]; then
    if [ -f ${ENCDIR}/0889_QP29.bin -a -f ${ENCDIR}/0889_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP29.log; then
        $DEC -b ${ENCDIR}/0889_QP29.bin --DumpBasename=${DUMPDIR}/0889_QP29 $OPTDEC  > ${DECDIR}/0889_QP29.log
        echo "[INFO] 0889_QP29 decoded"
      else
        echo "[INFO] 0889_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP29 already decoded";
 fi
fi

if (( $1 == 885 )); then
 if [ ! -f ${ENCDIR}/0889_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP32.bin $OPTENC > ${ENCDIR}/0889_QP32.log
    echo "[INFO] 0889_QP32 encoded"
    rm -f ${DECDIR}/0889_QP32.log; # force decode
 else
    echo "[CACHED] 0889_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP32.log ]; then
    if [ -f ${ENCDIR}/0889_QP32.bin -a -f ${ENCDIR}/0889_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP32.log; then
        $DEC -b ${ENCDIR}/0889_QP32.bin --DumpBasename=${DUMPDIR}/0889_QP32 $OPTDEC  > ${DECDIR}/0889_QP32.log
        echo "[INFO] 0889_QP32 decoded"
      else
        echo "[INFO] 0889_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP32 already decoded";
 fi
fi

if (( $1 == 886 )); then
 if [ ! -f ${ENCDIR}/0889_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP34.bin $OPTENC > ${ENCDIR}/0889_QP34.log
    echo "[INFO] 0889_QP34 encoded"
    rm -f ${DECDIR}/0889_QP34.log; # force decode
 else
    echo "[CACHED] 0889_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP34.log ]; then
    if [ -f ${ENCDIR}/0889_QP34.bin -a -f ${ENCDIR}/0889_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP34.log; then
        $DEC -b ${ENCDIR}/0889_QP34.bin --DumpBasename=${DUMPDIR}/0889_QP34 $OPTDEC  > ${DECDIR}/0889_QP34.log
        echo "[INFO] 0889_QP34 decoded"
      else
        echo "[INFO] 0889_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP34 already decoded";
 fi
fi

if (( $1 == 887 )); then
 if [ ! -f ${ENCDIR}/0889_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP37.bin $OPTENC > ${ENCDIR}/0889_QP37.log
    echo "[INFO] 0889_QP37 encoded"
    rm -f ${DECDIR}/0889_QP37.log; # force decode
 else
    echo "[CACHED] 0889_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP37.log ]; then
    if [ -f ${ENCDIR}/0889_QP37.bin -a -f ${ENCDIR}/0889_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP37.log; then
        $DEC -b ${ENCDIR}/0889_QP37.bin --DumpBasename=${DUMPDIR}/0889_QP37 $OPTDEC  > ${DECDIR}/0889_QP37.log
        echo "[INFO] 0889_QP37 decoded"
      else
        echo "[INFO] 0889_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP37 already decoded";
 fi
fi

if (( $1 == 888 )); then
 if [ ! -f ${ENCDIR}/0889_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP39.bin $OPTENC > ${ENCDIR}/0889_QP39.log
    echo "[INFO] 0889_QP39 encoded"
    rm -f ${DECDIR}/0889_QP39.log; # force decode
 else
    echo "[CACHED] 0889_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP39.log ]; then
    if [ -f ${ENCDIR}/0889_QP39.bin -a -f ${ENCDIR}/0889_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP39.log; then
        $DEC -b ${ENCDIR}/0889_QP39.bin --DumpBasename=${DUMPDIR}/0889_QP39 $OPTDEC  > ${DECDIR}/0889_QP39.log
        echo "[INFO] 0889_QP39 decoded"
      else
        echo "[INFO] 0889_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP39 already decoded";
 fi
fi

if (( $1 == 889 )); then
 if [ ! -f ${ENCDIR}/0889_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0889.cfg -i ${YUVDIR}/0889.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0889_QP42.bin $OPTENC > ${ENCDIR}/0889_QP42.log
    echo "[INFO] 0889_QP42 encoded"
    rm -f ${DECDIR}/0889_QP42.log; # force decode
 else
    echo "[CACHED] 0889_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0889_QP42.log ]; then
    if [ -f ${ENCDIR}/0889_QP42.bin -a -f ${ENCDIR}/0889_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0889_QP42.log; then
        $DEC -b ${ENCDIR}/0889_QP42.bin --DumpBasename=${DUMPDIR}/0889_QP42 $OPTDEC  > ${DECDIR}/0889_QP42.log
        echo "[INFO] 0889_QP42 decoded"
      else
        echo "[INFO] 0889_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0889_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0889_QP42 already decoded";
 fi
fi

if (( $1 == 890 )); then
 if [ ! -f ${ENCDIR}/0890_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP19.bin $OPTENC > ${ENCDIR}/0890_QP19.log
    echo "[INFO] 0890_QP19 encoded"
    rm -f ${DECDIR}/0890_QP19.log; # force decode
 else
    echo "[CACHED] 0890_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP19.log ]; then
    if [ -f ${ENCDIR}/0890_QP19.bin -a -f ${ENCDIR}/0890_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP19.log; then
        $DEC -b ${ENCDIR}/0890_QP19.bin --DumpBasename=${DUMPDIR}/0890_QP19 $OPTDEC  > ${DECDIR}/0890_QP19.log
        echo "[INFO] 0890_QP19 decoded"
      else
        echo "[INFO] 0890_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP19 already decoded";
 fi
fi

if (( $1 == 891 )); then
 if [ ! -f ${ENCDIR}/0890_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP22.bin $OPTENC > ${ENCDIR}/0890_QP22.log
    echo "[INFO] 0890_QP22 encoded"
    rm -f ${DECDIR}/0890_QP22.log; # force decode
 else
    echo "[CACHED] 0890_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP22.log ]; then
    if [ -f ${ENCDIR}/0890_QP22.bin -a -f ${ENCDIR}/0890_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP22.log; then
        $DEC -b ${ENCDIR}/0890_QP22.bin --DumpBasename=${DUMPDIR}/0890_QP22 $OPTDEC  > ${DECDIR}/0890_QP22.log
        echo "[INFO] 0890_QP22 decoded"
      else
        echo "[INFO] 0890_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP22 already decoded";
 fi
fi

if (( $1 == 892 )); then
 if [ ! -f ${ENCDIR}/0890_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP24.bin $OPTENC > ${ENCDIR}/0890_QP24.log
    echo "[INFO] 0890_QP24 encoded"
    rm -f ${DECDIR}/0890_QP24.log; # force decode
 else
    echo "[CACHED] 0890_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP24.log ]; then
    if [ -f ${ENCDIR}/0890_QP24.bin -a -f ${ENCDIR}/0890_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP24.log; then
        $DEC -b ${ENCDIR}/0890_QP24.bin --DumpBasename=${DUMPDIR}/0890_QP24 $OPTDEC  > ${DECDIR}/0890_QP24.log
        echo "[INFO] 0890_QP24 decoded"
      else
        echo "[INFO] 0890_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP24 already decoded";
 fi
fi

if (( $1 == 893 )); then
 if [ ! -f ${ENCDIR}/0890_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP27.bin $OPTENC > ${ENCDIR}/0890_QP27.log
    echo "[INFO] 0890_QP27 encoded"
    rm -f ${DECDIR}/0890_QP27.log; # force decode
 else
    echo "[CACHED] 0890_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP27.log ]; then
    if [ -f ${ENCDIR}/0890_QP27.bin -a -f ${ENCDIR}/0890_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP27.log; then
        $DEC -b ${ENCDIR}/0890_QP27.bin --DumpBasename=${DUMPDIR}/0890_QP27 $OPTDEC  > ${DECDIR}/0890_QP27.log
        echo "[INFO] 0890_QP27 decoded"
      else
        echo "[INFO] 0890_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP27 already decoded";
 fi
fi

if (( $1 == 894 )); then
 if [ ! -f ${ENCDIR}/0890_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP29.bin $OPTENC > ${ENCDIR}/0890_QP29.log
    echo "[INFO] 0890_QP29 encoded"
    rm -f ${DECDIR}/0890_QP29.log; # force decode
 else
    echo "[CACHED] 0890_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP29.log ]; then
    if [ -f ${ENCDIR}/0890_QP29.bin -a -f ${ENCDIR}/0890_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP29.log; then
        $DEC -b ${ENCDIR}/0890_QP29.bin --DumpBasename=${DUMPDIR}/0890_QP29 $OPTDEC  > ${DECDIR}/0890_QP29.log
        echo "[INFO] 0890_QP29 decoded"
      else
        echo "[INFO] 0890_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP29 already decoded";
 fi
fi

if (( $1 == 895 )); then
 if [ ! -f ${ENCDIR}/0890_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP32.bin $OPTENC > ${ENCDIR}/0890_QP32.log
    echo "[INFO] 0890_QP32 encoded"
    rm -f ${DECDIR}/0890_QP32.log; # force decode
 else
    echo "[CACHED] 0890_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP32.log ]; then
    if [ -f ${ENCDIR}/0890_QP32.bin -a -f ${ENCDIR}/0890_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP32.log; then
        $DEC -b ${ENCDIR}/0890_QP32.bin --DumpBasename=${DUMPDIR}/0890_QP32 $OPTDEC  > ${DECDIR}/0890_QP32.log
        echo "[INFO] 0890_QP32 decoded"
      else
        echo "[INFO] 0890_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP32 already decoded";
 fi
fi

if (( $1 == 896 )); then
 if [ ! -f ${ENCDIR}/0890_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP34.bin $OPTENC > ${ENCDIR}/0890_QP34.log
    echo "[INFO] 0890_QP34 encoded"
    rm -f ${DECDIR}/0890_QP34.log; # force decode
 else
    echo "[CACHED] 0890_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP34.log ]; then
    if [ -f ${ENCDIR}/0890_QP34.bin -a -f ${ENCDIR}/0890_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP34.log; then
        $DEC -b ${ENCDIR}/0890_QP34.bin --DumpBasename=${DUMPDIR}/0890_QP34 $OPTDEC  > ${DECDIR}/0890_QP34.log
        echo "[INFO] 0890_QP34 decoded"
      else
        echo "[INFO] 0890_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP34 already decoded";
 fi
fi

if (( $1 == 897 )); then
 if [ ! -f ${ENCDIR}/0890_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP37.bin $OPTENC > ${ENCDIR}/0890_QP37.log
    echo "[INFO] 0890_QP37 encoded"
    rm -f ${DECDIR}/0890_QP37.log; # force decode
 else
    echo "[CACHED] 0890_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP37.log ]; then
    if [ -f ${ENCDIR}/0890_QP37.bin -a -f ${ENCDIR}/0890_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP37.log; then
        $DEC -b ${ENCDIR}/0890_QP37.bin --DumpBasename=${DUMPDIR}/0890_QP37 $OPTDEC  > ${DECDIR}/0890_QP37.log
        echo "[INFO] 0890_QP37 decoded"
      else
        echo "[INFO] 0890_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP37 already decoded";
 fi
fi

if (( $1 == 898 )); then
 if [ ! -f ${ENCDIR}/0890_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP39.bin $OPTENC > ${ENCDIR}/0890_QP39.log
    echo "[INFO] 0890_QP39 encoded"
    rm -f ${DECDIR}/0890_QP39.log; # force decode
 else
    echo "[CACHED] 0890_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP39.log ]; then
    if [ -f ${ENCDIR}/0890_QP39.bin -a -f ${ENCDIR}/0890_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP39.log; then
        $DEC -b ${ENCDIR}/0890_QP39.bin --DumpBasename=${DUMPDIR}/0890_QP39 $OPTDEC  > ${DECDIR}/0890_QP39.log
        echo "[INFO] 0890_QP39 decoded"
      else
        echo "[INFO] 0890_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP39 already decoded";
 fi
fi

if (( $1 == 899 )); then
 if [ ! -f ${ENCDIR}/0890_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0890.cfg -i ${YUVDIR}/0890.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0890_QP42.bin $OPTENC > ${ENCDIR}/0890_QP42.log
    echo "[INFO] 0890_QP42 encoded"
    rm -f ${DECDIR}/0890_QP42.log; # force decode
 else
    echo "[CACHED] 0890_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0890_QP42.log ]; then
    if [ -f ${ENCDIR}/0890_QP42.bin -a -f ${ENCDIR}/0890_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0890_QP42.log; then
        $DEC -b ${ENCDIR}/0890_QP42.bin --DumpBasename=${DUMPDIR}/0890_QP42 $OPTDEC  > ${DECDIR}/0890_QP42.log
        echo "[INFO] 0890_QP42 decoded"
      else
        echo "[INFO] 0890_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0890_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0890_QP42 already decoded";
 fi
fi

if (( $1 == 900 )); then
 if [ ! -f ${ENCDIR}/0891_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP19.bin $OPTENC > ${ENCDIR}/0891_QP19.log
    echo "[INFO] 0891_QP19 encoded"
    rm -f ${DECDIR}/0891_QP19.log; # force decode
 else
    echo "[CACHED] 0891_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP19.log ]; then
    if [ -f ${ENCDIR}/0891_QP19.bin -a -f ${ENCDIR}/0891_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP19.log; then
        $DEC -b ${ENCDIR}/0891_QP19.bin --DumpBasename=${DUMPDIR}/0891_QP19 $OPTDEC  > ${DECDIR}/0891_QP19.log
        echo "[INFO] 0891_QP19 decoded"
      else
        echo "[INFO] 0891_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP19 already decoded";
 fi
fi

if (( $1 == 901 )); then
 if [ ! -f ${ENCDIR}/0891_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP22.bin $OPTENC > ${ENCDIR}/0891_QP22.log
    echo "[INFO] 0891_QP22 encoded"
    rm -f ${DECDIR}/0891_QP22.log; # force decode
 else
    echo "[CACHED] 0891_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP22.log ]; then
    if [ -f ${ENCDIR}/0891_QP22.bin -a -f ${ENCDIR}/0891_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP22.log; then
        $DEC -b ${ENCDIR}/0891_QP22.bin --DumpBasename=${DUMPDIR}/0891_QP22 $OPTDEC  > ${DECDIR}/0891_QP22.log
        echo "[INFO] 0891_QP22 decoded"
      else
        echo "[INFO] 0891_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP22 already decoded";
 fi
fi

if (( $1 == 902 )); then
 if [ ! -f ${ENCDIR}/0891_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP24.bin $OPTENC > ${ENCDIR}/0891_QP24.log
    echo "[INFO] 0891_QP24 encoded"
    rm -f ${DECDIR}/0891_QP24.log; # force decode
 else
    echo "[CACHED] 0891_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP24.log ]; then
    if [ -f ${ENCDIR}/0891_QP24.bin -a -f ${ENCDIR}/0891_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP24.log; then
        $DEC -b ${ENCDIR}/0891_QP24.bin --DumpBasename=${DUMPDIR}/0891_QP24 $OPTDEC  > ${DECDIR}/0891_QP24.log
        echo "[INFO] 0891_QP24 decoded"
      else
        echo "[INFO] 0891_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP24 already decoded";
 fi
fi

if (( $1 == 903 )); then
 if [ ! -f ${ENCDIR}/0891_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP27.bin $OPTENC > ${ENCDIR}/0891_QP27.log
    echo "[INFO] 0891_QP27 encoded"
    rm -f ${DECDIR}/0891_QP27.log; # force decode
 else
    echo "[CACHED] 0891_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP27.log ]; then
    if [ -f ${ENCDIR}/0891_QP27.bin -a -f ${ENCDIR}/0891_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP27.log; then
        $DEC -b ${ENCDIR}/0891_QP27.bin --DumpBasename=${DUMPDIR}/0891_QP27 $OPTDEC  > ${DECDIR}/0891_QP27.log
        echo "[INFO] 0891_QP27 decoded"
      else
        echo "[INFO] 0891_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP27 already decoded";
 fi
fi

if (( $1 == 904 )); then
 if [ ! -f ${ENCDIR}/0891_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP29.bin $OPTENC > ${ENCDIR}/0891_QP29.log
    echo "[INFO] 0891_QP29 encoded"
    rm -f ${DECDIR}/0891_QP29.log; # force decode
 else
    echo "[CACHED] 0891_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP29.log ]; then
    if [ -f ${ENCDIR}/0891_QP29.bin -a -f ${ENCDIR}/0891_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP29.log; then
        $DEC -b ${ENCDIR}/0891_QP29.bin --DumpBasename=${DUMPDIR}/0891_QP29 $OPTDEC  > ${DECDIR}/0891_QP29.log
        echo "[INFO] 0891_QP29 decoded"
      else
        echo "[INFO] 0891_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP29 already decoded";
 fi
fi

if (( $1 == 905 )); then
 if [ ! -f ${ENCDIR}/0891_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP32.bin $OPTENC > ${ENCDIR}/0891_QP32.log
    echo "[INFO] 0891_QP32 encoded"
    rm -f ${DECDIR}/0891_QP32.log; # force decode
 else
    echo "[CACHED] 0891_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP32.log ]; then
    if [ -f ${ENCDIR}/0891_QP32.bin -a -f ${ENCDIR}/0891_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP32.log; then
        $DEC -b ${ENCDIR}/0891_QP32.bin --DumpBasename=${DUMPDIR}/0891_QP32 $OPTDEC  > ${DECDIR}/0891_QP32.log
        echo "[INFO] 0891_QP32 decoded"
      else
        echo "[INFO] 0891_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP32 already decoded";
 fi
fi

if (( $1 == 906 )); then
 if [ ! -f ${ENCDIR}/0891_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP34.bin $OPTENC > ${ENCDIR}/0891_QP34.log
    echo "[INFO] 0891_QP34 encoded"
    rm -f ${DECDIR}/0891_QP34.log; # force decode
 else
    echo "[CACHED] 0891_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP34.log ]; then
    if [ -f ${ENCDIR}/0891_QP34.bin -a -f ${ENCDIR}/0891_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP34.log; then
        $DEC -b ${ENCDIR}/0891_QP34.bin --DumpBasename=${DUMPDIR}/0891_QP34 $OPTDEC  > ${DECDIR}/0891_QP34.log
        echo "[INFO] 0891_QP34 decoded"
      else
        echo "[INFO] 0891_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP34 already decoded";
 fi
fi

if (( $1 == 907 )); then
 if [ ! -f ${ENCDIR}/0891_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP37.bin $OPTENC > ${ENCDIR}/0891_QP37.log
    echo "[INFO] 0891_QP37 encoded"
    rm -f ${DECDIR}/0891_QP37.log; # force decode
 else
    echo "[CACHED] 0891_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP37.log ]; then
    if [ -f ${ENCDIR}/0891_QP37.bin -a -f ${ENCDIR}/0891_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP37.log; then
        $DEC -b ${ENCDIR}/0891_QP37.bin --DumpBasename=${DUMPDIR}/0891_QP37 $OPTDEC  > ${DECDIR}/0891_QP37.log
        echo "[INFO] 0891_QP37 decoded"
      else
        echo "[INFO] 0891_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP37 already decoded";
 fi
fi

if (( $1 == 908 )); then
 if [ ! -f ${ENCDIR}/0891_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP39.bin $OPTENC > ${ENCDIR}/0891_QP39.log
    echo "[INFO] 0891_QP39 encoded"
    rm -f ${DECDIR}/0891_QP39.log; # force decode
 else
    echo "[CACHED] 0891_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP39.log ]; then
    if [ -f ${ENCDIR}/0891_QP39.bin -a -f ${ENCDIR}/0891_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP39.log; then
        $DEC -b ${ENCDIR}/0891_QP39.bin --DumpBasename=${DUMPDIR}/0891_QP39 $OPTDEC  > ${DECDIR}/0891_QP39.log
        echo "[INFO] 0891_QP39 decoded"
      else
        echo "[INFO] 0891_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP39 already decoded";
 fi
fi

if (( $1 == 909 )); then
 if [ ! -f ${ENCDIR}/0891_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0891.cfg -i ${YUVDIR}/0891.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0891_QP42.bin $OPTENC > ${ENCDIR}/0891_QP42.log
    echo "[INFO] 0891_QP42 encoded"
    rm -f ${DECDIR}/0891_QP42.log; # force decode
 else
    echo "[CACHED] 0891_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0891_QP42.log ]; then
    if [ -f ${ENCDIR}/0891_QP42.bin -a -f ${ENCDIR}/0891_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0891_QP42.log; then
        $DEC -b ${ENCDIR}/0891_QP42.bin --DumpBasename=${DUMPDIR}/0891_QP42 $OPTDEC  > ${DECDIR}/0891_QP42.log
        echo "[INFO] 0891_QP42 decoded"
      else
        echo "[INFO] 0891_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0891_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0891_QP42 already decoded";
 fi
fi

if (( $1 == 910 )); then
 if [ ! -f ${ENCDIR}/0892_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP19.bin $OPTENC > ${ENCDIR}/0892_QP19.log
    echo "[INFO] 0892_QP19 encoded"
    rm -f ${DECDIR}/0892_QP19.log; # force decode
 else
    echo "[CACHED] 0892_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP19.log ]; then
    if [ -f ${ENCDIR}/0892_QP19.bin -a -f ${ENCDIR}/0892_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP19.log; then
        $DEC -b ${ENCDIR}/0892_QP19.bin --DumpBasename=${DUMPDIR}/0892_QP19 $OPTDEC  > ${DECDIR}/0892_QP19.log
        echo "[INFO] 0892_QP19 decoded"
      else
        echo "[INFO] 0892_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP19 already decoded";
 fi
fi

if (( $1 == 911 )); then
 if [ ! -f ${ENCDIR}/0892_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP22.bin $OPTENC > ${ENCDIR}/0892_QP22.log
    echo "[INFO] 0892_QP22 encoded"
    rm -f ${DECDIR}/0892_QP22.log; # force decode
 else
    echo "[CACHED] 0892_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP22.log ]; then
    if [ -f ${ENCDIR}/0892_QP22.bin -a -f ${ENCDIR}/0892_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP22.log; then
        $DEC -b ${ENCDIR}/0892_QP22.bin --DumpBasename=${DUMPDIR}/0892_QP22 $OPTDEC  > ${DECDIR}/0892_QP22.log
        echo "[INFO] 0892_QP22 decoded"
      else
        echo "[INFO] 0892_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP22 already decoded";
 fi
fi

if (( $1 == 912 )); then
 if [ ! -f ${ENCDIR}/0892_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP24.bin $OPTENC > ${ENCDIR}/0892_QP24.log
    echo "[INFO] 0892_QP24 encoded"
    rm -f ${DECDIR}/0892_QP24.log; # force decode
 else
    echo "[CACHED] 0892_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP24.log ]; then
    if [ -f ${ENCDIR}/0892_QP24.bin -a -f ${ENCDIR}/0892_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP24.log; then
        $DEC -b ${ENCDIR}/0892_QP24.bin --DumpBasename=${DUMPDIR}/0892_QP24 $OPTDEC  > ${DECDIR}/0892_QP24.log
        echo "[INFO] 0892_QP24 decoded"
      else
        echo "[INFO] 0892_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP24 already decoded";
 fi
fi

if (( $1 == 913 )); then
 if [ ! -f ${ENCDIR}/0892_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP27.bin $OPTENC > ${ENCDIR}/0892_QP27.log
    echo "[INFO] 0892_QP27 encoded"
    rm -f ${DECDIR}/0892_QP27.log; # force decode
 else
    echo "[CACHED] 0892_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP27.log ]; then
    if [ -f ${ENCDIR}/0892_QP27.bin -a -f ${ENCDIR}/0892_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP27.log; then
        $DEC -b ${ENCDIR}/0892_QP27.bin --DumpBasename=${DUMPDIR}/0892_QP27 $OPTDEC  > ${DECDIR}/0892_QP27.log
        echo "[INFO] 0892_QP27 decoded"
      else
        echo "[INFO] 0892_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP27 already decoded";
 fi
fi

if (( $1 == 914 )); then
 if [ ! -f ${ENCDIR}/0892_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP29.bin $OPTENC > ${ENCDIR}/0892_QP29.log
    echo "[INFO] 0892_QP29 encoded"
    rm -f ${DECDIR}/0892_QP29.log; # force decode
 else
    echo "[CACHED] 0892_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP29.log ]; then
    if [ -f ${ENCDIR}/0892_QP29.bin -a -f ${ENCDIR}/0892_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP29.log; then
        $DEC -b ${ENCDIR}/0892_QP29.bin --DumpBasename=${DUMPDIR}/0892_QP29 $OPTDEC  > ${DECDIR}/0892_QP29.log
        echo "[INFO] 0892_QP29 decoded"
      else
        echo "[INFO] 0892_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP29 already decoded";
 fi
fi

if (( $1 == 915 )); then
 if [ ! -f ${ENCDIR}/0892_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP32.bin $OPTENC > ${ENCDIR}/0892_QP32.log
    echo "[INFO] 0892_QP32 encoded"
    rm -f ${DECDIR}/0892_QP32.log; # force decode
 else
    echo "[CACHED] 0892_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP32.log ]; then
    if [ -f ${ENCDIR}/0892_QP32.bin -a -f ${ENCDIR}/0892_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP32.log; then
        $DEC -b ${ENCDIR}/0892_QP32.bin --DumpBasename=${DUMPDIR}/0892_QP32 $OPTDEC  > ${DECDIR}/0892_QP32.log
        echo "[INFO] 0892_QP32 decoded"
      else
        echo "[INFO] 0892_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP32 already decoded";
 fi
fi

if (( $1 == 916 )); then
 if [ ! -f ${ENCDIR}/0892_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP34.bin $OPTENC > ${ENCDIR}/0892_QP34.log
    echo "[INFO] 0892_QP34 encoded"
    rm -f ${DECDIR}/0892_QP34.log; # force decode
 else
    echo "[CACHED] 0892_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP34.log ]; then
    if [ -f ${ENCDIR}/0892_QP34.bin -a -f ${ENCDIR}/0892_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP34.log; then
        $DEC -b ${ENCDIR}/0892_QP34.bin --DumpBasename=${DUMPDIR}/0892_QP34 $OPTDEC  > ${DECDIR}/0892_QP34.log
        echo "[INFO] 0892_QP34 decoded"
      else
        echo "[INFO] 0892_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP34 already decoded";
 fi
fi

if (( $1 == 917 )); then
 if [ ! -f ${ENCDIR}/0892_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP37.bin $OPTENC > ${ENCDIR}/0892_QP37.log
    echo "[INFO] 0892_QP37 encoded"
    rm -f ${DECDIR}/0892_QP37.log; # force decode
 else
    echo "[CACHED] 0892_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP37.log ]; then
    if [ -f ${ENCDIR}/0892_QP37.bin -a -f ${ENCDIR}/0892_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP37.log; then
        $DEC -b ${ENCDIR}/0892_QP37.bin --DumpBasename=${DUMPDIR}/0892_QP37 $OPTDEC  > ${DECDIR}/0892_QP37.log
        echo "[INFO] 0892_QP37 decoded"
      else
        echo "[INFO] 0892_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP37 already decoded";
 fi
fi

if (( $1 == 918 )); then
 if [ ! -f ${ENCDIR}/0892_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP39.bin $OPTENC > ${ENCDIR}/0892_QP39.log
    echo "[INFO] 0892_QP39 encoded"
    rm -f ${DECDIR}/0892_QP39.log; # force decode
 else
    echo "[CACHED] 0892_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP39.log ]; then
    if [ -f ${ENCDIR}/0892_QP39.bin -a -f ${ENCDIR}/0892_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP39.log; then
        $DEC -b ${ENCDIR}/0892_QP39.bin --DumpBasename=${DUMPDIR}/0892_QP39 $OPTDEC  > ${DECDIR}/0892_QP39.log
        echo "[INFO] 0892_QP39 decoded"
      else
        echo "[INFO] 0892_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP39 already decoded";
 fi
fi

if (( $1 == 919 )); then
 if [ ! -f ${ENCDIR}/0892_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0892.cfg -i ${YUVDIR}/0892.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0892_QP42.bin $OPTENC > ${ENCDIR}/0892_QP42.log
    echo "[INFO] 0892_QP42 encoded"
    rm -f ${DECDIR}/0892_QP42.log; # force decode
 else
    echo "[CACHED] 0892_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0892_QP42.log ]; then
    if [ -f ${ENCDIR}/0892_QP42.bin -a -f ${ENCDIR}/0892_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0892_QP42.log; then
        $DEC -b ${ENCDIR}/0892_QP42.bin --DumpBasename=${DUMPDIR}/0892_QP42 $OPTDEC  > ${DECDIR}/0892_QP42.log
        echo "[INFO] 0892_QP42 decoded"
      else
        echo "[INFO] 0892_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0892_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0892_QP42 already decoded";
 fi
fi

if (( $1 == 920 )); then
 if [ ! -f ${ENCDIR}/0893_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP19.bin $OPTENC > ${ENCDIR}/0893_QP19.log
    echo "[INFO] 0893_QP19 encoded"
    rm -f ${DECDIR}/0893_QP19.log; # force decode
 else
    echo "[CACHED] 0893_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP19.log ]; then
    if [ -f ${ENCDIR}/0893_QP19.bin -a -f ${ENCDIR}/0893_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP19.log; then
        $DEC -b ${ENCDIR}/0893_QP19.bin --DumpBasename=${DUMPDIR}/0893_QP19 $OPTDEC  > ${DECDIR}/0893_QP19.log
        echo "[INFO] 0893_QP19 decoded"
      else
        echo "[INFO] 0893_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP19 already decoded";
 fi
fi

if (( $1 == 921 )); then
 if [ ! -f ${ENCDIR}/0893_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP22.bin $OPTENC > ${ENCDIR}/0893_QP22.log
    echo "[INFO] 0893_QP22 encoded"
    rm -f ${DECDIR}/0893_QP22.log; # force decode
 else
    echo "[CACHED] 0893_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP22.log ]; then
    if [ -f ${ENCDIR}/0893_QP22.bin -a -f ${ENCDIR}/0893_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP22.log; then
        $DEC -b ${ENCDIR}/0893_QP22.bin --DumpBasename=${DUMPDIR}/0893_QP22 $OPTDEC  > ${DECDIR}/0893_QP22.log
        echo "[INFO] 0893_QP22 decoded"
      else
        echo "[INFO] 0893_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP22 already decoded";
 fi
fi

if (( $1 == 922 )); then
 if [ ! -f ${ENCDIR}/0893_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP24.bin $OPTENC > ${ENCDIR}/0893_QP24.log
    echo "[INFO] 0893_QP24 encoded"
    rm -f ${DECDIR}/0893_QP24.log; # force decode
 else
    echo "[CACHED] 0893_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP24.log ]; then
    if [ -f ${ENCDIR}/0893_QP24.bin -a -f ${ENCDIR}/0893_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP24.log; then
        $DEC -b ${ENCDIR}/0893_QP24.bin --DumpBasename=${DUMPDIR}/0893_QP24 $OPTDEC  > ${DECDIR}/0893_QP24.log
        echo "[INFO] 0893_QP24 decoded"
      else
        echo "[INFO] 0893_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP24 already decoded";
 fi
fi

if (( $1 == 923 )); then
 if [ ! -f ${ENCDIR}/0893_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP27.bin $OPTENC > ${ENCDIR}/0893_QP27.log
    echo "[INFO] 0893_QP27 encoded"
    rm -f ${DECDIR}/0893_QP27.log; # force decode
 else
    echo "[CACHED] 0893_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP27.log ]; then
    if [ -f ${ENCDIR}/0893_QP27.bin -a -f ${ENCDIR}/0893_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP27.log; then
        $DEC -b ${ENCDIR}/0893_QP27.bin --DumpBasename=${DUMPDIR}/0893_QP27 $OPTDEC  > ${DECDIR}/0893_QP27.log
        echo "[INFO] 0893_QP27 decoded"
      else
        echo "[INFO] 0893_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP27 already decoded";
 fi
fi

if (( $1 == 924 )); then
 if [ ! -f ${ENCDIR}/0893_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP29.bin $OPTENC > ${ENCDIR}/0893_QP29.log
    echo "[INFO] 0893_QP29 encoded"
    rm -f ${DECDIR}/0893_QP29.log; # force decode
 else
    echo "[CACHED] 0893_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP29.log ]; then
    if [ -f ${ENCDIR}/0893_QP29.bin -a -f ${ENCDIR}/0893_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP29.log; then
        $DEC -b ${ENCDIR}/0893_QP29.bin --DumpBasename=${DUMPDIR}/0893_QP29 $OPTDEC  > ${DECDIR}/0893_QP29.log
        echo "[INFO] 0893_QP29 decoded"
      else
        echo "[INFO] 0893_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP29 already decoded";
 fi
fi

if (( $1 == 925 )); then
 if [ ! -f ${ENCDIR}/0893_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP32.bin $OPTENC > ${ENCDIR}/0893_QP32.log
    echo "[INFO] 0893_QP32 encoded"
    rm -f ${DECDIR}/0893_QP32.log; # force decode
 else
    echo "[CACHED] 0893_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP32.log ]; then
    if [ -f ${ENCDIR}/0893_QP32.bin -a -f ${ENCDIR}/0893_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP32.log; then
        $DEC -b ${ENCDIR}/0893_QP32.bin --DumpBasename=${DUMPDIR}/0893_QP32 $OPTDEC  > ${DECDIR}/0893_QP32.log
        echo "[INFO] 0893_QP32 decoded"
      else
        echo "[INFO] 0893_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP32 already decoded";
 fi
fi

if (( $1 == 926 )); then
 if [ ! -f ${ENCDIR}/0893_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP34.bin $OPTENC > ${ENCDIR}/0893_QP34.log
    echo "[INFO] 0893_QP34 encoded"
    rm -f ${DECDIR}/0893_QP34.log; # force decode
 else
    echo "[CACHED] 0893_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP34.log ]; then
    if [ -f ${ENCDIR}/0893_QP34.bin -a -f ${ENCDIR}/0893_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP34.log; then
        $DEC -b ${ENCDIR}/0893_QP34.bin --DumpBasename=${DUMPDIR}/0893_QP34 $OPTDEC  > ${DECDIR}/0893_QP34.log
        echo "[INFO] 0893_QP34 decoded"
      else
        echo "[INFO] 0893_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP34 already decoded";
 fi
fi

if (( $1 == 927 )); then
 if [ ! -f ${ENCDIR}/0893_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP37.bin $OPTENC > ${ENCDIR}/0893_QP37.log
    echo "[INFO] 0893_QP37 encoded"
    rm -f ${DECDIR}/0893_QP37.log; # force decode
 else
    echo "[CACHED] 0893_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP37.log ]; then
    if [ -f ${ENCDIR}/0893_QP37.bin -a -f ${ENCDIR}/0893_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP37.log; then
        $DEC -b ${ENCDIR}/0893_QP37.bin --DumpBasename=${DUMPDIR}/0893_QP37 $OPTDEC  > ${DECDIR}/0893_QP37.log
        echo "[INFO] 0893_QP37 decoded"
      else
        echo "[INFO] 0893_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP37 already decoded";
 fi
fi

if (( $1 == 928 )); then
 if [ ! -f ${ENCDIR}/0893_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP39.bin $OPTENC > ${ENCDIR}/0893_QP39.log
    echo "[INFO] 0893_QP39 encoded"
    rm -f ${DECDIR}/0893_QP39.log; # force decode
 else
    echo "[CACHED] 0893_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP39.log ]; then
    if [ -f ${ENCDIR}/0893_QP39.bin -a -f ${ENCDIR}/0893_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP39.log; then
        $DEC -b ${ENCDIR}/0893_QP39.bin --DumpBasename=${DUMPDIR}/0893_QP39 $OPTDEC  > ${DECDIR}/0893_QP39.log
        echo "[INFO] 0893_QP39 decoded"
      else
        echo "[INFO] 0893_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP39 already decoded";
 fi
fi

if (( $1 == 929 )); then
 if [ ! -f ${ENCDIR}/0893_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0893.cfg -i ${YUVDIR}/0893.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0893_QP42.bin $OPTENC > ${ENCDIR}/0893_QP42.log
    echo "[INFO] 0893_QP42 encoded"
    rm -f ${DECDIR}/0893_QP42.log; # force decode
 else
    echo "[CACHED] 0893_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0893_QP42.log ]; then
    if [ -f ${ENCDIR}/0893_QP42.bin -a -f ${ENCDIR}/0893_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0893_QP42.log; then
        $DEC -b ${ENCDIR}/0893_QP42.bin --DumpBasename=${DUMPDIR}/0893_QP42 $OPTDEC  > ${DECDIR}/0893_QP42.log
        echo "[INFO] 0893_QP42 decoded"
      else
        echo "[INFO] 0893_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0893_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0893_QP42 already decoded";
 fi
fi

if (( $1 == 930 )); then
 if [ ! -f ${ENCDIR}/0894_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP19.bin $OPTENC > ${ENCDIR}/0894_QP19.log
    echo "[INFO] 0894_QP19 encoded"
    rm -f ${DECDIR}/0894_QP19.log; # force decode
 else
    echo "[CACHED] 0894_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP19.log ]; then
    if [ -f ${ENCDIR}/0894_QP19.bin -a -f ${ENCDIR}/0894_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP19.log; then
        $DEC -b ${ENCDIR}/0894_QP19.bin --DumpBasename=${DUMPDIR}/0894_QP19 $OPTDEC  > ${DECDIR}/0894_QP19.log
        echo "[INFO] 0894_QP19 decoded"
      else
        echo "[INFO] 0894_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP19 already decoded";
 fi
fi

if (( $1 == 931 )); then
 if [ ! -f ${ENCDIR}/0894_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP22.bin $OPTENC > ${ENCDIR}/0894_QP22.log
    echo "[INFO] 0894_QP22 encoded"
    rm -f ${DECDIR}/0894_QP22.log; # force decode
 else
    echo "[CACHED] 0894_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP22.log ]; then
    if [ -f ${ENCDIR}/0894_QP22.bin -a -f ${ENCDIR}/0894_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP22.log; then
        $DEC -b ${ENCDIR}/0894_QP22.bin --DumpBasename=${DUMPDIR}/0894_QP22 $OPTDEC  > ${DECDIR}/0894_QP22.log
        echo "[INFO] 0894_QP22 decoded"
      else
        echo "[INFO] 0894_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP22 already decoded";
 fi
fi

if (( $1 == 932 )); then
 if [ ! -f ${ENCDIR}/0894_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP24.bin $OPTENC > ${ENCDIR}/0894_QP24.log
    echo "[INFO] 0894_QP24 encoded"
    rm -f ${DECDIR}/0894_QP24.log; # force decode
 else
    echo "[CACHED] 0894_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP24.log ]; then
    if [ -f ${ENCDIR}/0894_QP24.bin -a -f ${ENCDIR}/0894_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP24.log; then
        $DEC -b ${ENCDIR}/0894_QP24.bin --DumpBasename=${DUMPDIR}/0894_QP24 $OPTDEC  > ${DECDIR}/0894_QP24.log
        echo "[INFO] 0894_QP24 decoded"
      else
        echo "[INFO] 0894_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP24 already decoded";
 fi
fi

if (( $1 == 933 )); then
 if [ ! -f ${ENCDIR}/0894_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP27.bin $OPTENC > ${ENCDIR}/0894_QP27.log
    echo "[INFO] 0894_QP27 encoded"
    rm -f ${DECDIR}/0894_QP27.log; # force decode
 else
    echo "[CACHED] 0894_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP27.log ]; then
    if [ -f ${ENCDIR}/0894_QP27.bin -a -f ${ENCDIR}/0894_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP27.log; then
        $DEC -b ${ENCDIR}/0894_QP27.bin --DumpBasename=${DUMPDIR}/0894_QP27 $OPTDEC  > ${DECDIR}/0894_QP27.log
        echo "[INFO] 0894_QP27 decoded"
      else
        echo "[INFO] 0894_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP27 already decoded";
 fi
fi

if (( $1 == 934 )); then
 if [ ! -f ${ENCDIR}/0894_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP29.bin $OPTENC > ${ENCDIR}/0894_QP29.log
    echo "[INFO] 0894_QP29 encoded"
    rm -f ${DECDIR}/0894_QP29.log; # force decode
 else
    echo "[CACHED] 0894_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP29.log ]; then
    if [ -f ${ENCDIR}/0894_QP29.bin -a -f ${ENCDIR}/0894_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP29.log; then
        $DEC -b ${ENCDIR}/0894_QP29.bin --DumpBasename=${DUMPDIR}/0894_QP29 $OPTDEC  > ${DECDIR}/0894_QP29.log
        echo "[INFO] 0894_QP29 decoded"
      else
        echo "[INFO] 0894_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP29 already decoded";
 fi
fi

if (( $1 == 935 )); then
 if [ ! -f ${ENCDIR}/0894_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP32.bin $OPTENC > ${ENCDIR}/0894_QP32.log
    echo "[INFO] 0894_QP32 encoded"
    rm -f ${DECDIR}/0894_QP32.log; # force decode
 else
    echo "[CACHED] 0894_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP32.log ]; then
    if [ -f ${ENCDIR}/0894_QP32.bin -a -f ${ENCDIR}/0894_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP32.log; then
        $DEC -b ${ENCDIR}/0894_QP32.bin --DumpBasename=${DUMPDIR}/0894_QP32 $OPTDEC  > ${DECDIR}/0894_QP32.log
        echo "[INFO] 0894_QP32 decoded"
      else
        echo "[INFO] 0894_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP32 already decoded";
 fi
fi

if (( $1 == 936 )); then
 if [ ! -f ${ENCDIR}/0894_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP34.bin $OPTENC > ${ENCDIR}/0894_QP34.log
    echo "[INFO] 0894_QP34 encoded"
    rm -f ${DECDIR}/0894_QP34.log; # force decode
 else
    echo "[CACHED] 0894_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP34.log ]; then
    if [ -f ${ENCDIR}/0894_QP34.bin -a -f ${ENCDIR}/0894_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP34.log; then
        $DEC -b ${ENCDIR}/0894_QP34.bin --DumpBasename=${DUMPDIR}/0894_QP34 $OPTDEC  > ${DECDIR}/0894_QP34.log
        echo "[INFO] 0894_QP34 decoded"
      else
        echo "[INFO] 0894_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP34 already decoded";
 fi
fi

if (( $1 == 937 )); then
 if [ ! -f ${ENCDIR}/0894_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP37.bin $OPTENC > ${ENCDIR}/0894_QP37.log
    echo "[INFO] 0894_QP37 encoded"
    rm -f ${DECDIR}/0894_QP37.log; # force decode
 else
    echo "[CACHED] 0894_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP37.log ]; then
    if [ -f ${ENCDIR}/0894_QP37.bin -a -f ${ENCDIR}/0894_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP37.log; then
        $DEC -b ${ENCDIR}/0894_QP37.bin --DumpBasename=${DUMPDIR}/0894_QP37 $OPTDEC  > ${DECDIR}/0894_QP37.log
        echo "[INFO] 0894_QP37 decoded"
      else
        echo "[INFO] 0894_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP37 already decoded";
 fi
fi

if (( $1 == 938 )); then
 if [ ! -f ${ENCDIR}/0894_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP39.bin $OPTENC > ${ENCDIR}/0894_QP39.log
    echo "[INFO] 0894_QP39 encoded"
    rm -f ${DECDIR}/0894_QP39.log; # force decode
 else
    echo "[CACHED] 0894_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP39.log ]; then
    if [ -f ${ENCDIR}/0894_QP39.bin -a -f ${ENCDIR}/0894_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP39.log; then
        $DEC -b ${ENCDIR}/0894_QP39.bin --DumpBasename=${DUMPDIR}/0894_QP39 $OPTDEC  > ${DECDIR}/0894_QP39.log
        echo "[INFO] 0894_QP39 decoded"
      else
        echo "[INFO] 0894_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP39 already decoded";
 fi
fi

if (( $1 == 939 )); then
 if [ ! -f ${ENCDIR}/0894_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0894.cfg -i ${YUVDIR}/0894.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0894_QP42.bin $OPTENC > ${ENCDIR}/0894_QP42.log
    echo "[INFO] 0894_QP42 encoded"
    rm -f ${DECDIR}/0894_QP42.log; # force decode
 else
    echo "[CACHED] 0894_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0894_QP42.log ]; then
    if [ -f ${ENCDIR}/0894_QP42.bin -a -f ${ENCDIR}/0894_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0894_QP42.log; then
        $DEC -b ${ENCDIR}/0894_QP42.bin --DumpBasename=${DUMPDIR}/0894_QP42 $OPTDEC  > ${DECDIR}/0894_QP42.log
        echo "[INFO] 0894_QP42 decoded"
      else
        echo "[INFO] 0894_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0894_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0894_QP42 already decoded";
 fi
fi

if (( $1 == 940 )); then
 if [ ! -f ${ENCDIR}/0895_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP19.bin $OPTENC > ${ENCDIR}/0895_QP19.log
    echo "[INFO] 0895_QP19 encoded"
    rm -f ${DECDIR}/0895_QP19.log; # force decode
 else
    echo "[CACHED] 0895_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP19.log ]; then
    if [ -f ${ENCDIR}/0895_QP19.bin -a -f ${ENCDIR}/0895_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP19.log; then
        $DEC -b ${ENCDIR}/0895_QP19.bin --DumpBasename=${DUMPDIR}/0895_QP19 $OPTDEC  > ${DECDIR}/0895_QP19.log
        echo "[INFO] 0895_QP19 decoded"
      else
        echo "[INFO] 0895_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP19 already decoded";
 fi
fi

if (( $1 == 941 )); then
 if [ ! -f ${ENCDIR}/0895_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP22.bin $OPTENC > ${ENCDIR}/0895_QP22.log
    echo "[INFO] 0895_QP22 encoded"
    rm -f ${DECDIR}/0895_QP22.log; # force decode
 else
    echo "[CACHED] 0895_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP22.log ]; then
    if [ -f ${ENCDIR}/0895_QP22.bin -a -f ${ENCDIR}/0895_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP22.log; then
        $DEC -b ${ENCDIR}/0895_QP22.bin --DumpBasename=${DUMPDIR}/0895_QP22 $OPTDEC  > ${DECDIR}/0895_QP22.log
        echo "[INFO] 0895_QP22 decoded"
      else
        echo "[INFO] 0895_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP22 already decoded";
 fi
fi

if (( $1 == 942 )); then
 if [ ! -f ${ENCDIR}/0895_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP24.bin $OPTENC > ${ENCDIR}/0895_QP24.log
    echo "[INFO] 0895_QP24 encoded"
    rm -f ${DECDIR}/0895_QP24.log; # force decode
 else
    echo "[CACHED] 0895_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP24.log ]; then
    if [ -f ${ENCDIR}/0895_QP24.bin -a -f ${ENCDIR}/0895_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP24.log; then
        $DEC -b ${ENCDIR}/0895_QP24.bin --DumpBasename=${DUMPDIR}/0895_QP24 $OPTDEC  > ${DECDIR}/0895_QP24.log
        echo "[INFO] 0895_QP24 decoded"
      else
        echo "[INFO] 0895_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP24 already decoded";
 fi
fi

if (( $1 == 943 )); then
 if [ ! -f ${ENCDIR}/0895_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP27.bin $OPTENC > ${ENCDIR}/0895_QP27.log
    echo "[INFO] 0895_QP27 encoded"
    rm -f ${DECDIR}/0895_QP27.log; # force decode
 else
    echo "[CACHED] 0895_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP27.log ]; then
    if [ -f ${ENCDIR}/0895_QP27.bin -a -f ${ENCDIR}/0895_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP27.log; then
        $DEC -b ${ENCDIR}/0895_QP27.bin --DumpBasename=${DUMPDIR}/0895_QP27 $OPTDEC  > ${DECDIR}/0895_QP27.log
        echo "[INFO] 0895_QP27 decoded"
      else
        echo "[INFO] 0895_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP27 already decoded";
 fi
fi

if (( $1 == 944 )); then
 if [ ! -f ${ENCDIR}/0895_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP29.bin $OPTENC > ${ENCDIR}/0895_QP29.log
    echo "[INFO] 0895_QP29 encoded"
    rm -f ${DECDIR}/0895_QP29.log; # force decode
 else
    echo "[CACHED] 0895_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP29.log ]; then
    if [ -f ${ENCDIR}/0895_QP29.bin -a -f ${ENCDIR}/0895_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP29.log; then
        $DEC -b ${ENCDIR}/0895_QP29.bin --DumpBasename=${DUMPDIR}/0895_QP29 $OPTDEC  > ${DECDIR}/0895_QP29.log
        echo "[INFO] 0895_QP29 decoded"
      else
        echo "[INFO] 0895_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP29 already decoded";
 fi
fi

if (( $1 == 945 )); then
 if [ ! -f ${ENCDIR}/0895_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP32.bin $OPTENC > ${ENCDIR}/0895_QP32.log
    echo "[INFO] 0895_QP32 encoded"
    rm -f ${DECDIR}/0895_QP32.log; # force decode
 else
    echo "[CACHED] 0895_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP32.log ]; then
    if [ -f ${ENCDIR}/0895_QP32.bin -a -f ${ENCDIR}/0895_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP32.log; then
        $DEC -b ${ENCDIR}/0895_QP32.bin --DumpBasename=${DUMPDIR}/0895_QP32 $OPTDEC  > ${DECDIR}/0895_QP32.log
        echo "[INFO] 0895_QP32 decoded"
      else
        echo "[INFO] 0895_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP32 already decoded";
 fi
fi

if (( $1 == 946 )); then
 if [ ! -f ${ENCDIR}/0895_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP34.bin $OPTENC > ${ENCDIR}/0895_QP34.log
    echo "[INFO] 0895_QP34 encoded"
    rm -f ${DECDIR}/0895_QP34.log; # force decode
 else
    echo "[CACHED] 0895_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP34.log ]; then
    if [ -f ${ENCDIR}/0895_QP34.bin -a -f ${ENCDIR}/0895_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP34.log; then
        $DEC -b ${ENCDIR}/0895_QP34.bin --DumpBasename=${DUMPDIR}/0895_QP34 $OPTDEC  > ${DECDIR}/0895_QP34.log
        echo "[INFO] 0895_QP34 decoded"
      else
        echo "[INFO] 0895_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP34 already decoded";
 fi
fi

if (( $1 == 947 )); then
 if [ ! -f ${ENCDIR}/0895_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP37.bin $OPTENC > ${ENCDIR}/0895_QP37.log
    echo "[INFO] 0895_QP37 encoded"
    rm -f ${DECDIR}/0895_QP37.log; # force decode
 else
    echo "[CACHED] 0895_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP37.log ]; then
    if [ -f ${ENCDIR}/0895_QP37.bin -a -f ${ENCDIR}/0895_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP37.log; then
        $DEC -b ${ENCDIR}/0895_QP37.bin --DumpBasename=${DUMPDIR}/0895_QP37 $OPTDEC  > ${DECDIR}/0895_QP37.log
        echo "[INFO] 0895_QP37 decoded"
      else
        echo "[INFO] 0895_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP37 already decoded";
 fi
fi

if (( $1 == 948 )); then
 if [ ! -f ${ENCDIR}/0895_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP39.bin $OPTENC > ${ENCDIR}/0895_QP39.log
    echo "[INFO] 0895_QP39 encoded"
    rm -f ${DECDIR}/0895_QP39.log; # force decode
 else
    echo "[CACHED] 0895_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP39.log ]; then
    if [ -f ${ENCDIR}/0895_QP39.bin -a -f ${ENCDIR}/0895_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP39.log; then
        $DEC -b ${ENCDIR}/0895_QP39.bin --DumpBasename=${DUMPDIR}/0895_QP39 $OPTDEC  > ${DECDIR}/0895_QP39.log
        echo "[INFO] 0895_QP39 decoded"
      else
        echo "[INFO] 0895_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP39 already decoded";
 fi
fi

if (( $1 == 949 )); then
 if [ ! -f ${ENCDIR}/0895_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0895.cfg -i ${YUVDIR}/0895.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0895_QP42.bin $OPTENC > ${ENCDIR}/0895_QP42.log
    echo "[INFO] 0895_QP42 encoded"
    rm -f ${DECDIR}/0895_QP42.log; # force decode
 else
    echo "[CACHED] 0895_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0895_QP42.log ]; then
    if [ -f ${ENCDIR}/0895_QP42.bin -a -f ${ENCDIR}/0895_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0895_QP42.log; then
        $DEC -b ${ENCDIR}/0895_QP42.bin --DumpBasename=${DUMPDIR}/0895_QP42 $OPTDEC  > ${DECDIR}/0895_QP42.log
        echo "[INFO] 0895_QP42 decoded"
      else
        echo "[INFO] 0895_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0895_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0895_QP42 already decoded";
 fi
fi

if (( $1 == 950 )); then
 if [ ! -f ${ENCDIR}/0896_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP19.bin $OPTENC > ${ENCDIR}/0896_QP19.log
    echo "[INFO] 0896_QP19 encoded"
    rm -f ${DECDIR}/0896_QP19.log; # force decode
 else
    echo "[CACHED] 0896_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP19.log ]; then
    if [ -f ${ENCDIR}/0896_QP19.bin -a -f ${ENCDIR}/0896_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP19.log; then
        $DEC -b ${ENCDIR}/0896_QP19.bin --DumpBasename=${DUMPDIR}/0896_QP19 $OPTDEC  > ${DECDIR}/0896_QP19.log
        echo "[INFO] 0896_QP19 decoded"
      else
        echo "[INFO] 0896_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP19 already decoded";
 fi
fi

if (( $1 == 951 )); then
 if [ ! -f ${ENCDIR}/0896_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP22.bin $OPTENC > ${ENCDIR}/0896_QP22.log
    echo "[INFO] 0896_QP22 encoded"
    rm -f ${DECDIR}/0896_QP22.log; # force decode
 else
    echo "[CACHED] 0896_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP22.log ]; then
    if [ -f ${ENCDIR}/0896_QP22.bin -a -f ${ENCDIR}/0896_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP22.log; then
        $DEC -b ${ENCDIR}/0896_QP22.bin --DumpBasename=${DUMPDIR}/0896_QP22 $OPTDEC  > ${DECDIR}/0896_QP22.log
        echo "[INFO] 0896_QP22 decoded"
      else
        echo "[INFO] 0896_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP22 already decoded";
 fi
fi

if (( $1 == 952 )); then
 if [ ! -f ${ENCDIR}/0896_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP24.bin $OPTENC > ${ENCDIR}/0896_QP24.log
    echo "[INFO] 0896_QP24 encoded"
    rm -f ${DECDIR}/0896_QP24.log; # force decode
 else
    echo "[CACHED] 0896_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP24.log ]; then
    if [ -f ${ENCDIR}/0896_QP24.bin -a -f ${ENCDIR}/0896_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP24.log; then
        $DEC -b ${ENCDIR}/0896_QP24.bin --DumpBasename=${DUMPDIR}/0896_QP24 $OPTDEC  > ${DECDIR}/0896_QP24.log
        echo "[INFO] 0896_QP24 decoded"
      else
        echo "[INFO] 0896_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP24 already decoded";
 fi
fi

if (( $1 == 953 )); then
 if [ ! -f ${ENCDIR}/0896_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP27.bin $OPTENC > ${ENCDIR}/0896_QP27.log
    echo "[INFO] 0896_QP27 encoded"
    rm -f ${DECDIR}/0896_QP27.log; # force decode
 else
    echo "[CACHED] 0896_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP27.log ]; then
    if [ -f ${ENCDIR}/0896_QP27.bin -a -f ${ENCDIR}/0896_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP27.log; then
        $DEC -b ${ENCDIR}/0896_QP27.bin --DumpBasename=${DUMPDIR}/0896_QP27 $OPTDEC  > ${DECDIR}/0896_QP27.log
        echo "[INFO] 0896_QP27 decoded"
      else
        echo "[INFO] 0896_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP27 already decoded";
 fi
fi

if (( $1 == 954 )); then
 if [ ! -f ${ENCDIR}/0896_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP29.bin $OPTENC > ${ENCDIR}/0896_QP29.log
    echo "[INFO] 0896_QP29 encoded"
    rm -f ${DECDIR}/0896_QP29.log; # force decode
 else
    echo "[CACHED] 0896_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP29.log ]; then
    if [ -f ${ENCDIR}/0896_QP29.bin -a -f ${ENCDIR}/0896_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP29.log; then
        $DEC -b ${ENCDIR}/0896_QP29.bin --DumpBasename=${DUMPDIR}/0896_QP29 $OPTDEC  > ${DECDIR}/0896_QP29.log
        echo "[INFO] 0896_QP29 decoded"
      else
        echo "[INFO] 0896_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP29 already decoded";
 fi
fi

if (( $1 == 955 )); then
 if [ ! -f ${ENCDIR}/0896_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP32.bin $OPTENC > ${ENCDIR}/0896_QP32.log
    echo "[INFO] 0896_QP32 encoded"
    rm -f ${DECDIR}/0896_QP32.log; # force decode
 else
    echo "[CACHED] 0896_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP32.log ]; then
    if [ -f ${ENCDIR}/0896_QP32.bin -a -f ${ENCDIR}/0896_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP32.log; then
        $DEC -b ${ENCDIR}/0896_QP32.bin --DumpBasename=${DUMPDIR}/0896_QP32 $OPTDEC  > ${DECDIR}/0896_QP32.log
        echo "[INFO] 0896_QP32 decoded"
      else
        echo "[INFO] 0896_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP32 already decoded";
 fi
fi

if (( $1 == 956 )); then
 if [ ! -f ${ENCDIR}/0896_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP34.bin $OPTENC > ${ENCDIR}/0896_QP34.log
    echo "[INFO] 0896_QP34 encoded"
    rm -f ${DECDIR}/0896_QP34.log; # force decode
 else
    echo "[CACHED] 0896_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP34.log ]; then
    if [ -f ${ENCDIR}/0896_QP34.bin -a -f ${ENCDIR}/0896_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP34.log; then
        $DEC -b ${ENCDIR}/0896_QP34.bin --DumpBasename=${DUMPDIR}/0896_QP34 $OPTDEC  > ${DECDIR}/0896_QP34.log
        echo "[INFO] 0896_QP34 decoded"
      else
        echo "[INFO] 0896_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP34 already decoded";
 fi
fi

if (( $1 == 957 )); then
 if [ ! -f ${ENCDIR}/0896_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP37.bin $OPTENC > ${ENCDIR}/0896_QP37.log
    echo "[INFO] 0896_QP37 encoded"
    rm -f ${DECDIR}/0896_QP37.log; # force decode
 else
    echo "[CACHED] 0896_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP37.log ]; then
    if [ -f ${ENCDIR}/0896_QP37.bin -a -f ${ENCDIR}/0896_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP37.log; then
        $DEC -b ${ENCDIR}/0896_QP37.bin --DumpBasename=${DUMPDIR}/0896_QP37 $OPTDEC  > ${DECDIR}/0896_QP37.log
        echo "[INFO] 0896_QP37 decoded"
      else
        echo "[INFO] 0896_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP37 already decoded";
 fi
fi

if (( $1 == 958 )); then
 if [ ! -f ${ENCDIR}/0896_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP39.bin $OPTENC > ${ENCDIR}/0896_QP39.log
    echo "[INFO] 0896_QP39 encoded"
    rm -f ${DECDIR}/0896_QP39.log; # force decode
 else
    echo "[CACHED] 0896_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP39.log ]; then
    if [ -f ${ENCDIR}/0896_QP39.bin -a -f ${ENCDIR}/0896_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP39.log; then
        $DEC -b ${ENCDIR}/0896_QP39.bin --DumpBasename=${DUMPDIR}/0896_QP39 $OPTDEC  > ${DECDIR}/0896_QP39.log
        echo "[INFO] 0896_QP39 decoded"
      else
        echo "[INFO] 0896_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP39 already decoded";
 fi
fi

if (( $1 == 959 )); then
 if [ ! -f ${ENCDIR}/0896_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0896.cfg -i ${YUVDIR}/0896.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0896_QP42.bin $OPTENC > ${ENCDIR}/0896_QP42.log
    echo "[INFO] 0896_QP42 encoded"
    rm -f ${DECDIR}/0896_QP42.log; # force decode
 else
    echo "[CACHED] 0896_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0896_QP42.log ]; then
    if [ -f ${ENCDIR}/0896_QP42.bin -a -f ${ENCDIR}/0896_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0896_QP42.log; then
        $DEC -b ${ENCDIR}/0896_QP42.bin --DumpBasename=${DUMPDIR}/0896_QP42 $OPTDEC  > ${DECDIR}/0896_QP42.log
        echo "[INFO] 0896_QP42 decoded"
      else
        echo "[INFO] 0896_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0896_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0896_QP42 already decoded";
 fi
fi

if (( $1 == 960 )); then
 if [ ! -f ${ENCDIR}/0897_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP19.bin $OPTENC > ${ENCDIR}/0897_QP19.log
    echo "[INFO] 0897_QP19 encoded"
    rm -f ${DECDIR}/0897_QP19.log; # force decode
 else
    echo "[CACHED] 0897_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP19.log ]; then
    if [ -f ${ENCDIR}/0897_QP19.bin -a -f ${ENCDIR}/0897_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP19.log; then
        $DEC -b ${ENCDIR}/0897_QP19.bin --DumpBasename=${DUMPDIR}/0897_QP19 $OPTDEC  > ${DECDIR}/0897_QP19.log
        echo "[INFO] 0897_QP19 decoded"
      else
        echo "[INFO] 0897_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP19 already decoded";
 fi
fi

if (( $1 == 961 )); then
 if [ ! -f ${ENCDIR}/0897_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP22.bin $OPTENC > ${ENCDIR}/0897_QP22.log
    echo "[INFO] 0897_QP22 encoded"
    rm -f ${DECDIR}/0897_QP22.log; # force decode
 else
    echo "[CACHED] 0897_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP22.log ]; then
    if [ -f ${ENCDIR}/0897_QP22.bin -a -f ${ENCDIR}/0897_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP22.log; then
        $DEC -b ${ENCDIR}/0897_QP22.bin --DumpBasename=${DUMPDIR}/0897_QP22 $OPTDEC  > ${DECDIR}/0897_QP22.log
        echo "[INFO] 0897_QP22 decoded"
      else
        echo "[INFO] 0897_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP22 already decoded";
 fi
fi

if (( $1 == 962 )); then
 if [ ! -f ${ENCDIR}/0897_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP24.bin $OPTENC > ${ENCDIR}/0897_QP24.log
    echo "[INFO] 0897_QP24 encoded"
    rm -f ${DECDIR}/0897_QP24.log; # force decode
 else
    echo "[CACHED] 0897_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP24.log ]; then
    if [ -f ${ENCDIR}/0897_QP24.bin -a -f ${ENCDIR}/0897_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP24.log; then
        $DEC -b ${ENCDIR}/0897_QP24.bin --DumpBasename=${DUMPDIR}/0897_QP24 $OPTDEC  > ${DECDIR}/0897_QP24.log
        echo "[INFO] 0897_QP24 decoded"
      else
        echo "[INFO] 0897_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP24 already decoded";
 fi
fi

if (( $1 == 963 )); then
 if [ ! -f ${ENCDIR}/0897_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP27.bin $OPTENC > ${ENCDIR}/0897_QP27.log
    echo "[INFO] 0897_QP27 encoded"
    rm -f ${DECDIR}/0897_QP27.log; # force decode
 else
    echo "[CACHED] 0897_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP27.log ]; then
    if [ -f ${ENCDIR}/0897_QP27.bin -a -f ${ENCDIR}/0897_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP27.log; then
        $DEC -b ${ENCDIR}/0897_QP27.bin --DumpBasename=${DUMPDIR}/0897_QP27 $OPTDEC  > ${DECDIR}/0897_QP27.log
        echo "[INFO] 0897_QP27 decoded"
      else
        echo "[INFO] 0897_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP27 already decoded";
 fi
fi

if (( $1 == 964 )); then
 if [ ! -f ${ENCDIR}/0897_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP29.bin $OPTENC > ${ENCDIR}/0897_QP29.log
    echo "[INFO] 0897_QP29 encoded"
    rm -f ${DECDIR}/0897_QP29.log; # force decode
 else
    echo "[CACHED] 0897_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP29.log ]; then
    if [ -f ${ENCDIR}/0897_QP29.bin -a -f ${ENCDIR}/0897_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP29.log; then
        $DEC -b ${ENCDIR}/0897_QP29.bin --DumpBasename=${DUMPDIR}/0897_QP29 $OPTDEC  > ${DECDIR}/0897_QP29.log
        echo "[INFO] 0897_QP29 decoded"
      else
        echo "[INFO] 0897_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP29 already decoded";
 fi
fi

if (( $1 == 965 )); then
 if [ ! -f ${ENCDIR}/0897_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP32.bin $OPTENC > ${ENCDIR}/0897_QP32.log
    echo "[INFO] 0897_QP32 encoded"
    rm -f ${DECDIR}/0897_QP32.log; # force decode
 else
    echo "[CACHED] 0897_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP32.log ]; then
    if [ -f ${ENCDIR}/0897_QP32.bin -a -f ${ENCDIR}/0897_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP32.log; then
        $DEC -b ${ENCDIR}/0897_QP32.bin --DumpBasename=${DUMPDIR}/0897_QP32 $OPTDEC  > ${DECDIR}/0897_QP32.log
        echo "[INFO] 0897_QP32 decoded"
      else
        echo "[INFO] 0897_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP32 already decoded";
 fi
fi

if (( $1 == 966 )); then
 if [ ! -f ${ENCDIR}/0897_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP34.bin $OPTENC > ${ENCDIR}/0897_QP34.log
    echo "[INFO] 0897_QP34 encoded"
    rm -f ${DECDIR}/0897_QP34.log; # force decode
 else
    echo "[CACHED] 0897_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP34.log ]; then
    if [ -f ${ENCDIR}/0897_QP34.bin -a -f ${ENCDIR}/0897_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP34.log; then
        $DEC -b ${ENCDIR}/0897_QP34.bin --DumpBasename=${DUMPDIR}/0897_QP34 $OPTDEC  > ${DECDIR}/0897_QP34.log
        echo "[INFO] 0897_QP34 decoded"
      else
        echo "[INFO] 0897_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP34 already decoded";
 fi
fi

if (( $1 == 967 )); then
 if [ ! -f ${ENCDIR}/0897_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP37.bin $OPTENC > ${ENCDIR}/0897_QP37.log
    echo "[INFO] 0897_QP37 encoded"
    rm -f ${DECDIR}/0897_QP37.log; # force decode
 else
    echo "[CACHED] 0897_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP37.log ]; then
    if [ -f ${ENCDIR}/0897_QP37.bin -a -f ${ENCDIR}/0897_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP37.log; then
        $DEC -b ${ENCDIR}/0897_QP37.bin --DumpBasename=${DUMPDIR}/0897_QP37 $OPTDEC  > ${DECDIR}/0897_QP37.log
        echo "[INFO] 0897_QP37 decoded"
      else
        echo "[INFO] 0897_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP37 already decoded";
 fi
fi

if (( $1 == 968 )); then
 if [ ! -f ${ENCDIR}/0897_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP39.bin $OPTENC > ${ENCDIR}/0897_QP39.log
    echo "[INFO] 0897_QP39 encoded"
    rm -f ${DECDIR}/0897_QP39.log; # force decode
 else
    echo "[CACHED] 0897_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP39.log ]; then
    if [ -f ${ENCDIR}/0897_QP39.bin -a -f ${ENCDIR}/0897_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP39.log; then
        $DEC -b ${ENCDIR}/0897_QP39.bin --DumpBasename=${DUMPDIR}/0897_QP39 $OPTDEC  > ${DECDIR}/0897_QP39.log
        echo "[INFO] 0897_QP39 decoded"
      else
        echo "[INFO] 0897_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP39 already decoded";
 fi
fi

if (( $1 == 969 )); then
 if [ ! -f ${ENCDIR}/0897_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0897.cfg -i ${YUVDIR}/0897.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0897_QP42.bin $OPTENC > ${ENCDIR}/0897_QP42.log
    echo "[INFO] 0897_QP42 encoded"
    rm -f ${DECDIR}/0897_QP42.log; # force decode
 else
    echo "[CACHED] 0897_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0897_QP42.log ]; then
    if [ -f ${ENCDIR}/0897_QP42.bin -a -f ${ENCDIR}/0897_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0897_QP42.log; then
        $DEC -b ${ENCDIR}/0897_QP42.bin --DumpBasename=${DUMPDIR}/0897_QP42 $OPTDEC  > ${DECDIR}/0897_QP42.log
        echo "[INFO] 0897_QP42 decoded"
      else
        echo "[INFO] 0897_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0897_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0897_QP42 already decoded";
 fi
fi

if (( $1 == 970 )); then
 if [ ! -f ${ENCDIR}/0898_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP19.bin $OPTENC > ${ENCDIR}/0898_QP19.log
    echo "[INFO] 0898_QP19 encoded"
    rm -f ${DECDIR}/0898_QP19.log; # force decode
 else
    echo "[CACHED] 0898_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP19.log ]; then
    if [ -f ${ENCDIR}/0898_QP19.bin -a -f ${ENCDIR}/0898_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP19.log; then
        $DEC -b ${ENCDIR}/0898_QP19.bin --DumpBasename=${DUMPDIR}/0898_QP19 $OPTDEC  > ${DECDIR}/0898_QP19.log
        echo "[INFO] 0898_QP19 decoded"
      else
        echo "[INFO] 0898_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP19 already decoded";
 fi
fi

if (( $1 == 971 )); then
 if [ ! -f ${ENCDIR}/0898_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP22.bin $OPTENC > ${ENCDIR}/0898_QP22.log
    echo "[INFO] 0898_QP22 encoded"
    rm -f ${DECDIR}/0898_QP22.log; # force decode
 else
    echo "[CACHED] 0898_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP22.log ]; then
    if [ -f ${ENCDIR}/0898_QP22.bin -a -f ${ENCDIR}/0898_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP22.log; then
        $DEC -b ${ENCDIR}/0898_QP22.bin --DumpBasename=${DUMPDIR}/0898_QP22 $OPTDEC  > ${DECDIR}/0898_QP22.log
        echo "[INFO] 0898_QP22 decoded"
      else
        echo "[INFO] 0898_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP22 already decoded";
 fi
fi

if (( $1 == 972 )); then
 if [ ! -f ${ENCDIR}/0898_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP24.bin $OPTENC > ${ENCDIR}/0898_QP24.log
    echo "[INFO] 0898_QP24 encoded"
    rm -f ${DECDIR}/0898_QP24.log; # force decode
 else
    echo "[CACHED] 0898_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP24.log ]; then
    if [ -f ${ENCDIR}/0898_QP24.bin -a -f ${ENCDIR}/0898_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP24.log; then
        $DEC -b ${ENCDIR}/0898_QP24.bin --DumpBasename=${DUMPDIR}/0898_QP24 $OPTDEC  > ${DECDIR}/0898_QP24.log
        echo "[INFO] 0898_QP24 decoded"
      else
        echo "[INFO] 0898_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP24 already decoded";
 fi
fi

if (( $1 == 973 )); then
 if [ ! -f ${ENCDIR}/0898_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP27.bin $OPTENC > ${ENCDIR}/0898_QP27.log
    echo "[INFO] 0898_QP27 encoded"
    rm -f ${DECDIR}/0898_QP27.log; # force decode
 else
    echo "[CACHED] 0898_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP27.log ]; then
    if [ -f ${ENCDIR}/0898_QP27.bin -a -f ${ENCDIR}/0898_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP27.log; then
        $DEC -b ${ENCDIR}/0898_QP27.bin --DumpBasename=${DUMPDIR}/0898_QP27 $OPTDEC  > ${DECDIR}/0898_QP27.log
        echo "[INFO] 0898_QP27 decoded"
      else
        echo "[INFO] 0898_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP27 already decoded";
 fi
fi

if (( $1 == 974 )); then
 if [ ! -f ${ENCDIR}/0898_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP29.bin $OPTENC > ${ENCDIR}/0898_QP29.log
    echo "[INFO] 0898_QP29 encoded"
    rm -f ${DECDIR}/0898_QP29.log; # force decode
 else
    echo "[CACHED] 0898_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP29.log ]; then
    if [ -f ${ENCDIR}/0898_QP29.bin -a -f ${ENCDIR}/0898_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP29.log; then
        $DEC -b ${ENCDIR}/0898_QP29.bin --DumpBasename=${DUMPDIR}/0898_QP29 $OPTDEC  > ${DECDIR}/0898_QP29.log
        echo "[INFO] 0898_QP29 decoded"
      else
        echo "[INFO] 0898_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP29 already decoded";
 fi
fi

if (( $1 == 975 )); then
 if [ ! -f ${ENCDIR}/0898_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP32.bin $OPTENC > ${ENCDIR}/0898_QP32.log
    echo "[INFO] 0898_QP32 encoded"
    rm -f ${DECDIR}/0898_QP32.log; # force decode
 else
    echo "[CACHED] 0898_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP32.log ]; then
    if [ -f ${ENCDIR}/0898_QP32.bin -a -f ${ENCDIR}/0898_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP32.log; then
        $DEC -b ${ENCDIR}/0898_QP32.bin --DumpBasename=${DUMPDIR}/0898_QP32 $OPTDEC  > ${DECDIR}/0898_QP32.log
        echo "[INFO] 0898_QP32 decoded"
      else
        echo "[INFO] 0898_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP32 already decoded";
 fi
fi

if (( $1 == 976 )); then
 if [ ! -f ${ENCDIR}/0898_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP34.bin $OPTENC > ${ENCDIR}/0898_QP34.log
    echo "[INFO] 0898_QP34 encoded"
    rm -f ${DECDIR}/0898_QP34.log; # force decode
 else
    echo "[CACHED] 0898_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP34.log ]; then
    if [ -f ${ENCDIR}/0898_QP34.bin -a -f ${ENCDIR}/0898_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP34.log; then
        $DEC -b ${ENCDIR}/0898_QP34.bin --DumpBasename=${DUMPDIR}/0898_QP34 $OPTDEC  > ${DECDIR}/0898_QP34.log
        echo "[INFO] 0898_QP34 decoded"
      else
        echo "[INFO] 0898_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP34 already decoded";
 fi
fi

if (( $1 == 977 )); then
 if [ ! -f ${ENCDIR}/0898_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP37.bin $OPTENC > ${ENCDIR}/0898_QP37.log
    echo "[INFO] 0898_QP37 encoded"
    rm -f ${DECDIR}/0898_QP37.log; # force decode
 else
    echo "[CACHED] 0898_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP37.log ]; then
    if [ -f ${ENCDIR}/0898_QP37.bin -a -f ${ENCDIR}/0898_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP37.log; then
        $DEC -b ${ENCDIR}/0898_QP37.bin --DumpBasename=${DUMPDIR}/0898_QP37 $OPTDEC  > ${DECDIR}/0898_QP37.log
        echo "[INFO] 0898_QP37 decoded"
      else
        echo "[INFO] 0898_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP37 already decoded";
 fi
fi

if (( $1 == 978 )); then
 if [ ! -f ${ENCDIR}/0898_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP39.bin $OPTENC > ${ENCDIR}/0898_QP39.log
    echo "[INFO] 0898_QP39 encoded"
    rm -f ${DECDIR}/0898_QP39.log; # force decode
 else
    echo "[CACHED] 0898_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP39.log ]; then
    if [ -f ${ENCDIR}/0898_QP39.bin -a -f ${ENCDIR}/0898_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP39.log; then
        $DEC -b ${ENCDIR}/0898_QP39.bin --DumpBasename=${DUMPDIR}/0898_QP39 $OPTDEC  > ${DECDIR}/0898_QP39.log
        echo "[INFO] 0898_QP39 decoded"
      else
        echo "[INFO] 0898_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP39 already decoded";
 fi
fi

if (( $1 == 979 )); then
 if [ ! -f ${ENCDIR}/0898_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0898.cfg -i ${YUVDIR}/0898.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0898_QP42.bin $OPTENC > ${ENCDIR}/0898_QP42.log
    echo "[INFO] 0898_QP42 encoded"
    rm -f ${DECDIR}/0898_QP42.log; # force decode
 else
    echo "[CACHED] 0898_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0898_QP42.log ]; then
    if [ -f ${ENCDIR}/0898_QP42.bin -a -f ${ENCDIR}/0898_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0898_QP42.log; then
        $DEC -b ${ENCDIR}/0898_QP42.bin --DumpBasename=${DUMPDIR}/0898_QP42 $OPTDEC  > ${DECDIR}/0898_QP42.log
        echo "[INFO] 0898_QP42 decoded"
      else
        echo "[INFO] 0898_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0898_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0898_QP42 already decoded";
 fi
fi

if (( $1 == 980 )); then
 if [ ! -f ${ENCDIR}/0899_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP19.bin $OPTENC > ${ENCDIR}/0899_QP19.log
    echo "[INFO] 0899_QP19 encoded"
    rm -f ${DECDIR}/0899_QP19.log; # force decode
 else
    echo "[CACHED] 0899_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP19.log ]; then
    if [ -f ${ENCDIR}/0899_QP19.bin -a -f ${ENCDIR}/0899_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP19.log; then
        $DEC -b ${ENCDIR}/0899_QP19.bin --DumpBasename=${DUMPDIR}/0899_QP19 $OPTDEC  > ${DECDIR}/0899_QP19.log
        echo "[INFO] 0899_QP19 decoded"
      else
        echo "[INFO] 0899_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP19 already decoded";
 fi
fi

if (( $1 == 981 )); then
 if [ ! -f ${ENCDIR}/0899_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP22.bin $OPTENC > ${ENCDIR}/0899_QP22.log
    echo "[INFO] 0899_QP22 encoded"
    rm -f ${DECDIR}/0899_QP22.log; # force decode
 else
    echo "[CACHED] 0899_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP22.log ]; then
    if [ -f ${ENCDIR}/0899_QP22.bin -a -f ${ENCDIR}/0899_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP22.log; then
        $DEC -b ${ENCDIR}/0899_QP22.bin --DumpBasename=${DUMPDIR}/0899_QP22 $OPTDEC  > ${DECDIR}/0899_QP22.log
        echo "[INFO] 0899_QP22 decoded"
      else
        echo "[INFO] 0899_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP22 already decoded";
 fi
fi

if (( $1 == 982 )); then
 if [ ! -f ${ENCDIR}/0899_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP24.bin $OPTENC > ${ENCDIR}/0899_QP24.log
    echo "[INFO] 0899_QP24 encoded"
    rm -f ${DECDIR}/0899_QP24.log; # force decode
 else
    echo "[CACHED] 0899_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP24.log ]; then
    if [ -f ${ENCDIR}/0899_QP24.bin -a -f ${ENCDIR}/0899_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP24.log; then
        $DEC -b ${ENCDIR}/0899_QP24.bin --DumpBasename=${DUMPDIR}/0899_QP24 $OPTDEC  > ${DECDIR}/0899_QP24.log
        echo "[INFO] 0899_QP24 decoded"
      else
        echo "[INFO] 0899_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP24 already decoded";
 fi
fi

if (( $1 == 983 )); then
 if [ ! -f ${ENCDIR}/0899_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP27.bin $OPTENC > ${ENCDIR}/0899_QP27.log
    echo "[INFO] 0899_QP27 encoded"
    rm -f ${DECDIR}/0899_QP27.log; # force decode
 else
    echo "[CACHED] 0899_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP27.log ]; then
    if [ -f ${ENCDIR}/0899_QP27.bin -a -f ${ENCDIR}/0899_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP27.log; then
        $DEC -b ${ENCDIR}/0899_QP27.bin --DumpBasename=${DUMPDIR}/0899_QP27 $OPTDEC  > ${DECDIR}/0899_QP27.log
        echo "[INFO] 0899_QP27 decoded"
      else
        echo "[INFO] 0899_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP27 already decoded";
 fi
fi

if (( $1 == 984 )); then
 if [ ! -f ${ENCDIR}/0899_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP29.bin $OPTENC > ${ENCDIR}/0899_QP29.log
    echo "[INFO] 0899_QP29 encoded"
    rm -f ${DECDIR}/0899_QP29.log; # force decode
 else
    echo "[CACHED] 0899_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP29.log ]; then
    if [ -f ${ENCDIR}/0899_QP29.bin -a -f ${ENCDIR}/0899_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP29.log; then
        $DEC -b ${ENCDIR}/0899_QP29.bin --DumpBasename=${DUMPDIR}/0899_QP29 $OPTDEC  > ${DECDIR}/0899_QP29.log
        echo "[INFO] 0899_QP29 decoded"
      else
        echo "[INFO] 0899_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP29 already decoded";
 fi
fi

if (( $1 == 985 )); then
 if [ ! -f ${ENCDIR}/0899_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP32.bin $OPTENC > ${ENCDIR}/0899_QP32.log
    echo "[INFO] 0899_QP32 encoded"
    rm -f ${DECDIR}/0899_QP32.log; # force decode
 else
    echo "[CACHED] 0899_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP32.log ]; then
    if [ -f ${ENCDIR}/0899_QP32.bin -a -f ${ENCDIR}/0899_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP32.log; then
        $DEC -b ${ENCDIR}/0899_QP32.bin --DumpBasename=${DUMPDIR}/0899_QP32 $OPTDEC  > ${DECDIR}/0899_QP32.log
        echo "[INFO] 0899_QP32 decoded"
      else
        echo "[INFO] 0899_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP32 already decoded";
 fi
fi

if (( $1 == 986 )); then
 if [ ! -f ${ENCDIR}/0899_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP34.bin $OPTENC > ${ENCDIR}/0899_QP34.log
    echo "[INFO] 0899_QP34 encoded"
    rm -f ${DECDIR}/0899_QP34.log; # force decode
 else
    echo "[CACHED] 0899_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP34.log ]; then
    if [ -f ${ENCDIR}/0899_QP34.bin -a -f ${ENCDIR}/0899_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP34.log; then
        $DEC -b ${ENCDIR}/0899_QP34.bin --DumpBasename=${DUMPDIR}/0899_QP34 $OPTDEC  > ${DECDIR}/0899_QP34.log
        echo "[INFO] 0899_QP34 decoded"
      else
        echo "[INFO] 0899_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP34 already decoded";
 fi
fi

if (( $1 == 987 )); then
 if [ ! -f ${ENCDIR}/0899_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP37.bin $OPTENC > ${ENCDIR}/0899_QP37.log
    echo "[INFO] 0899_QP37 encoded"
    rm -f ${DECDIR}/0899_QP37.log; # force decode
 else
    echo "[CACHED] 0899_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP37.log ]; then
    if [ -f ${ENCDIR}/0899_QP37.bin -a -f ${ENCDIR}/0899_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP37.log; then
        $DEC -b ${ENCDIR}/0899_QP37.bin --DumpBasename=${DUMPDIR}/0899_QP37 $OPTDEC  > ${DECDIR}/0899_QP37.log
        echo "[INFO] 0899_QP37 decoded"
      else
        echo "[INFO] 0899_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP37 already decoded";
 fi
fi

if (( $1 == 988 )); then
 if [ ! -f ${ENCDIR}/0899_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP39.bin $OPTENC > ${ENCDIR}/0899_QP39.log
    echo "[INFO] 0899_QP39 encoded"
    rm -f ${DECDIR}/0899_QP39.log; # force decode
 else
    echo "[CACHED] 0899_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP39.log ]; then
    if [ -f ${ENCDIR}/0899_QP39.bin -a -f ${ENCDIR}/0899_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP39.log; then
        $DEC -b ${ENCDIR}/0899_QP39.bin --DumpBasename=${DUMPDIR}/0899_QP39 $OPTDEC  > ${DECDIR}/0899_QP39.log
        echo "[INFO] 0899_QP39 decoded"
      else
        echo "[INFO] 0899_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP39 already decoded";
 fi
fi

if (( $1 == 989 )); then
 if [ ! -f ${ENCDIR}/0899_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0899.cfg -i ${YUVDIR}/0899.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0899_QP42.bin $OPTENC > ${ENCDIR}/0899_QP42.log
    echo "[INFO] 0899_QP42 encoded"
    rm -f ${DECDIR}/0899_QP42.log; # force decode
 else
    echo "[CACHED] 0899_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0899_QP42.log ]; then
    if [ -f ${ENCDIR}/0899_QP42.bin -a -f ${ENCDIR}/0899_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0899_QP42.log; then
        $DEC -b ${ENCDIR}/0899_QP42.bin --DumpBasename=${DUMPDIR}/0899_QP42 $OPTDEC  > ${DECDIR}/0899_QP42.log
        echo "[INFO] 0899_QP42 decoded"
      else
        echo "[INFO] 0899_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0899_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0899_QP42 already decoded";
 fi
fi

if (( $1 == 990 )); then
 if [ ! -f ${ENCDIR}/0900_QP19.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 19 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP19.bin $OPTENC > ${ENCDIR}/0900_QP19.log
    echo "[INFO] 0900_QP19 encoded"
    rm -f ${DECDIR}/0900_QP19.log; # force decode
 else
    echo "[CACHED] 0900_QP19 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP19.log ]; then
    if [ -f ${ENCDIR}/0900_QP19.bin -a -f ${ENCDIR}/0900_QP19.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP19.log; then
        $DEC -b ${ENCDIR}/0900_QP19.bin --DumpBasename=${DUMPDIR}/0900_QP19 $OPTDEC  > ${DECDIR}/0900_QP19.log
        echo "[INFO] 0900_QP19 decoded"
      else
        echo "[INFO] 0900_QP19 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP19 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP19 already decoded";
 fi
fi

if (( $1 == 991 )); then
 if [ ! -f ${ENCDIR}/0900_QP22.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 22 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP22.bin $OPTENC > ${ENCDIR}/0900_QP22.log
    echo "[INFO] 0900_QP22 encoded"
    rm -f ${DECDIR}/0900_QP22.log; # force decode
 else
    echo "[CACHED] 0900_QP22 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP22.log ]; then
    if [ -f ${ENCDIR}/0900_QP22.bin -a -f ${ENCDIR}/0900_QP22.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP22.log; then
        $DEC -b ${ENCDIR}/0900_QP22.bin --DumpBasename=${DUMPDIR}/0900_QP22 $OPTDEC  > ${DECDIR}/0900_QP22.log
        echo "[INFO] 0900_QP22 decoded"
      else
        echo "[INFO] 0900_QP22 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP22 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP22 already decoded";
 fi
fi

if (( $1 == 992 )); then
 if [ ! -f ${ENCDIR}/0900_QP24.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 24 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP24.bin $OPTENC > ${ENCDIR}/0900_QP24.log
    echo "[INFO] 0900_QP24 encoded"
    rm -f ${DECDIR}/0900_QP24.log; # force decode
 else
    echo "[CACHED] 0900_QP24 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP24.log ]; then
    if [ -f ${ENCDIR}/0900_QP24.bin -a -f ${ENCDIR}/0900_QP24.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP24.log; then
        $DEC -b ${ENCDIR}/0900_QP24.bin --DumpBasename=${DUMPDIR}/0900_QP24 $OPTDEC  > ${DECDIR}/0900_QP24.log
        echo "[INFO] 0900_QP24 decoded"
      else
        echo "[INFO] 0900_QP24 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP24 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP24 already decoded";
 fi
fi

if (( $1 == 993 )); then
 if [ ! -f ${ENCDIR}/0900_QP27.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 27 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP27.bin $OPTENC > ${ENCDIR}/0900_QP27.log
    echo "[INFO] 0900_QP27 encoded"
    rm -f ${DECDIR}/0900_QP27.log; # force decode
 else
    echo "[CACHED] 0900_QP27 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP27.log ]; then
    if [ -f ${ENCDIR}/0900_QP27.bin -a -f ${ENCDIR}/0900_QP27.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP27.log; then
        $DEC -b ${ENCDIR}/0900_QP27.bin --DumpBasename=${DUMPDIR}/0900_QP27 $OPTDEC  > ${DECDIR}/0900_QP27.log
        echo "[INFO] 0900_QP27 decoded"
      else
        echo "[INFO] 0900_QP27 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP27 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP27 already decoded";
 fi
fi

if (( $1 == 994 )); then
 if [ ! -f ${ENCDIR}/0900_QP29.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 29 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP29.bin $OPTENC > ${ENCDIR}/0900_QP29.log
    echo "[INFO] 0900_QP29 encoded"
    rm -f ${DECDIR}/0900_QP29.log; # force decode
 else
    echo "[CACHED] 0900_QP29 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP29.log ]; then
    if [ -f ${ENCDIR}/0900_QP29.bin -a -f ${ENCDIR}/0900_QP29.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP29.log; then
        $DEC -b ${ENCDIR}/0900_QP29.bin --DumpBasename=${DUMPDIR}/0900_QP29 $OPTDEC  > ${DECDIR}/0900_QP29.log
        echo "[INFO] 0900_QP29 decoded"
      else
        echo "[INFO] 0900_QP29 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP29 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP29 already decoded";
 fi
fi

if (( $1 == 995 )); then
 if [ ! -f ${ENCDIR}/0900_QP32.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 32 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP32.bin $OPTENC > ${ENCDIR}/0900_QP32.log
    echo "[INFO] 0900_QP32 encoded"
    rm -f ${DECDIR}/0900_QP32.log; # force decode
 else
    echo "[CACHED] 0900_QP32 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP32.log ]; then
    if [ -f ${ENCDIR}/0900_QP32.bin -a -f ${ENCDIR}/0900_QP32.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP32.log; then
        $DEC -b ${ENCDIR}/0900_QP32.bin --DumpBasename=${DUMPDIR}/0900_QP32 $OPTDEC  > ${DECDIR}/0900_QP32.log
        echo "[INFO] 0900_QP32 decoded"
      else
        echo "[INFO] 0900_QP32 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP32 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP32 already decoded";
 fi
fi

if (( $1 == 996 )); then
 if [ ! -f ${ENCDIR}/0900_QP34.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 34 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP34.bin $OPTENC > ${ENCDIR}/0900_QP34.log
    echo "[INFO] 0900_QP34 encoded"
    rm -f ${DECDIR}/0900_QP34.log; # force decode
 else
    echo "[CACHED] 0900_QP34 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP34.log ]; then
    if [ -f ${ENCDIR}/0900_QP34.bin -a -f ${ENCDIR}/0900_QP34.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP34.log; then
        $DEC -b ${ENCDIR}/0900_QP34.bin --DumpBasename=${DUMPDIR}/0900_QP34 $OPTDEC  > ${DECDIR}/0900_QP34.log
        echo "[INFO] 0900_QP34 decoded"
      else
        echo "[INFO] 0900_QP34 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP34 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP34 already decoded";
 fi
fi

if (( $1 == 997 )); then
 if [ ! -f ${ENCDIR}/0900_QP37.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 37 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP37.bin $OPTENC > ${ENCDIR}/0900_QP37.log
    echo "[INFO] 0900_QP37 encoded"
    rm -f ${DECDIR}/0900_QP37.log; # force decode
 else
    echo "[CACHED] 0900_QP37 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP37.log ]; then
    if [ -f ${ENCDIR}/0900_QP37.bin -a -f ${ENCDIR}/0900_QP37.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP37.log; then
        $DEC -b ${ENCDIR}/0900_QP37.bin --DumpBasename=${DUMPDIR}/0900_QP37 $OPTDEC  > ${DECDIR}/0900_QP37.log
        echo "[INFO] 0900_QP37 decoded"
      else
        echo "[INFO] 0900_QP37 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP37 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP37 already decoded";
 fi
fi

if (( $1 == 998 )); then
 if [ ! -f ${ENCDIR}/0900_QP39.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 39 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP39.bin $OPTENC > ${ENCDIR}/0900_QP39.log
    echo "[INFO] 0900_QP39 encoded"
    rm -f ${DECDIR}/0900_QP39.log; # force decode
 else
    echo "[CACHED] 0900_QP39 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP39.log ]; then
    if [ -f ${ENCDIR}/0900_QP39.bin -a -f ${ENCDIR}/0900_QP39.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP39.log; then
        $DEC -b ${ENCDIR}/0900_QP39.bin --DumpBasename=${DUMPDIR}/0900_QP39 $OPTDEC  > ${DECDIR}/0900_QP39.log
        echo "[INFO] 0900_QP39 decoded"
      else
        echo "[INFO] 0900_QP39 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP39 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP39 already decoded";
 fi
fi

if (( $1 == 999 )); then
 if [ ! -f ${ENCDIR}/0900_QP42.log ]; then
    $ENC -c $CFG -c ${CFGDIR}/0900.cfg -i ${YUVDIR}/0900.yuv -ip 1 -fs 0 -f 1 -q 42 --Verbosity=6 --SEIDecodedPictureHash=1  -o /dev/null -b ${ENCDIR}/0900_QP42.bin $OPTENC > ${ENCDIR}/0900_QP42.log
    echo "[INFO] 0900_QP42 encoded"
    rm -f ${DECDIR}/0900_QP42.log; # force decode
 else
    echo "[CACHED] 0900_QP42 already encoded"
 fi

 if [ ! -f ${DECDIR}/0900_QP42.log ]; then
    if [ -f ${ENCDIR}/0900_QP42.bin -a -f ${ENCDIR}/0900_QP42.log ]; then
      if grep -q "Total Time" ${ENCDIR}/0900_QP42.log; then
        $DEC -b ${ENCDIR}/0900_QP42.bin --DumpBasename=${DUMPDIR}/0900_QP42 $OPTDEC  > ${DECDIR}/0900_QP42.log
        echo "[INFO] 0900_QP42 decoded"
      else
        echo "[INFO] 0900_QP42 encoding not finished";
      fi
    else
      echo "[INFO] 0900_QP42 skipped decoding (no bitstream)";
    fi;
 else
    echo "[CACHED] 0900_QP42 already decoded";
 fi
fi

