// 定义时间单位和精度，这是 Vivado 仿真和综合的常用设置
`timescale 1ns / 1ps

module top_module(
    input wire clk,
    input wire areset,
    input wire bump_left,
    input wire bump_right,
    input wire ground,
    input wire dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

    // 状态定义：使用 localparam 替代 enum，以兼容更广泛的 Verilog 版本
    localparam WalkLeft   = 3'b000;
    localparam WalkRight  = 3'b001;
    localparam Dig_Left   = 3'b010;
    localparam Dig_Right  = 3'b011;
    localparam Fall_Left  = 3'b100;
    localparam Fall_Right = 3'b101;

    // 状态寄存器
    reg [2:0] current_state;
    reg [2:0] next_state;

    // 时序逻辑：状态更新
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            current_state <= WalkLeft; // 异步复位，初始状态为向左走
        end else begin
            current_state <= next_state;
        end
    end

    // 组合逻辑：计算下一状态和输出
    always @(*) begin
        // 默认保持当前状态，防止 latch
        next_state = current_state;
        
        // 默认输出为 0，之后在各状态中修改
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b0;
        digging = 1'b0;

        case (current_state)
            WalkLeft: begin
                walk_left = 1'b1;
                if (!ground) begin
                    next_state = Fall_Left;
                end else if (dig) begin
                    next_state = Dig_Left;
                end else if (bump_left) begin
                    next_state = WalkRight;
                end
            end

            WalkRight: begin
                walk_right = 1'b1;
                if (!ground) begin
                    next_state = Fall_Right;
                end else if (dig) begin
                    next_state = Dig_Right;
                end else if (bump_right) begin
                    next_state = WalkLeft;
                end
            end

            Dig_Left: begin
                digging = 1'b1;
                if (!ground) begin
                    next_state = Fall_Left;
                end
            end

            Dig_Right: begin
                digging = 1'b1;
                if (!ground) begin
                    next_state = Fall_Right;
                end
            end

            Fall_Left: begin
                aaah = 1'b1;
                if (ground) begin
                    next_state = WalkLeft;
                end
            end

            Fall_Right: begin
                aaah = 1'b1;
                if (ground) begin
                    next_state = WalkRight;
                end
            end
        endcase
    end

endmodule