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

## Still to do
- [ ] Run the simulation and check in the waveform that q changes only at rising edges
