#!/bin/sh



# Please, set the variable below. This is the only thing you must do.
# -------------------------------------------------------------------

# This is the path to the directory where the downloaded video sequences will be stored.
PATH_TO_DIRECTORY_UGC="";

# -------------------------------------------------------------------



if [ -z "${PATH_TO_DIRECTORY_UGC}" ]; then
echo "[ERROR] PATH_TO_DIRECTORY_UGC is empty. Please, set it to the directory where the downloaded video sequences will be stored";
exit 1;
fi

if [ -d "${PATH_TO_DIRECTORY_UGC}" ]; then
echo "[INFO] The directory at ${PATH_TO_DIRECTORY_UGC} exists";
else
echo "[ERROR] The directory at ${PATH_TO_DIRECTORY_UGC} does not exist. Please, create this directory manually";
exit 1;
fi

# The file at "ctcs_ahg11/ugc.csv" contains a portion
# of the the URLs of the AHG11 CTC video sequences
# related to UGC.
exec < "ctcs_ahg11/ugc.csv";
cd ${PATH_TO_DIRECTORY_UGC};
read HEADER;
NB_URLS=0;
while IFS="," read -r URL_SEQUENCE NAME_SEQUENCE_YUV MD5_SEQUENCE
do
if [ "${URL_SEQUENCE:0:5}" != "gs://" ]; then
echo "[ERROR] In an URL extracted from ctcs_ahg11/ugc.csv, the first five characters are not gs://";
exit 1;
fi

# URL_MODIFIED is the URL used to download its associated video sequence.
URL_MODIFIED="https://storage.googleapis.com/${URL_SEQUENCE:5}";
echo "";
echo "[INFO] Downloading the video sequence named ${NAME_SEQUENCE_YUV} with expected MD5 ${MD5_SEQUENCE}";
wget --no-verbose ${URL_MODIFIED};
((NB_URLS++));
done

echo "";

# Only a portion of the video sequences in the AHG11
# CTC related to UGC is downloaded.
if [ ${NB_URLS} -eq 130 ]; then
echo "[INFO] As expected, the number of UGC video sequences successfully downloaded is equal to 130";
else
echo "[ERROR] The number of UGC video sequences successfully downloaded is not equal to 130";
exit 1;
fi
