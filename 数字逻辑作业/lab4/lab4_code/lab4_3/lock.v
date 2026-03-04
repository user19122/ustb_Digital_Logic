`timescale 1ns / 1ps

module lock(
    input wire clk,
    input wire rst,
    input wire in,
    output reg unlock
);
    parameter IDLE = 2'b00;
    parameter INPUT = 2'b01;
    parameter CHECK = 2'b10;
    
    reg [1:0] state, next_state;
    reg [1:0] bit_count;
    reg [3:0] current_digit;
    reg [3:0] digit_1, digit_2, digit_3, digit_4;
    reg [2:0] digit_count;
    
    parameter PASS1 = 4'd2;
    parameter PASS2 = 4'd8; 
    parameter PASS3 = 4'd9;
    parameter PASS4 = 4'd4;
  
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end
    

    always @(*) begin
        next_state = state; 
        case (state)
            IDLE: 
                if (in == 1'b0) 
                    next_state = INPUT;
            INPUT: 
                if (digit_count == 3'd4 && in == 1'b1) 
                    next_state = CHECK;
            CHECK: 
                next_state = IDLE; 
        endcase
    end
    
    // 位计数器
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            bit_count <= 2'd0;
            current_digit <= 4'd0;
        end else if (state == INPUT) begin
            if (bit_count == 2'd3) begin
                bit_count <= 2'd0;
                current_digit <= 4'd0;
            end else begin
                bit_count <= bit_count + 1;
                current_digit <= {current_digit[2:0], in};
            end
        end else begin
            bit_count <= 2'd0;
            current_digit <= 4'd0;
        end
    end
    
    // 数字计数器
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            digit_count <= 3'd0;
            digit_1 <= 4'd0;
            digit_2 <= 4'd0;
            digit_3 <= 4'd0;
            digit_4 <= 4'd0;
        end else if (state == INPUT && bit_count == 2'd3) begin
            case (digit_count)
                3'd0: begin 
                    digit_1 <= {current_digit[2:0], in};
                    digit_count <= 3'd1;
                end
                3'd1: begin
                    digit_2 <= {current_digit[2:0], in};
                    digit_count <= 3'd2;
                end
                3'd2: begin
                    digit_3 <= {current_digit[2:0], in};
                    digit_count <= 3'd3;
                end
                3'd3: begin
                    digit_4 <= {current_digit[2:0], in};
                    digit_count <= 3'd4;
                end
            endcase
        end else if (state == IDLE) begin
            digit_count <= 3'd0;
            digit_1 <= 4'd0;
            digit_2 <= 4'd0;
            digit_3 <= 4'd0;
            digit_4 <= 4'd0;
        end
    end
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            unlock <= 1'b0;
        end else if (state == CHECK) begin
            if (digit_1 == PASS1 && digit_2 == PASS2 && 
                digit_3 == PASS3 && digit_4 == PASS4) begin
                unlock <= 1'b1;
            end else begin
                unlock <= 1'b0;
            end
        end else begin
            unlock <= 1'b0; 
        end
    end

endmodule