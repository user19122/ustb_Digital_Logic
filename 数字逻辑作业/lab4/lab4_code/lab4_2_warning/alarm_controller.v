`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/06 00:40:47
// Design Name: 
// Module Name: alarm_controller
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

module alarm_controller(
    input wire clk,
    input wire rst_n,
    input wire btn1,
    input wire btn2,
    output reg alarm_state,
    output reg [7:0] alarm_count
);

    reg btn1_prev, btn2_prev;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            alarm_state <= 1'b0;
            alarm_count <= 8'd0;
            btn1_prev <= 1'b0;
            btn2_prev <= 1'b0;
        end else begin
            btn1_prev <= btn1;
            btn2_prev <= btn2;
            if (btn1 && !btn1_prev) begin
                if (!alarm_state) begin
                    alarm_state <= 1'b1;
                    if (alarm_count < 8'd255)  
                        alarm_count <= alarm_count + 1;
                end else begin

                    alarm_state <= 1'b0;
                end
            end
        
            if (btn2 && !btn2_prev) begin
                alarm_count <= 8'd1;
            end
        end
    end

endmodule