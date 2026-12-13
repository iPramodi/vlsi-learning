# vlsi-learning

Going from digital basics to a pipelined RISC-V core and a UVM testbench.
One folder per topic: the verilog, a testbench, and my notes.

## plan

| # | topic | status |
|---|---|---|
| 1 | sequential logic: clock, flip flop, register, counter, FSM | doing |
| 2 | datapath: adder, ALU, mux, register file, memory | |
| 3 | processor basics: RV32I, single cycle CPU | |
| 4 | pipelined RISC-V RV32I core (own repo) | |
| 5 | SystemVerilog for verification: classes, randomization, coverage | |
| 6 | SPI protocol + SPI controller | |
| 7 | UVM testbench for SPI (own repo) | |

## topics

- [01 - D flip flop](01-d-flip-flop/)

## tools

Vivado 2026.1 (xsim for simulation). Each folder has a `run_xsim.ps1`:

```
cd 01-d-flip-flop
.\run_xsim.ps1        # text output
.\run_xsim.ps1 -Gui   # waveform
```

To open a folder as a Vivado project (made the first time, opened after that):

```
cd 01-d-flip-flop
..\tools\open_vivado.ps1
```

`*.v` go in as design sources and `tb_*.v` as simulation sources. They're linked, not copied, so edits in Vivado land in the repo. The project folder (`project_*`) is ignored by git.
