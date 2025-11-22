from model.network import Net
from ptflops import get_model_complexity_info

model = Net()


model.eval()
macs, params = get_model_complexity_info(
    model,
    (2, 3, 480 + 32, 480 + 32),
    as_strings=True,
    print_per_layer_stat=True,
    verbose=True,
)

macs = float(macs.split(" ")[0]) * 1000 * 1000
print("{:<30}  {:<8}".format("Computational complexity: ", float(macs) / (480 * 480)))
print("{:<30}  {:<8}".format("Number of parameters: ", params))
