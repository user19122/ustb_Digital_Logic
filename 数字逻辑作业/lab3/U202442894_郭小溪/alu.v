module ALU(
    input wire [7:0] alu_src1,          // 操作数1
    input wire [7:0] alu_src2,          // 操作数2  
    input wire [11:0] alu_op,        // 操作码
    output wire  [7:0] alu_result           // 运算结果
);
    reg [7:0] result;
    reg [8:0] sum;
    reg [3:0] high_nibble, low_nibble;
    always @(*) begin
        case(alu_op)
            // 算术运算
            12'h001: result = alu_src1 + alu_src2;                           // 加法
            12'h002: result = alu_src1 - alu_src2;                           // 减法
            
            // 逻辑运算
            12'h004: result = alu_src1 & alu_src2;                           // 按位与
            12'h008: result = alu_src1 || alu_src2;                           // 逻辑或
            
            // 移位运算
            12'h010: result = alu_src1 << alu_src2[1:0];                     // 逻辑左移
            12'h020: result = $signed(alu_src1) >>> alu_src2[1:0];           // 算术右移
            12'h040: begin                                // 循环右移
                case(alu_src2[1:0])
                    2'b00: result = alu_src1;
                    2'b01: result = {alu_src1[0], alu_src1[7:1]};
                    2'b10: result = {alu_src1[1:0], alu_src1[7:2]};
                    2'b11: result = {alu_src1[2:0], alu_src1[7:3]};
                endcase
            end
            
            // 比较运算
            12'h080: result = ($signed(alu_src1) < $signed(alu_src2)) ? 8'd1 : 8'd0;  // 有符号小于
            12'h100: result = (alu_src1 < alu_src2) ? 8'd1 : 8'd0;                    // 无符号小于
            
            // 特殊运算
            12'h200: begin                                // 保留进位加法
                sum = alu_src1 + alu_src2;
                result = sum[8] ? {1'b1, sum[7:1]} : sum[7:0];  // 修正：改为result
            end
            12'h400: result = alu_src1 ^ alu_src2;                           // 异或
            
            // NPERM操作
            12'h800: begin               
                // 高半字节选择
                case(alu_src2[3:2])
                    2'b00: high_nibble = alu_src1[7:4];
                    2'b01: high_nibble = alu_src1[3:0];
                    2'b10: high_nibble = alu_src2[7:4];
                    2'b11: high_nibble = alu_src2[3:0];
                endcase
                // 低半字节选择
                case(alu_src2[1:0])
                    2'b00: low_nibble = alu_src1[7:4];
                    2'b01: low_nibble = alu_src1[3:0];
                    2'b10: low_nibble = alu_src2[7:4];
                    2'b11: low_nibble = alu_src2[3:0];
                endcase
                result = {high_nibble, low_nibble};
            end
            
            default: result = 8'b0;
        endcase
    end
    
    assign alu_result = result;

endmodule