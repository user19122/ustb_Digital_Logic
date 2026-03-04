`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/12 09:01:57
// Design Name: 
// Module Name: fourwires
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


module top_module(
    input a,
    input b,
    input c,
    output w,
    output x,
    output y,
    output z
);
    
    assign w = a;  // w连接到a
    assign x = b;  // x连接到b
    assign y = b;  // y也连接到b
    assign z = c;  // z连接到c
    
endmodule