# Synchronous FIFO using Verilog HDL

## Overview

This project implements a **Synchronous First-In First-Out (FIFO)** memory using Verilog HDL. The FIFO stores data in the order it is received and outputs it in the same order. Both read and write operations are synchronized with the same clock.

---

## Features

- Parameterized data width and depth
- Synchronous read and write
- Full and Empty status flags
- Circular buffer implementation
- Verilog testbench included
- GTKWave compatible simulation

---

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System clock |
| reset | Active-high reset |
| wr_en | Write enable |
| rd_en | Read enable |
| data_in | Input data |

---

## Outputs

| Signal | Description |
|---------|-------------|
| data_out | Output data |
| full | FIFO full flag |
| empty | FIFO empty flag |

---

## Working Principle

1. Data is written into the FIFO when `wr_en` is high and the FIFO is not full.
2. Data is read from the FIFO when `rd_en` is high and the FIFO is not empty.
3. Data follows the **First-In First-Out** principle.
4. Read and write pointers advance with each successful operation.
5. Full and Empty flags indicate FIFO status.

---

## Project Structure

```text
synchronous-fifo-verilog/
│
├── src/
│   └── synchronous_fifo.v
│
├── testbench/
│   └── synchronous_fifo_tb.v
│
├── simulation/
│   ├── dump.vcd
│   ├── waveform.png
│   └── simulation_output.txt
│
└── images/
    └── fifo_block_diagram.png
```

---

## Simulation

Compile

```bash
iverilog -o fifo src/synchronous_fifo.v testbench/synchronous_fifo_tb.v
```

Run

```bash
vvp fifo
```

Open GTKWave

```bash
gtkwave dump.vcd
```

---

## Sample Operation

| Operation | Result |
|-----------|--------|
|Write 0x11|Stored|
|Write 0x22|Stored|
|Write 0x33|Stored|
|Write 0x44|Stored|
|Read|0x11|
|Read|0x22|
|Read|0x33|
|Read|0x44|

---

## Applications

- CPU pipelines
- UART communication
- DMA controllers
- Network packet buffering
- Video processing
- FPGA data buffering
- Embedded systems

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- GitHub

---

## Future Improvements

- Asynchronous FIFO
- Almost Full and Almost Empty flags
- Configurable FIFO depth
- Error detection (Overflow/Underflow)
- Dual-port RAM implementation
- FPGA deployment

---

## Author

