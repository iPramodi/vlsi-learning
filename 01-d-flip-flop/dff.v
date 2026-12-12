// D flip-flop: stores 1 bit.
// On every rising edge of clk, q copies d. Between edges, q holds its value.
module dff (
    input  wire clk,
    input  wire d,
    output reg  q
);
    always @(posedge clk)   // on every rising edge of clk...
        q <= d;             // ...copy d into q (non-blocking: use <= for flip-flops)
endmodule
