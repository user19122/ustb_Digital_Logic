`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/12 09:13:33
// Design Name: 
// Module Name: 7458model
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

module top_module (
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y
);
    
    // 第一部分：三个3输入与门和一个2输入或门
    wire and1_out = p1a & p1b & p1c;
    wire and2_out = p1d & p1e & p1f;
    assign p1y = and1_out | and2_out;
    
    // 第二部分：两个2输入与门和一个2输入或门
    wire and3_out = p2a & p2b;
    wire and4_out = p2c & p2d;
    assign p2y = and3_out | and4_out;
    
endmodule