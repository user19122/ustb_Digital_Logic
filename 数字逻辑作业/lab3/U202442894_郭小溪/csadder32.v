`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/22 23:06:08
// Design Name: 
// Module Name: csadder32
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


module csadd32(
    input [31:0] a,
    input [31:0] b,
    input cin,
    output [31:0] s,
    output cout
);
    
    // 定义组间进位选择函数
    function [8:0] add8_with_select;
        input [7:0] a, b;
        input cin_prev;
        reg [7:0] s0, s1;
        reg c0, c1;
        begin
            // 并行计算两种进位情况
            {c0, s0} = a + b + 0;  // 进位为0
            {c1, s1} = a + b + 1;  // 进位为1
            
            // 根据前一组进位选择结果
            if(cin_prev) begin
                add8_with_select = {c1, s1};
            end else begin
                add8_with_select = {c0, s0};
            end
        end
    endfunction
    
    // 分组计算
    wire [8:0] sum0, sum1, sum2, sum3;
    
    // 第0组：直接计算
    assign sum0 = a[7:0] + b[7:0] + cin;
    assign s[7:0] = sum0[7:0];
    
    // 第1-3组：使用选择进位
    assign sum1 = add8_with_select(a[15:8], b[15:8], sum0[8]);
    assign s[15:8] = sum1[7:0];
    
    assign sum2 = add8_with_select(a[23:16], b[23:16], sum1[8]);
    assign s[23:16] = sum2[7:0];
    
    assign sum3 = add8_with_select(a[31:24], b[31:24], sum2[8]);
    assign s[31:24] = sum3[7:0];
    assign cout = sum3[8];
    
endmodule