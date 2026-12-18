#!/usr/bin/env python3
"""
BNN MLP (784-256-256-10) on MNIST -> binary weights + folded-BN thresholds for bnn_pe.
NOT RUN in my environment (no MNIST download / torch) - treat as a starting point and
check the golden-model accuracy it prints before touching RTL.
Convention: bit 1 <-> +1, bit 0 <-> -1.  pc = popcount(XNOR(a,w)),  a_pre = 2*pc - N.
"""
import numpy as np, torch, torch.nn as nn, torchvision
SIMD = 64
class Sign(torch.autograd.Function):
    @staticmethod
    def forward(ctx, x): ctx.save_for_backward(x); return torch.where(x >= 0, 1.0, -1.0)
    @staticmethod
    def backward(ctx, g): (x,) = ctx.saved_tensors; return g * (x.abs() <= 1).float()
class BLinear(nn.Linear):
    def forward(self, x): return nn.functional.linear(x, Sign.apply(self.weight))
class Net(nn.Module):
    def __init__(s, sizes=(784, 256, 256, 10)):
        super().__init__()
        s.fc = nn.ModuleList(BLinear(a, b, bias=False) for a, b in zip(sizes[:-1], sizes[1:]))
        s.bn = nn.ModuleList(nn.BatchNorm1d(b) for b in sizes[1:])
    def forward(s, x):
        x = Sign.apply(x * 2 - 1)                          # binarise input pixels
        for i, (f, b) in enumerate(zip(s.fc, s.bn)):
            x = b(f(x)); x = Sign.apply(x) if i < len(s.fc) - 1 else x
        return x
tf = torchvision.transforms.Compose([torchvision.transforms.ToTensor(), torchvision.transforms.Lambda(lambda t: (t > 0.5).float().view(-1))])
tr = torch.utils.data.DataLoader(torchvision.datasets.MNIST("data", True, tf, download=True), batch_size=128, shuffle=True)
te = torch.utils.data.DataLoader(torchvision.datasets.MNIST("data", False, tf, download=True), batch_size=1000)
net = Net(); opt = torch.optim.Adam(net.parameters(), 1e-3)
for ep in range(15):
    net.train()
    for x, y in tr:
        opt.zero_grad(); nn.functional.cross_entropy(net(x), y).backward(); opt.step()
        for f in net.fc: f.weight.data.clamp_(-1, 1)
    net.eval(); acc = sum((net(x).argmax(1) == y).sum().item() for x, y in te) / 100
    print(f"epoch {ep}: float-BN test acc {acc:.2f}%")
# ---- export: weights (bit-packed in SIMD chunks) + thresholds ----
import os; os.makedirs("results/weights", exist_ok=True)
for li, (f, b) in enumerate(zip(net.fc, net.bn)):
    W = (f.weight.data >= 0).numpy().astype(np.uint8); n_out, N = W.shape
    pad = (-N) % SIMD; W = np.pad(W, ((0, 0), (0, pad)), constant_values=1)   # weight pad = 1, act pad = 0
    with open(f"results/weights/w{li}.mem", "w") as fh:
        for row in W:
            for c in range(0, W.shape[1], SIMD):
                fh.write("".join(map(str, row[c:c+SIMD][::-1])) + "\n")    # MSB = highest index
    if li < len(net.fc) - 1:
        g, be = b.weight.data.numpy(), b.bias.data.numpy()
        mu, sig = b.running_mean.numpy(), np.sqrt(b.running_var.numpy() + b.eps)
        T = mu - be * sig / g                                       # a_pre >= T  (g>0)
        thr = np.where(g > 0, np.ceil((N + T) / 2), np.floor((N + T) / 2) + 1).astype(int)
        flip = (g < 0).astype(int)                                  # out = flip ? pc<thr : pc>=thr
        np.savetxt(f"results/weights/thr{li}.txt", np.stack([thr, flip], 1), fmt="%d")
print("exported to results/weights/ ; next: numpy golden model of the folded network and compare accuracy")
