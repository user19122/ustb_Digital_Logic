`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/22 22:21:40
// Design Name: 
// Module Name: alu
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


module alu(
    input wire [7:0] a,          // 操作数1
    input wire [7:0] b,          // 操作数2  
    input wire [11:0] op,        // 操作码
    output reg [7:0] y           // 运算结果
);
    reg [8:0] sum;
    reg [3:0] high_nibble, low_nibble;
    always @(*) begin
        case(op)
            // 算术运算
            12'h001: y = a + b;                           // 加法
            12'h002: y = a - b;                           // 减法
            
            // 逻辑运算
            12'h004: y = a & b;                           // 按位与
           12'h008: y = (a || b) ? 8'hFF : 8'h00;         // 逻辑或
            
            // 移位运算
            12'h010: y = a << b[1:0];                     // 逻辑左移
            12'h020: y = $signed(a) >>> b[1:0];           // 算术右移
            12'h040: begin                                // 循环右移
                case(b[1:0])
                    2'b00: y = a;
                    2'b01: y = {a[0], a[7:1]};
                    2'b10: y = {a[1:0], a[7:2]};
                    2'b11: y = {a[2:0], a[7:3]};
                endcase
            end
            
            // 比较运算
            12'h080: y = ($signed(a) < $signed(b)) ? 8'd1 : 8'd0;  // 有符号小于
            12'h100: y = (a < b) ? 8'd1 : 8'd0;                    // 无符号小于
            
            // 特殊运算
            12'h200: begin                                // 保留进位加法
                sum = a + b;
                y = sum[8] ? {1'b1, sum[7:1]} : sum[7:0];
            end
            12'h400: y = a ^ b;                           // 异或
            
            // NPERM操作
            12'h800: begin               
                // 高半字节选择
                case(b[3:2])
                    2'b00: high_nibble = a[7:4];
                    2'b01: high_nibble = a[3:0];
                    2'b10: high_nibble = b[7:4];
                    2'b11: high_nibble = b[3:0];
                endcase
                // 低半字节选择
                case(b[1:0])
                    2'b00: low_nibble = a[7:4];
                    2'b01: low_nibble = a[3:0];
                    2'b10: low_nibble = b[7:4];
                    2'b11: low_nibble = b[3:0];
                endcase
                y = {high_nibble, low_nibble};
            end
            
            default: y = 8'b0;
        endcase
    end

endmodule
