module tff_rst_en(
input wire clk,
input wire rst,
input wire  en,
input wire din,
output reg q);

always @(posedge clk)
begin
if(rst) q<=0;
else if(en) q<=din;
end
endmodule

