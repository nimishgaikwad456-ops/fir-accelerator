<!-- readme-templates:project -->
<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-hero-dark.svg">
  <img alt="fir-accelerator. The name is built from bricks beside a blocky street concert, with a host on stage, an equaliser wall and a jumping crowd. 0 stars, 0 forks." src="./assets/block-party-hero-light.svg" width="100%">
</picture>
</p>

<p align="center"><b>fir-accelerator</b></p>

<p align="center"><a href="#project-overview">Project overview</a> · <a href="#features">Features</a> · <a href="#installation">Installation</a> · <a href="#usage">Usage</a> · <a href="#technologies-used">Technologies used</a> · <a href="#project-structure">Project structure</a> · <a href="#contributing">Contributing</a></p>

## Project overview

A 16-tap pipelined low-pass Finite Impulse Response (FIR) filter, verified against a Python reference model.

## Features

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-features-dark.svg">
  <img alt="The features as an album tracklist: 16-tap low-pass filter." src="./assets/block-party-features-light.svg" width="100%">
</picture>
</p>

- 16-tap low-pass filter: smooths out high-frequency content Pipelined design: splits the arithmetic into clocked stages Verilog RTL: hardware description of the filter Python reference model: used to check the hardware output

## Installation

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-install-dark.svg">
  <img alt="The install steps as an obstacle course: Clone (Get the code)." src="./assets/block-party-install-light.svg" width="100%">
</picture>
</p>

```bash
git clone https://github.com/nimishgaikwad456-ops/fir-accelerator.git
cd fir-accelerator
pip install numpy scipy matplotlib
```

## Usage

1.Run the Python model to generate the reference output: python <model_file>.py
2.Simulate the Verilog testbench.
3.Compare the two outputs.

## Technologies used

- Verilog HDL, Xilinx Vivado 2026.1, Python, NumPy, SciPy

## Project structure

```text
fir-accelerator/
├── coeffs.hex
├── design.py
├── expected.hex
├── fir_python.png
├── fir_tb.v
├── fir.v
├── input.hex
├── README.md
├── Screenshot (424).png
├── Screenshot (427).png
├── Screenshot (429).png
└── timing.xdc
```

## Contributing

1. Fork the repository.
2. Create a branch for your change.
3. Commit and push it.
4. Open a pull request that says what changed and why.

## Specifications

- 1 kHz cutoff at 8 kHz sampling rate
- 16-bit fixed-point (Q15) arithmetic
- 4-stage pipeline accepting one sample per clock cycle

## Verification

All 256 outputs from behavioral simulation match the Python model.

## Synthesis Results (Artix-7 xc7a200tfbg676-2)

| Metric | Value |
|---|---|
| Digital Signal Processing (DSP) blocks | 18 |
| Flip-flops | 228 |
| Look-Up Tables (LUTs) | 1 |
| Clock constraint | 100 MHz |
| Worst Negative Slack | +5.176 ns |

These are post-synthesis results; the design has not been tested on FPGA hardware.

## Author

Nimish Gaikwad, 
Electronics and Telecommunication Engineering

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-encore-dark.svg">
  <img alt="The whole crowd waving goodbye. Badge unlocked: You stayed for the encore." src="./assets/block-party-encore-light.svg" width="100%">
</picture>
</p>
