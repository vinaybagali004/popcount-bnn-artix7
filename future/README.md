# Future work: network-level evaluation (not part of the article's results)

`train_export.py` trains a binarised 784-256-256-10 multilayer perceptron on MNIST in PyTorch and exports, for
`rtl/bnn_pe.v`:

- `results/weights/w<layer>.mem`: binary weights packed in SIMD = 64 chunks (bit 1 = +1, bit 0 = −1), padded with
  weight 1 so that padded positions give XNOR = 0 with activation 0;
- `results/weights/thr<layer>.txt`: per-neuron popcount threshold with batch normalisation folded in, and a flip bit
  for negative scale factors (output = flip ? pc < thr : pc >= thr).

Status: **not run.** No result in the article depends on it. It is included because Section 8 of the article
describes the network-level evaluation as future work, and the threshold convention matches the PE in `rtl/`.

Requirements: Python 3, numpy, torch, torchvision (downloads MNIST to `data/`). Before using the exported files in
RTL, check the accuracy of a numpy model of the folded network against the PyTorch model.
