import argparse
import json
import re
import os


def getKey(prm, s):
    L = s.split("/")
    p = prm
    for k in L:
        p = p[k]
    return p


def getFullFilename(path, filename):
    if os.path.basename(filename) == filename:
        return os.path.join(path, filename)
    else:
        return filename


def remove_files_from_json(filename, pattern):
    with open(filename, 'r') as f:
        data = json.load(f)
        print(filename + ':', len(data))

    to_remove = [filename for filename in data.keys()
                 if pattern.match(filename)]
    for file in to_remove:
        data.pop(file, None)

    with open(filename, 'w') as f:
        json.dump(data, f, indent=1)
        print(filename + ':', len(data))


parser = argparse.ArgumentParser()
parser.add_argument(
    "--json_config",
    action="store",
    type=str,
    help="global configuration file"
)
parser.add_argument(
    "--input_dataset",
    action="store",
    type=str,
    help="dataset to process: expressed as name from config.json. \
    Eg: dataset_src/div2k_train, dataset_src/bvi",
    required=True,
)

args = parser.parse_args()
try:
    with open(args.json_config) as file:
        prm = json.load(file)
except Exception:
    quit("[ERROR] unable to open json config")

key_input = getKey(prm, args.input_dataset)
pattern = re.compile(r'^.*_downscale\.yuv$|^.*(?:960x544|480x272).*\.yuv$')

if "dataset_file" in key_input:
    dsfile = getFullFilename(key_input["path"], key_input["dataset_file"])
    remove_files_from_json(dsfile, pattern)
