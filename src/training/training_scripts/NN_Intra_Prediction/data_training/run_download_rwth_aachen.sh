#!/bin/sh



# Please, set the five variables below. This is the only thing you must do.
# -------------------------------------------------------------------------

# This is the path to the directory where the downloaded video sequences will be stored.
PATH_TO_DIRECTORY_RWTH_AACHEN="";

# This is the username in your credentials for accessing ftp://jvet@ftp.ient.rwth-aachen.de.
USER_RWTH_AACHEN="";

# This is the password in your credentials for accessing ftp://jvet@ftp.ient.rwth-aachen.de.
PASSWORD_RWTH_AACHEN="";

# This the command to uncompress a file ".zip" of small size.
# The path to the file ".zip" to be uncompressed will be appended
# to this command automatically.
# Typically, set COMMAND_UNCOMPRESS_SMALL to "unzip".
COMMAND_UNCOMPRESS_SMALL="";

# This the command to uncompress a file ".zip" of large size.
# The path to the file ".zip" to be uncompressed will be appended
# to this command automatically.
# Typically, set COMMAND_UNCOMPRESS_LARGE to "7za x" as "unzip"
# fails at uncompressing files ".zip" of large sizes.
COMMAND_UNCOMPRESS_LARGE="";

# -------------------------------------------------------------------------



if [ -z "${PATH_TO_DIRECTORY_RWTH_AACHEN}" ]; then
echo "[ERROR] PATH_TO_DIRECTORY_RWTH_AACHEN is empty. Please, set it to the path to the directory where the downloaded video sequences will be stored";
exit 1;
fi
if [ -z "${USER_RWTH_AACHEN}" ]; then
echo "[ERROR] USER_RWTH_AACHEN is empty. Please, set it to the username in your credentials for accessing ftp://jvet@ftp.ient.rwth-aachen.de";
exit 1;
fi
if [ -z "${PASSWORD_RWTH_AACHEN}" ]; then
echo "[ERROR] PASSWORD_RWTH_AACHEN is empty. Please, set it to the password in your credentials for accessing ftp://jvet@ftp.ient.rwth-aachen.de";
exit 1;
fi
if [ -z "${COMMAND_UNCOMPRESS_SMALL}" ]; then
echo "[ERROR] COMMAND_UNCOMPRESS_SMALL is empty. Please, see the comments to set this variable";
exit 1;
fi
if [ -z "${COMMAND_UNCOMPRESS_LARGE}" ]; then
echo "[ERROR] COMMAND_UNCOMPRESS_LARGE is empty. Please, see the comments to set this variable";
exit 1;
fi

if [ -d "${PATH_TO_DIRECTORY_RWTH_AACHEN}" ]; then
echo "[INFO] The directory at ${PATH_TO_DIRECTORY_RWTH_AACHEN} exists";
else
echo "[ERROR] The directory at ${PATH_TO_DIRECTORY_RWTH_AACHEN} does not exist. Please, create this directory manually";
exit 1;
fi

# ARRAY_URLS_SCANNED stores the already scanned URLs.
ARRAY_URLS_SCANNED=();

# ARRAY_NAMES_REMOVAL_IMMEDIATELY stores the names of
# the files to be removed immediately after being uncompressed
# as two different files ".zip" may contain identical
# files.
ARRAY_NAMES_REMOVAL_IMMEDIATELY=(
    "Netflix_Aerial_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_Areal_Copyright.txt"
    "Netflix_BarScene_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_BarScene_Copyright.txt"
    "Netflix_Crosswalk_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_Crosswalk_Copyright.txt"
    "Netflix_DrivingPOV_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_DrivingPOV_Copyright.txt"
    "Netflix_PierSeaside_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_PierSeaside_Copyright.txt"
    "Netflix_SquareAndTimelapse_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_SquareAndTimelapse_Copyright.txt"
    "Netflix_WindAndNature_1920x1080_60fps_10bit_420.yuv.md5"
    "Netflix_WindAndNature_Copyright.txt"
);

