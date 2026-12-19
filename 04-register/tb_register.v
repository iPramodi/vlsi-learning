module tb_register #(parameter W=8);
reg clk =0; reg rst =0; reg en = 0; reg[7:0] din; wire[7:0]  q;


register #(.W(8)) uff(.clk(clk),.rst(rst),.en(en),.din(din),.q(q));

always  #5 clk =~clk;
initial 
begin
$monitor("clk = %b, rst= %b, en= %b, din= %h,  q= %h",clk ,rst ,en ,din, q);

rst =1; en =1; din =8'h00;
#10 rst =0; en =1; din =8'hA5;
#10 rst =0; en =1; din =8'hFF;
#10 rst =0; en =0; din =8'h3C;
#10 rst =0; en =1; din =8'h77;


#10
$finish;
end
endmodule
