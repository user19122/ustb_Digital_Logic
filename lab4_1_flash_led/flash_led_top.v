`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/05 21:41:57
// Design Name: 
// Module Name: flash_led_top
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


module flash_led_top(
    input clk,
    input rst_n,
    input [7:0] sw_i,      
    output [15:0] led
);
    wire clk_bps;
    wire rst;
    wire direction;
    
    assign rst = ~rst_n;
    
    counter counter(
        .clk(clk),
        .rst(rst),
        .sw_i(sw_i),       
        .direction(direction),
        .clk_bps(clk_bps)
    );
    
    flash_led_ctl flash_led_ctl(
        .clk(clk),
        .rst(rst),
        .direction(direction),
        .clk_bps(clk_bps),
        .led(led)
    );
    
endmodule