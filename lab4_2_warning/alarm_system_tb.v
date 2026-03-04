`timescale 1ns / 1ps

module alarm_system_tb;

    reg clk;
    reg rst_n;
    reg btn1;
    reg btn2;
    reg k1;
    reg k2;
    
    wire alarm_led;
    wire [7:0] seg;
    wire [7:0] an;
    alarm_system uut (
        .clk(clk),
        .rst_n(rst_n),
        .btn1(btn1),
        .btn2(btn2),
        .k1(k1),
        .k2(k2),
        .alarm_led(alarm_led),
        .seg(seg),
        .an(an)
    );
   
    //  ±÷”…˙≥…
    always #5 clk = ~clk;  
 
    initial begin

        clk = 0;
        rst_n = 1;
        btn1 = 0;
        btn2 = 0;
        k1 = 0;
        k2 = 0;
 
        $dumpfile("alarm_wave.vcd");
        $dumpvars(1, alarm_system_tb);
     
        #10 rst_n = 0;
        #100 rst_n = 1;
        #100;
 
        btn1 = 1;
        #12_000;  
        btn1 = 0;
        #600_000; 

        btn1 = 1;
        #12_000;  
        btn1 = 0;
        #100; 
     
        btn1 = 1;
        #12_000;  
        btn1 = 0;
        #600_000; 
     
        k1 = 1;
        #600_000; 
        k2 = 1;
        #600_000;
        btn2 = 1;
        #12;  
        btn2 = 0;
        #600; 
       
        btn1 = 1;
        #12_000;  
        btn1 = 0;
        #100_000; 
        
        $finish;
    end

endmodule