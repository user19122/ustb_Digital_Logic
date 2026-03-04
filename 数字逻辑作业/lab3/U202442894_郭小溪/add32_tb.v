`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/22 23:19:37
// Design Name: 
// Module Name: add32_tb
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


`timescale 1ns / 1ps

module add32_tb();
    reg [31:0] a;
    reg [31:0] b;
    reg cin;
    reg clk;
    wire [31:0] s0, s1;
    wire cout0, cout1;
    
    initial begin
        a = 32'bxxxx;
        b = 32'bxxxx;
        cin = 1'bx;
        clk = 0;
    end
    
    always #100 clk = ~clk;
    
    always @(posedge clk) begin
        a = {$random} % 2**30;
        b = {$random} % 2**30;
        cin = {$random} % 2;
        
        #150;
        cin = 1'bx;
    end
    
    csadd32 A(a, b, cin, s0, cout0);  // 选择加法器
    rcadd32 B(a, b, cin, s1, cout1);  // 逐位加法器

endmodule