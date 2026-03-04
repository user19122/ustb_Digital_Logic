`timescale 1ns / 1ps

module reaction_timer(
    input clk,           // 时钟信号
    input rst_n,         // 复位信号
    input start_btn,     // 测
    input response_btn,  // 被测
    output reg led,      // 灯输出
    output reg [7:0] seg,  // 段选
    output reg [7:0] an    // 位选
);
    // 状态定义
    localparam IDLE = 2'b00;        // 空闲
    localparam WAITING = 2'b01;     // 等待
    localparam MEASURING = 2'b10;   // 测量
    localparam DISPLAY = 2'b11;     // 显示
    
    reg [1:0] state, next_state;    // 
    reg [15:0] counter;             // 计数器
    reg [15:0] reaction_time;       // 反应时间
    reg response_detected;          
    // 时钟分频
    reg [19:0] clk_div;             // 分频计数器
    wire clk_10ms;                  // 10ms使能信号
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) 
            clk_div <= 0;           // 复位清零
        else 
            clk_div <= clk_div + 1; 
    end
    assign clk_10ms = (clk_div == 20'd499999); 
    // 数码管
    reg [19:0] refresh_counter;
    reg [2:0] digit_sel;            // 数码管选择
    reg [3:0] digit_to_display;     // 数字 
    // 扫描计数器 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            refresh_counter <= 20'd0;
            digit_sel <= 3'd0;
        end else begin
            refresh_counter <= refresh_counter + 1;
            if (refresh_counter == 20'd100000) begin  
                refresh_counter <= 20'd0;
                digit_sel <= digit_sel + 1;
                if (digit_sel == 3'd7)
                    digit_sel <= 3'd0;
            end
        end
    end
    // 位选信号生成
    always @(*) begin
        an = 8'b0000_0000; // 默认全部熄灭
        case (digit_sel)
            3'd1: an = 8'b0000_0001; // 十位
            3'd0: an = 8'b0000_0010; // 个位
            default: an = 8'b0000_0000; 
        endcase
    end
    // 数字生成
    always @(*) begin
        case (digit_sel)
            3'd1: digit_to_display = (reaction_time / 10) % 10; // 十位
            3'd0: digit_to_display = reaction_time % 10;        // 个位
            default: digit_to_display = 4'd0;
        endcase
    end
    // 段选信号
    always @(*) begin
        case (digit_to_display)
            4'd0: seg = 8'b00111111; // 0
            4'd1: seg = 8'b00000110; // 1
            4'd2: seg = 8'b01011011; // 2
            4'd3: seg = 8'b01001111; // 3
            4'd4: seg = 8'b01100110; // 4
            4'd5: seg = 8'b01101101; // 5
            4'd6: seg = 8'b01111101; // 6
            4'd7: seg = 8'b00000111; // 7
            4'd8: seg = 8'b01111111; // 8
            4'd9: seg = 8'b01101111; // 9
            default: seg = 8'b00000000; // 全灭
        endcase
    end
    // 状态寄存器
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) 
            state <= IDLE;          // 复位
        else 
            state <= next_state;    // 更新
    end
    // 下一个状态
    always @(*) begin
        case (state)
            IDLE: begin         
                if (start_btn) 
                    next_state = WAITING;
                else 
                    next_state = IDLE;
            end
            
            WAITING: begin         
                if (response_btn && !start_btn) 
                    next_state = MEASURING;
                else 
                    next_state = WAITING;
            end
            
            MEASURING: begin               
                if (response_detected) 
                    next_state = DISPLAY;
                else 
                    next_state = MEASURING;
            end
            
            DISPLAY: begin           
                if (!rst_n) 
                    next_state = IDLE;
                else 
                    next_state = DISPLAY;
            end
            
            default: 
                next_state = IDLE; 
        endcase
    end

    // 主控制逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            led <= 0;
            counter <= 0;
            reaction_time <= 0;
            response_detected <= 0;
        end else begin
            case (state)
                IDLE: begin
                    led <= 0;
                    counter <= 0;
                    reaction_time <= 0;
                    response_detected <= 0;
                end
                
                WAITING: begin
                    led <= 1;  
                    if (clk_10ms) 
                        counter <= counter + 1;  // 每10ms计数一次
                end
                
                MEASURING: begin
                    // 测量状态
                    if (response_btn && !response_detected) begin
                        // 检测响应，记录时间
                        reaction_time <= counter;
                        response_detected <= 1;  // 检测标志
                    end
                end
                
                DISPLAY: begin
                    led <= 0;
                   
                end
            endcase
        end
    end

endmodule