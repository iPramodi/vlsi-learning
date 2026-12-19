module register #(parameter W=8)( input wire clk, input wire rst, input  wire en, input wire[W-1:0]  din, output reg[W-1:0] q);

always @(posedge clk)
begin

if(rst) q<=0;

else  if(en) q <=din;

end
endmodule

