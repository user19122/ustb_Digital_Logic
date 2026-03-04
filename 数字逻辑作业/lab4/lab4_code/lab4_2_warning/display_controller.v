`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/06 00:47:02
// Design Name: 
// Module Name: display_controller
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

module display_controller(
    input wire clk,
    input wire rst_n,
    input wire [7:0] alarm_count,
    output reg [7:0] seg,
    output reg [7:0] an
);

    reg [19:0] refresh_counter;
    reg [3:0] digit;
    reg [2:0] digit_sel;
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

    always @(*) begin
        an = 8'b0000_0000; // 
        case (digit_sel)
            3'd0: an = 8'b0000_0001; 
            3'd1: an = 8'b0000_0010; 
            3'd2: an = 8'b0000_0100; 
          
            default: an = 8'b0000_0000;
        endcase
    end

    // 数码管段选 
    always @(*) begin
        case (digit_sel)
            3'd0: digit = alarm_count % 10;      // 个位
            3'd1: digit = (alarm_count / 10) % 10; // 十位
            3'd2: digit = alarm_count / 100;      // 百位
            default: digit = 4'd0;
        endcase
       case (digit)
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

endmodule
