# 01 - D flip flop

## combinational vs sequential
- combinational: output only depends on the inputs right now, no memory (like a doorbell)
- sequential: output depends on inputs + what happened before, it remembers (like a lock)

## clock
- goes 0,1,0,1 at a fixed rate. on every rising edge all the flops update together
- `always #5 clk = ~clk;` -> flips every 5ns, period 10ns, 100 MHz
- why we need it: different paths have different delays. between edges everything settles, and at the edge every flop grabs the settled values at the same time

## d flip flop
- d is an INPUT. it comes from outside (another circuit or the testbench), it does not follow the clock
- on the rising edge q copies d. between edges q just holds
- way i remember it: d = what i'm typing, q = the saved file, clock edge = pressing save

```verilog
always @(posedge clk)
    q <= d;
```
flops use `<=` (non-blocking), more on that later

## what is q at time t?
1. find the last rising edge at or before t
2. q = whatever d was just before that edge

## timing
- setup time: d has to be stable a little bit before the edge, otherwise it gets caught on the next edge
- clock to q: q shows the new value a tiny bit after the edge
- missed pulse: if d goes up and back down between two edges, the flop never sees it

## sim result (xsim)
edges at 5, 15, 25, 35 ns
- d=1 at 8ns but q only goes to 1 at the 15ns edge
- d drops to 0 from 18 to 22ns (between edges) so q stays 1 -> missed pulse
- q is x at t=0 since there hasn't been an edge yet

run: `.\run_xsim.ps1` or `.\run_xsim.ps1 -Gui`
