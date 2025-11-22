# Adaptations of README.md when using two separate CPU/GPU grids

## Setups

Let us say that, in your CPU grid, the clone of https://vcgit.hhi.fraunhofer.de/jvet-ahg-nnvc/VVCSoftware_VTM
is located at "path_to_clone_cpu". Let us say that, in your GPU grid, an empty directory at "path_to_isolated_gpu"
exists. This directory will be the place where all the steps involving GPU will be executed. In the directory
at "path_to_isolated_gpu" (GPU grid),

```sh
mkdir results
```

Moreover, please copy "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/training_nn_intra.py"
(CPU grid) into the directory at "path_to_isolated_gpu" (GPU grid). Copy the directory at "path_to_clone_cpu/sadl"
(CPU grid) into the directory at "path_to_isolated_gpu" (GPU grid). In "path_to_isolated_gpu/training_nn_intra.py"
(GPU grid), at line 54, please update `PATH_TO_DIRECTORY_ROOT_PROJECT`.

```sh
PATH_TO_DIRECTORY_ROOT_PROJECT = "./"
```

## Addition to I.4.1

If, in your GPU grid, you also want a virtual environment including Tensorflow and all the other needed packages,
please, copy "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/run_setups_venv.sh" (CPU grid) into
the directory at "path_to_isolated_gpu" (GPU grid). Then, in the directory at "path_to_isolated_gpu" (GPU grid),

```sh
chmod 755 run_setups_venv.sh
./run_setups_venv.sh
```

## Adaptations of III.2, IV.2, V.2, and VI.2

Please, execute all the steps described in "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/README.md" (CPU grid)
in your CPU grid, excluding III.2., IV.2., V.2., and VI.2.

### Adaptation of III.2

Please, copy the directory at `path_to_directory_training_sets` (CPU grid) containing the training sets generated at III.1.
into your GPU grid. Then, execute III.2. from the directory at "path_to_isolated_gpu" (GPU grid). Finally, copy the directory
at "path_to_isolated_gpu/results/training_pnn" (GPU grid) into the directory at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results"
(CPU grid) and the directory at "path_to_isolated_gpu/results/freezing_graph_pnn" (GPU grid) into the directory at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results"
(CPU grid). Note that the training sets can now be removed from your GPU grid.

### Adaptation of IV.2

Please, copy the directory at `path_to_directory_training_sets` (CPU grid) containing the training sets generated at IV.1.
into your GPU grid. Then, execute IV.2. from the directory at "path_to_isolated_gpu" (GPU grid). Finally, replace the directory
at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results/training_pnn" (CPU grid) with the directory
at "path_to_isolated_gpu/results/training_pnn" (GPU grid) and replace the directory at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results/freezing_graph_pnn"
(CPU grid) with the directory at "path_to_isolated_gpu/results/freezing_graph_pnn" (GPU grid). Note that the training sets
can now be removed from your GPU grid.

### Adaptation of V.2

Please, copy the directory at `path_to_directory_training_sets` (CPU grid) containing the training sets generated at V.1.
into your GPU grid. Then, execute V.2. from the directory at "path_to_isolated_gpu" (GPU grid). Finally, replace the directory
at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results/training_pnn" (CPU grid) with the directory
at "path_to_isolated_gpu/results/training_pnn" (GPU grid) and replace the directory at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results/freezing_graph_pnn"
(CPU grid) with the directory at "path_to_isolated_gpu/results/freezing_graph_pnn" (GPU grid). Note that the training sets
can now be removed from your GPU grid.

### Adaptation of VI.2

Please, copy the directory at `path_to_directory_training_sets` (CPU grid) containing the training sets generated at VI.1.
into your GPU grid. Then, execute VI.2. from the directory at "path_to_isolated_gpu" (GPU grid). Finally, replace the directory
at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results/training_pnn" (CPU grid) with the directory
at "path_to_isolated_gpu/results/training_pnn" (GPU grid) and replace the directory at "path_to_clone_cpu/training/training_scripts/NN_Intra_Prediction/results/freezing_graph_pnn"
(CPU grid) with the directory at "path_to_isolated_gpu/results/freezing_graph_pnn" (GPU grid). Note that the training sets
can now be removed from your GPU grid.


