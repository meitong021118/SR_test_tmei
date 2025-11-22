import json
import click


@click.command()
@click.option(
    "--train_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains training images",
)
@click.option(
    "--root_base_model_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains the base model",
)
@click.option(
    "--root_output_dir",
    default=None,
    type=click.Path(),
    help="Directory that contains the base model",
)
def main(train_dir, root_base_model_dir, root_output_dir):
    with open("resources/base_models/models_to_be_overfitted.json", "r") as stream:
        config = json.load(stream)

    for seq_name in config:
        for qp in config[seq_name]:
            model = config[seq_name][qp]
            command = (
                f"python training.py --stage over-fitting --epochs 200 --train_dir {train_dir}"
                f"--train_prop_file resources/properties/valid_data_properties.json --train_seq_qp {qp} --seq_name {seq_name} "
                f"--base_model_dir {root_base_model_dir}/finetuned_model{model}/OutputModel --output_dir {root_output_dir}/{seq_name}_{qp}"
            )
            print(command)
        print()


if __name__ == "__main__":
    main()
