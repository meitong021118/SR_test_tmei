#!/bin/bash



# Please, set the three variables below. This is the only thing you must do.
# ------------------------------------------------------------------------

# This is the path to the directory where the downloaded video sequences ".mkv" are stored.
PATH_TO_DIRECTORY_UGC_MKVS="";

# This is the path to the directory where the video sequences ".yuv" will be stored.
PATH_TO_DIRECTORY_UGC_YUVS="";

# This is the path to the executable of FFMPEG.
PATH_TO_EXE_FFMPEG="";

# ------------------------------------------------------------------------



if [ -z "${PATH_TO_DIRECTORY_UGC_MKVS}" ]; then
echo "[ERROR] PATH_TO_DIRECTORY_UGC_MKVS is empty. Please, set it to the path to the directory where the downloaded video sequences ".mkv" are stored";
exit 1;
fi
if [ -z "${PATH_TO_DIRECTORY_UGC_YUVS}" ]; then
echo "[ERROR] PATH_TO_DIRECTORY_UGC_YUVS is empty. Please, set it to the path to the directory where the video sequences ".yuv" will be stored";
exit 1;
fi

if [ -d "${PATH_TO_DIRECTORY_UGC_MKVS}" ]; then
echo "[INFO] The directory at ${PATH_TO_DIRECTORY_UGC_MKVS} exists";
else
echo "[ERROR] The directory at ${PATH_TO_DIRECTORY_UGC_MKVS} does not exist. Please, create this directory manually";
exit 1;
fi
if [ -d "${PATH_TO_DIRECTORY_UGC_YUVS}" ]; then
echo "[INFO] The directory at ${PATH_TO_DIRECTORY_UGC_YUVS} exists";
else
echo "[ERROR] The directory at ${PATH_TO_DIRECTORY_UGC_YUVS} does not exist. Please, create this directory manually";
exit 1;
fi

cd ${PATH_TO_DIRECTORY_UGC_MKVS};

# The file at PATH_TO_LOG keeps the FFMPEG logs.
PATH_TO_LOG="log_ffmpeg.txt";
NB_10_BIT=0;
NB_422=0;
NB_8_BIT=0;
for PATH_WITH_EXTENSION in $(find . -type f -name "*.mkv"); do
    NAME_WITHOUT_EXTENSION=$(basename -s ".mkv" ${PATH_WITH_EXTENSION});
    PATH_TO_YUV="${PATH_TO_DIRECTORY_UGC_YUVS}/${NAME_WITHOUT_EXTENSION}.yuv";
    if [ -f ${PATH_TO_YUV} ]; then
        echo "[ERROR] The file at ${PATH_TO_YUV} already exists. Please, remove it manually";
        exit 1;
    fi
    
    # It is known that 8 files ".mkv" contain 10-bit video sequences.
    if [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-33e3" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-2d32" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-0d31" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-49d6" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_2160P-5926" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-601b" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-7825" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_2160P-06ae" ]; then
        echo "[INFO] For the video sequence at ${PATH_WITH_EXTENSION}, 10-bit conversion is run";
        
        # This is the FFMPEG conversion to 10-bit.
        ${PATH_TO_EXE_FFMPEG} -i "${PATH_WITH_EXTENSION}" -pix_fmt yuv420p10le "${PATH_TO_YUV}" 2>> ${PATH_TO_LOG};
        ((NB_10_BIT++));
    
    # It is known that 3 files ".mkv" contains video sequences in 4:2:2.
    elif [ "${NAME_WITHOUT_EXTENSION}" == "HDR_2160P-6eeb" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_1080P-548b" ] || [ "${NAME_WITHOUT_EXTENSION}" == "HDR_2160P-3663" ]; then
        ((NB_422++));
        echo "[INFO] For the video sequence at ${PATH_WITH_EXTENSION}, no conversion is run as the chroma format is 4:2:2";
    else
        echo "[INFO] For the video sequence at ${PATH_WITH_EXTENSION}, 8-bit conversion is run";
        
        # This is the FFMPEG conversion to 8-bit.
        ${PATH_TO_EXE_FFMPEG} -i "${PATH_WITH_EXTENSION}" -pix_fmt yuv420p "${PATH_TO_YUV}" 2>> ${PATH_TO_LOG};
        ((NB_8_BIT++));
    fi 
done

echo "";
if [ ${NB_10_BIT} -eq 8 ]; then
echo "[INFO] As expected, the number of 10-bit conversions is equal to 8";
else
echo "[ERROR] The number of 10-bit conversions is not equal to 8";
exit 1;
fi
echo "";
if [ ${NB_422} -eq 0 ]; then
echo "[INFO] As expected, the number of video sequences in 4:2:2 is equal to 0";
else
echo "[ERROR] The number of video sequences in 4:2:2 is not equal to 0";
exit 1;
fi
echo "";
if [ ${NB_8_BIT} -eq 122 ]; then
echo "[INFO] As expected, the number of 8-bit conversions is equal to 122";
else
echo "[ERROR] The number of 8-bit conversions is not equal to 122";
exit 1;
fi
