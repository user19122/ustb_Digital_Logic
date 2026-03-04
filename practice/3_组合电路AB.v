`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/12/09 14:39:56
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
    input x,
    input y,
    output z
    );
    wire o1,o2,o3,o4;
    
    A IA1 (.x(x),.y(y),.z(o1));
    A IA2 (.x(x),.y(y),.z(o3));
    B IB1 (.x(x),.y(y),.z(o2));
    B IB2 (.x(x),.y(y),.z(o4));
      
    assign z=(o1|o2)^(o3&o4);
    
endmodule
