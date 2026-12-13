// tb for dff
// clk period 10ns -> rising edges at 5, 15, 25, 35
// d changes between edges to check that q only updates on the edge
`timescale 1ns/1ps

module tb_dff;
    reg  clk = 0;
    reg  d   = 0;
    wire q;

    dff uut (.clk(clk), .d(d), .q(q));

    always #5 clk = ~clk;   // 100 MHz

    initial begin
        $timeformat(-9, 0, " ns", 6);
        $dumpfile("dff.vcd");
        $dumpvars(0, tb_dff);
        $monitor("t=%t  clk=%b  d=%b  q=%b", $time, clk, d, q);

        #8  d = 1;   // t=8, q should go high at 15
        #10 d = 0;   // t=18
        #4  d = 1;   // t=22, short low pulse -> q should stay 1
        #20 $finish;
    end
endmodule
