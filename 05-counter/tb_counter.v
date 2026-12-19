`timescale 1ns / 1ps


module tb_counter;
reg clk=0;
reg rst =0;
reg en = 0;
wire[3:0] q;

counter #(.W(4)) uff(.clk(clk),.rst(rst),.en(en),.q(q));

always #5 clk=~clk;
initial begin
$monitor("Clk = %b,rst=%b, en = %b,q = %d",clk,rst,en,q);
rst =1; en =0;       // reset from t=0
#20  rst =0; en =1;  // count 20 edges, wraps 15 -> 0
#200 rst =0; en =0;  // pause 3 edges, q holds
#30  rst =0; en =1;  // count again
#30  rst =1; en =1;  // reset while counting
#20  $finish;
end
endmodule
