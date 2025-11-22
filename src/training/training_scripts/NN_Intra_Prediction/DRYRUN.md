# Adaptations of README.md to carry out a dry-run

## Definition

Dry-run: running quickly the entire training of the neural network-based intra prediction mode
on very little data, for the purpose of forecasting grid issues.

## Warning

For safety, it is advised to use a separate clone of the repository to carry out a dry-run. Once the
dry-run has passed, another clone of the repository must be used for the regular run of the entire
training of the neural network-based intra prediction mode. This way, file edits in dry-run and file edits
in non dry-run are not mixed up.

## Adaptations of II.1

Please, skip II.1 in "README.md".

## Adaptions of II.2

For II.2 in "README.md", the instructions are replaced by the ones below.

Please, create a new directory and put into this directory very few RGB images (e.g. 3 RGB images). For
instance, these few RGB images can come from the DIV2K training dataset. Then, in "dispatching_paths_to_raw.py",
set `PATH_TO_DIRECTORY_DIV2K_TRAINING` to the path to this new directory. `PATH_TO_DIRECTORY_DIV2K_VALIDATION`,
`PATH_TO_DIRECTORY_BVIDVC`, `PATH_TO_DIRECTORY_TVD`, `PATH_TO_DIRECTORY_RWTH_AACHEN`, `PATH_TO_DIRECTORY_UGC`
must be left as empty strings. Please, set `NB_JOBS` to 1. Then,

```sh
python dispatching_paths_to_raw.py --is_dry_run
```

## Adaptations of III.1, IV.1, V.1, and VI.1

Each time "generating_data_intra.py" is run, the additional argument `--is_dry_run` must be provided.
Please, run "generating_data_intra.py" for the job of index 1 exclusively. Multiple jobs are useless.

For instance, in III.1, the only command to be run:

```sh
python generating_data_intra.py path_to_directory_training_sets 0, 1 --is_dry_run
```

For instance, in VI.1, the only command to be run:

```sh
python generating_data_intra.py path_to_directory_training_sets 3,sparsity_1 1 --are_costs_parsed --is_dry_run
```

## Adaptations of III.2, IV.2, V.2, and VI.2

Each time "training_nn_intra.py" is run, the additional argument `--is_dry_run` must be provided.
This will cease the training of the neural network at 1000 training iterations. Each time "training_nn_intra.py"
is run, the additional argument `--nb_iters_snapshot=200` must be provided in order to save the
trained model every 200 training iterations.

For instance, in III.2, the command below must be launched for (height,width) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_0_reconstruction_vtm sparsity_0 1 --is_dry_run --nb_iters_snapshot=200
```

For instance, in VI.2, the command below must be launched for (height,width) in {(4,4), (4,8), (4,16), (4,32), (8,8), (8, 16), (16,16)}.

```sh
python training_nn_intra.py path_to_directory_training_sets height,width partitioning_3_reconstruction_vtm_ttm sparsity_1 1 --is_last_cycle --is_dry_run --nb_iters_snapshot=200
```
