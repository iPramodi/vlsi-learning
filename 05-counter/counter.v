`timescale 1ns / 1ps
module counter #(parameter W=4)(
input wire clk,
input wire rst,
input wire en,
output reg[W-1:0]  q

    );
    
always @(posedge  clk)
begin
if(rst) q <=0;
else if(en) q<=q+1;
end
    
endmodule
