# 4-Bit Histogram Generator using Verilog

## Overview

This project implements a simple Histogram Generator using Verilog HDL.

The circuit receives 4-bit data samples and counts how many times each
possible value occurs.

Since the input is 4 bits, there are 16 possible values:

0 to 15

The histogram contains one counter for each value.

## Features

- 4-bit input data
- 16 histogram bins
- Each bin counts occurrences of a value
- Synchronous counting using a clock
- Reset functionality
- Suitable for FPGA implementation

## Inputs

| Input | Size | Description |
|-------|------|-------------|
| clk | 1-bit | Clock signal |
| reset | 1-bit | Clears all histogram bins |
| data | 4-bit | Input data sample |

## Outputs

| Output | Size | Description |
|--------|------|-------------|
| histogram[0:15] | 8-bit each | Number of occurrences of each input value |

## Working Principle

For every rising edge of the clock:

    histogram[data] = histogram[data] + 1

For example, if the input sequence is:

    3, 5, 3, 2, 3, 5

The histogram will contain:

    Bin 2 = 1
    Bin 3 = 3
    Bin 5 = 2

All other bins will contain 0.

## Files

- `histogram_generator.v` - Main Verilog design
- `histogram_generator_tb.v` - Testbench
- `output.txt` - Simulation output
- `README.md` - Project documentation

## Tools Used

- Verilog HDL
- Icarus Verilog
- Xilinx Vivado
- ModelSim

## How to Run

### Compile

```bash
iverilog -o histogram histogram_generator.v histogram_generator_tb.v