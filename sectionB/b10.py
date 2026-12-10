import torch

x = torch.tensor([[1.0, 2.0], [3.0, 4.0]])
print("x @ x:\n", x @ x)
print("x.mean(dim=0):", x.mean(dim=0))

t = torch.tensor(3.0, requires_grad=True)
y = 2 * t**2 + 5 * t
y.backward()
print("dy/dt at t=3:", t.grad.item())

linear = torch.nn.Linear(in_features=4, out_features=3)
weights = linear.weight.numel()
biases = linear.bias.numel()
print("Learnable parameters:", weights + biases)
print("Weight shape:", tuple(linear.weight.shape))
