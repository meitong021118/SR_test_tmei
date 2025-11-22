# Adaptations of README.md to train the neural network-based intra prediction mode from the training cycle of index 2

To train the neural network-based intra prediction mode from the training cycle of index
2 instead of training it from scratch, please follow the steps below.

## Adaptation of I and II

Please, execute I and II as described in "README.md".

## Adaptation of III and IV

Please, skip III and IV in "REAMDE.md".

## Adaptation of V

V must be run as described in "README.md" but adding "--is_partial" to the first two Python
commands. That is
1. In V.1.
    ```sh
    python generating_data_intra.py path_to_directory_training_sets 2,sparsity_0 index_job --is_partial
    ```
2. In V.2.1.
    ```sh
    $ python training_nn_intra.py path_to_directory_training_sets height,width partitioning_2_reconstruction_vtm sparsity_0 nb_jobs --is_partial
    ```

## Adaptation of VI and VII

Please, execute VI and VII as described in "README.md".


