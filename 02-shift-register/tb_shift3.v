module tb_shift3;
    reg clk=0;
    reg d=0;
    wire q1;
    wire q2;
    wire q3;
    
    shift3 uut (.clk(clk), .d(d), .q1(q1), .q2(q2), .q3(q3));
    always #5 clk = ~clk;
    initial 
    begin
    $monitor(" d = %b, q1 = %b,q2=%b,q3 =%b",d,q1,q2,q3);
    
    #8 d = 1;
    #10 d = 0;
    
    #40 $finish;
    end 
endmodule 
    