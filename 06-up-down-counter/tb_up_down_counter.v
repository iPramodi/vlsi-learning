module tb_up_down_counter;
reg clk =0;
reg rst=0 ;
reg en=0;
reg up=0;

wire[3:0] q;


up_down_counter upp(.clk(clk), .rst(rst), .en(en), .up(up), .q(q));

always
#5 clk=~clk;



initial
begin
$monitor("time=%0t clk=%b rst=%b en=%b up=%b q=%0d", $time, clk, rst, en, up, q);
rst=1;
#10;
rst =1 ; en =1 ; up = 1;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;
#10 rst =0 ; en =1 ; up =1 ;

#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 rst =0 ; en =1 ; up =0 ;
#10 up = 1;             // goes from 15 back to 0
#30 en = 0;             // pause
#30 en = 1;
#20 rst = 1;            // reset while counting
#20 rst = 0;
#20 $finish;

end

endmodule
