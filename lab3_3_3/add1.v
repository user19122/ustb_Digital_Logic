`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/22 23:04:53
// Design Name: 
// Module Name: add1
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


module add1(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign #4 sum = a ^ b ^ cin;
    assign #2 cout = (cin === 1'b1 || cin === 1'b0) ? 
                 (a & b) | (a & cin) | (b & cin) : 
                 1'bx;
endmodule
