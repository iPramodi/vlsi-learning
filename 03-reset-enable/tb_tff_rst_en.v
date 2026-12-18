module tb_tff_rst_en;
reg clk=0; 
reg din =0;
reg rst=0;
reg en=0;
wire q;

tff_rst_en uff (.clk(clk),.din(din),  .rst(rst), .en(en), .q(q));

always #5 clk=~clk;
initial begin
$monitor("t =%0t, clk = %b,en = %b, din = %b, rst = %b,q= %b",$time,clk,en,din,rst,q);
rst =0; en = 0; din  = 0;
#10;
rst =0; en = 1; din  = 0;
#10;
rst =0; en = 1; din  = 1;
#10;
rst =1; en = 1; din  = 0;
#10;
rst =1; en = 1; din  = 1;

#10;
rst =1; en = 0; din  = 1;
#10;
rst =0; en = 1; din  = 0;
#10;
$finish;
end
endmodule
