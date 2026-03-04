`timescale 1ns / 1ps

module top_module(
    input wire clk,
    input wire areset,
    input wire bump_left,
    input wire bump_right,
    input wire ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

    // ×´Ì¬¶¨Òå
    localparam WalkLeft   = 2'b00;
    localparam WalkRight  = 2'b01;
    localparam Fall_Left  = 2'b10;
    localparam Fall_Right = 2'b11;

    // ×´Ì¬¼Ä´æÆ÷
    reg [1:0] current_state;
    reg [1:0] next_state;

    // Ê±ÐòÂß¼­£º×´Ì¬¸üÐÂ
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            current_state <= WalkLeft;
        end else begin
            current_state <= next_state;
        end
    end

    // ×éºÏÂß¼­£º×´Ì¬×ªÒÆÓëÊä³ö
    always @(*) begin
        next_state = current_state;
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b0;

        case (current_state)
            WalkLeft: begin
                walk_left = 1'b1;
                if (bump_left && ground) begin
                    next_state = WalkRight;
                end else if (!ground) begin
                    next_state = Fall_Left;
                end
            end

            WalkRight: begin
                walk_right = 1'b1;
                if (bump_right && ground) begin
                    next_state = WalkLeft;
                end else if (!ground) begin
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