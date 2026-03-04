`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/09 18:56:51
// Design Name: 
// Module Name: 1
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

module mod4_counter(
    input wire clk,
    input wire rst,   
    input wire en,    
    output reg [1:0] q
);

always @(posedge clk or posedge rst) begin
    if (rst) q <= 2'b00;
    else if (en) q <= q + 1;
    else q <= q; 
end

endmodule

