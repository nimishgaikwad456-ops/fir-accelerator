# FIR Filter Accelerator in Verilog

## Project Overview
A 16-tap pipelined low-pass Finite Impulse Response (FIR) filter, verified against a Python reference model.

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

## Tools
Verilog HDL, Xilinx Vivado 2026.1, Python, NumPy, SciPy

## Author
Nimish Gaikwad, 
Electronics and Telecommunication Engineering