# The file at "ctcs_ahg11/rwth.csv" contains the URLs of the AHG11
# CTC video sequences hosted by ftp://jvet@ftp.ient.rwth-aachen.de
# excluding "ftp://jvet@ftp.ient.rwth-aachen.de/ahg/verificationtests/candidates/sdr/hd/Meridian_1920x1080_30fps_8bit_420pf.zip"
# and ftp://jvet@ftp.ient.rwth-aachen.de/ce/JVET-K1031_Deblocking/RedKayak/red_kayak_1920x1080_30p_420.zip.
# Indeed, the first URL leads to unfound file ".zip" and the second
# URL leads a file ".zip" containing a video sequence whose name
# can hardly be handled.
exec < "ctcs_ahg11/rwth.csv";
cd ${PATH_TO_DIRECTORY_RWTH_AACHEN};
if [ ! -d "extra" ]; then
mkdir extra;
fi
read HEADER;
NB_URLS=0;
while IFS="," read -r URL_SEQUENCE NAME_SEQUENCE_YUV MD5_SEQUENCE
do
echo "";

# In "ctcs_ahg11/rwth.csv", a redundant URL exists.
# A redundant URL must be used once.
if [[ "${ARRAY_URLS_SCANNED[*]}" =~ "${URL_SEQUENCE}" ]]; then
echo "[INFO] The file at the URL ${URL_SEQUENCE} has already been downloaded. This URL is skipped.";
else
echo "[INFO] Downloading the video sequence named ${NAME_SEQUENCE_YUV} with expected MD5 ${MD5_SEQUENCE}";
wget --no-verbose --user=${USER_RWTH_AACHEN} --password=${PASSWORD_RWTH_AACHEN} ${URL_SEQUENCE};
ARRAY_URLS_SCANNED=(${ARRAY_URLS_SCANNED[@]} ${URL_SEQUENCE});
NAME_SEQUENCE_ZIP=$(basename ${URL_SEQUENCE});

# Thanks to this if statement, the series of downloads can move on
# even if a download could not start.
if [ -f ${NAME_SEQUENCE_ZIP} ]; then
echo "";
echo "[INFO] Unzipping the video sequence named ${NAME_SEQUENCE_YUV} with expected MD5 ${MD5_SEQUENCE}";

# None of the files ".zip" downloaded from ftp://jvet@ftp.ient.rwth-aachen.de/ahg/candidates/Geneva_201606/Surveillance
# can be uncompressed via "unzip" as these files ".zip" are very large.
if [ "${NAME_SEQUENCE_ZIP}" == "BuildingHall_3840x2160_50fps_10bit_420.zip" ] || [ "${NAME_SEQUENCE_ZIP}" == "CrossRoad1_3840x2160_50fps_10bit_420.zip" ] || [ "${NAME_SEQUENCE_ZIP}" == "CrossRoad2_3840x2160_50fps_10bit_420.zip" ] || [ "${NAME_SEQUENCE_ZIP}" == "CrossRoad3_3840x2160_50fps_10bit_420.zip" ] || [ "${NAME_SEQUENCE_ZIP}" == "DinningHall2_3840x2160_50fps_10bit_420.zip" ] || [ "${NAME_SEQUENCE_ZIP}" == "ResidentialGate1_3840x2160_50fps_10bit_420.zip" ] || [ "${NAME_SEQUENCE_ZIP}" == "ParkLake_3840x2160_50fps_10bit_420.zip" ]; then
${COMMAND_UNCOMPRESS_LARGE} ${NAME_SEQUENCE_ZIP};
else
${COMMAND_UNCOMPRESS_SMALL} ${NAME_SEQUENCE_ZIP};
fi
rm ${NAME_SEQUENCE_ZIP};
((NB_URLS++));
else
echo "";
echo "[WARNING] The video sequence named ${NAME_SEQUENCE_ZIP} does not exist. It is not unzipped";
fi
fi
for NAME_REMOVAL_IMMEDIATELY in "${ARRAY_NAMES_REMOVAL_IMMEDIATELY[@]}"
do
if [ -f "${NAME_REMOVAL_IMMEDIATELY}" ]; then
rm "${NAME_REMOVAL_IMMEDIATELY}";
fi
done
done

