`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/05 21:45:49
// Design Name: 
// Module Name: flash_led_top_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module flash_led_top_tb;
    reg clk, rst_n;
    reg [7:0] sw_i;
    wire [15:0] led;
    
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, flash_led_top_tb);
        $monitor("Time=%0t, sw_i=%b, led=%b", $time, sw_i, led);
        
        clk = 1'b0;
        rst_n = 1'b1;
        sw_i = 8'b0000_0000;  
        
        #10 rst_n = 1'b0;
        #10 rst_n = 1'b1;
        #20000000;  // 200ms
        sw_i = 8'b0000_0011;  // 2个开关亮，方向反向
        
        #20000000;  // 200ms
        sw_i = 8'b0000_1111;  // 4个开关亮，方向正向
        
        #20000000;  // 200ms
        sw_i = 8'b1111_0000;  // 4个开关亮，方向正向
        
        #20000000;  // 200ms
        sw_i = 8'b1111_1110;  // 7个开关亮，方向正向
        
        #20000000;  // 200ms
        sw_i = 8'b1111_1111;  // 8个开关亮，方向正向
        
        #20000000;  // 200ms
        
        $finish;
    end
    
    always #5 clk <= ~clk;  
    
    flash_led_top uut(
        .clk(clk),
        .rst_n(rst_n),
        .sw_i(sw_i),
        .led(led)
    );
endmodule