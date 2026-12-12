# VLSI Learning Log

My path from digital logic basics to a pipelined RISC-V core and a UVM testbench.
Every folder is one lesson: the Verilog design, its testbench, and my notes in my own words.

## Roadmap

| Phase | Topic | Status |
|---|---|---|
| 1 | Sequential logic: clock, flip-flop, register, counter, FSM | In progress |
| 2 | Datapath: adder, ALU, MUX, register file, memory | |
| 3 | Processor basics: RV32I instructions, single-cycle CPU | |
| 4 | Pipelined RISC-V RV32I core (separate repo) | |
| 5 | SystemVerilog for verification: classes, randomization, coverage | |
| 6 | SPI protocol and SPI controller | |
| 7 | UVM testbench for SPI (separate repo) | |

## Lessons

- [01 – D flip-flop](01-d-flip-flop/)

## Tools

- Icarus Verilog + GTKWave for simulation (design phases)
- Vivado / EDA Playground for UVM (later)

## How to run a lesson

```
cd 01-d-flip-flop
iverilog -o sim dff.v tb_dff.v
vvp sim
gtkwave dff.vcd
```
