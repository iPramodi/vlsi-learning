module shift3( 
input wire clk,
input wire d,
output reg q1,
output reg q2,
output reg q3);

always @(posedge clk)

begin
    q1 <= d;
    q2 <= q1;
    q3 <= q2;
    
end
endmodule
    