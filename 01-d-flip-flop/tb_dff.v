// Testbench for the D flip-flop.
// Rising edges happen at 5, 15, 25, ... (clk starts at 0 and flips every 5 units).
// d is changed BETWEEN edges, so the waveform shows q waiting for the next edge.
`timescale 1ns/1ps

module tb_dff;
    reg  clk = 0;
    reg  d   = 0;
    wire q;

    dff uut (.clk(clk), .d(d), .q(q));

    always #5 clk = ~clk;   // period 10 ns -> 100 MHz

    initial begin
        $timeformat(-9, 0, " ns", 6);   // print times in ns
        $dumpfile("dff.vcd");   // waveform file for GTKWave
        $dumpvars(0, tb_dff);
        $monitor("t=%t  clk=%b  d=%b  q=%b", $time, clk, d, q);

        #8  d = 1;   // between edges: q must stay old until t=15
        #10 d = 0;   // t=18: q must stay 1 until t=25
        #4  d = 1;   // t=22: d goes back to 1 before the t=25 edge, so q stays 1
        #20 $finish;
    end
endmodule
