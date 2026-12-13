// d flip flop
// q takes d on every rising edge of clk, holds it the rest of the time
module dff (
    input  wire clk,
    input  wire d,
    output reg  q
);
    always @(posedge clk)
        q <= d;   // non-blocking for flops
endmodule
