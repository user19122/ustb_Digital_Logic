`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/26 16:20:17
// Design Name: 
// Module Name: breathled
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


module breathing_led(
    input clk,
    input rst,
    output reg led
);

    // PWM参数
    reg [7:0] pwm_counter;
    reg [7:0] duty_cycle;
    reg direction; // 0:递增，1:递减
    
    // 呼吸周期控制（约2秒完成一次呼吸）
    reg [19:0] breath_counter;
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            pwm_counter <= 0;
            duty_cycle <= 0;
            direction <= 0;
            breath_counter <= 0;
        end else begin
            // PWM计数器（256分频）
            pwm_counter <= pwm_counter + 1;
            
            // 呼吸周期控制
            breath_counter <= breath_counter + 1;
            if (breath_counter == 20'd999999) begin // 约0.02秒更新一次
                breath_counter <= 0;
                if (direction == 0) begin
                    duty_cycle <= duty_cycle + 1;
                    if (duty_cycle == 8'hFF) direction <= 1;
                end else begin
                    duty_cycle <= duty_cycle - 1;
                    if (duty_cycle == 0) direction <= 0;
                end
            end
            
            // PWM输出
            led <= (pwm_counter < duty_cycle) ? 1 : 0;
        end
    end

endmodule