echo "";

# The text files summarizing the copyrights and the MD5 files
# are moved to the sub-directory named "extra".
mv *.txt "extra/";
mv *.md5 "extra/";

echo "";

# The directory named NAME_DIRECTORY_EXCEPTION was created during
# an unzipping.
NAME_DIRECTORY_EXCEPTION="AffineTestSeqAndCfg_HW";
if [ -d ${NAME_DIRECTORY_EXCEPTION} ]; then
echo "[INFO] The directory named ${NAME_DIRECTORY_EXCEPTION} undergoes a special processing as it is an exception.";
cd ${NAME_DIRECTORY_EXCEPTION};
mv "BlueSkyPart_1920x1080_25.yuv" ../;
mv "JetsPart_1280x720_25.yuv" ../;
mv "ShieldsPart_1920x1080_50.yuv" ../;
mv "SpincalendarPart_1280x720_50.yuv" ../;
mv "StationKtaPart_1920x1080_25.yuv" ../;
mv "TractorPart_1920x1080_25.yuv" ../;
rm *.txt;
rm *.cfg;
cd ../;
rmdir ${NAME_DIRECTORY_EXCEPTION};
else
echo "[ERROR] The directory named ${NAME_DIRECTORY_EXCEPTION} does not exist.";
fi

# The directory named NAME_DIRECTORY_EXCEPTION was created during
# an unzipping.
NAME_DIRECTORY_EXCEPTION="BuildingEntrance_1920x1080_50_10b_420_BT.709";
if [ -d ${NAME_DIRECTORY_EXCEPTION} ]; then
echo "[INFO] The directory named ${NAME_DIRECTORY_EXCEPTION} undergoes a special processing as it is an exception.";
cd ${NAME_DIRECTORY_EXCEPTION};
mv "BuildingEntrance_1920x1080_50_10b_420_BT.709.yuv" ../;
rm "BuildingEntrance_1920x1080_50_10b_420_BT.709.txt";
rm "BuildingEntrance_1920x1080_50_10b_420_BT.709.md5";
cd ../;
rmdir ${NAME_DIRECTORY_EXCEPTION};
else
echo "[ERROR] The directory named ${NAME_DIRECTORY_EXCEPTION} does not exist.";
fi

# The directory named NAME_DIRECTORY_EXCEPTION was created during
# an unzipping.
NAME_DIRECTORY_EXCEPTION="ParkLake_1920x1080_50_10b_420_BT.709";
if [ -d ${NAME_DIRECTORY_EXCEPTION} ]; then
echo "[INFO] The directory named ${NAME_DIRECTORY_EXCEPTION} undergoes a special processing as it is an exception.";
cd ${NAME_DIRECTORY_EXCEPTION};
mv "ParkLake_1920x1080_50_10b_420_BT.709.yuv" ../;
rm "ParkLake_1920x1080_50_10b_420_BT.709.txt";
rm "ParkLake_1920x1080_50_10b_420_BT.709.md5";
cd ../;
rmdir ${NAME_DIRECTORY_EXCEPTION};
else
echo "[ERROR] The directory named ${NAME_DIRECTORY_EXCEPTION} does not exist.";
fi

# The expected number of unzipped files is 95. Indeed,
# "ctcs_ahg11/rwth.csv" contains 100 URLs. But, one URL
# is repeated 6 times.
if [ ${NB_URLS} -eq 95 ]; then
echo "[INFO] As expected, the number of unzipped files is equal to 95";
else
echo "[ERROR] The number of unzipped files is not equal to 95";
exit 1;
fi
