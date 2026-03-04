`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/09 13:20:15
// Design Name: 
// Module Name: top_module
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
    
    wire wire_1;
    wire wire_2;
    
    assign wire_1=a&b;
    assign wire_2=c&d;
    assign out=wire_1|wire_2;
    assign out_n=~(wire_1|wire_2);
    
endmodule
