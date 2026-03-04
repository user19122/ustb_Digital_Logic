`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/12 09:01:57
// Design Name: 
// Module Name: sheng_wire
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
    input d,
    output out,
    output out_n
);
    
    wire and1_out;  
    wire and2_out;  
    
    assign and1_out = a & b;
    
    assign and2_out = c & d;
    
    assign out = and1_out | and2_out;
    assign out_n = ~out;
    
endmodule