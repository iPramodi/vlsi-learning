# Lesson 01 – Clock and D flip-flop

## Combinational vs sequential
- **Combinational:** output depends only on the inputs right now. No memory. Example: a doorbell rings only while pressed.
- **Sequential:** output depends on inputs and on the past. It remembers. Example: a lock remembers if it is locked.

## The clock
A signal that goes 0, 1, 0, 1 forever at a fixed rate. Like a drumbeat: on every rising edge (0 to 1), all flip-flops update at the same moment.

- `always #5 clk = ~clk;` flips every 5 ns, so the period is 10 ns and the frequency is 1 / 10 ns = 100 MHz.
- Why a chip needs it: signals take different times to travel through different paths. Between two edges, every path has time to finish; at the edge, every flip-flop captures the finished values together. Without it, fast and slow results get mixed.

## The D flip-flop
- At each rising edge, Q copies D.
- Between edges, Q holds its value, even if D changes.
- Bus-stop picture: the bus (clock edge) comes every 10 minutes. If I reach the stop (D) at minute 3, I only get on the bus (Q) at minute 10.

```verilog
always @(posedge clk)
    q <= d;
```

Flip-flops use `<=` (non-blocking assignment). Why: a later lesson.

## What finally made it click
- **D is an input.** It comes from outside (another circuit, or the testbench). It does not follow the clock; it changes whenever its source changes it.
- **The clock is a separate input.** It ticks on its own schedule.
- **Save-button picture:** D = what I'm typing, Q = the saved file, clock edge = pressing Save. Typing doesn't change the saved file until I press Save.

## Recipe: what is Q at time T?
1. Find the last rising edge at or before T.
2. Q = the value D had just before that edge.

## Two timing words
- **Setup time:** D must be steady a tiny moment *before* the edge. If D changes too late, it's caught at the next edge.
- **Clock-to-Q delay:** after the edge, Q takes a tiny moment to show the new value.

## Missed pulse
If D changes and changes back between two edges (for example 1 only from 5 to 8, edges at 0 and 10), the flip-flop never sees it.

## Simulation result (Vivado xsim)
Rising edges at 5, 15, 25, 35 ns. Q changed only on those edges:
- d=1 at 8 ns, but q became 1 only at the 15 ns edge.
- d dropped to 0 from 18 to 22 ns, between edges, so q stayed 1: a missed pulse.
- At t=0, q is `x` (unknown) because the flip-flop has not seen any edge yet.

Run it: `.\run_xsim.ps1` (text) or `.\run_xsim.ps1 -Gui` (waveform window).
