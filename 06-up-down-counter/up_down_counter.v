module up_down_counter(
input wire clk, input wire rst, input wire en, input wire up,
output reg[3:0] q
);

always @(posedge clk)
begin
if(rst) q<=0;
else if(en) 
    begin 
        if(up) 
            begin
                if(q==4'b1111) q<=0; 
                else  q<=q+1;
            end
    
        else
            begin
                if(q==4'b0000) q<=4'b1111;
                else q<=q-1;
            end
    end
    
end
endmodule
 