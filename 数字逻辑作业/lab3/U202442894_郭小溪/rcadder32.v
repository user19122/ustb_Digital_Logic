`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/22 23:06:08
// Design Name: 
// Module Name: rcadder32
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

module rcadd32(
    input [31:0] a,
    input [31:0] b,
    input cin,
    output [31:0] s,
    output cout
);
    
    wire [32:0] c;  // c[0]是输入进位，c[32]是输出进位
    
    assign c[0] = cin;
    
    // generate生成32个add1
    genvar i;
    generate
        for(i = 0; i < 32; i = i + 1) begin: add_chain
            add1 adder_inst(
                .a(a[i]),
                .b(b[i]),
                .cin(c[i]),
                .sum(s[i]),
                .cout(c[i+1])
            );
        end
    endgenerate
    
    assign cout = c[32];
    
endmodule
