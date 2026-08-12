# JK Flip-Flop

A simple JK Flip-Flop designed using Verilog HDL.

## Description

The JK Flip-Flop is a sequential logic circuit used to store one bit of data.
It has two inputs, J and K, a clock input, a reset input, and complementary
outputs Q and Q̅.

## Truth Table

| J | K | Q(next) |
|---|---|---------|
| 0 | 0 | No Change |
| 0 | 1 | Reset (0) |
| 1 | 0 | Set (1) |
| 1 | 1 | Toggle |

## Files

- `jk_flip_flop.v` - Verilog implementation of the JK Flip-Flop.
- `jk_flip_flop.tb.v` - Testbench for verifying the design.
- `simulation/` - Simulation results and waveform files.

## Tools

- Verilog HDL
- Icarus Verilog / ModelSim / Vivado
- GTKWave (for waveform viewing)

## Simulation

Compile the design and testbench:

```bash
iverilog -o jk_flip_flop_sim jk_flip_flop.v jk_flip_flop.tb.v