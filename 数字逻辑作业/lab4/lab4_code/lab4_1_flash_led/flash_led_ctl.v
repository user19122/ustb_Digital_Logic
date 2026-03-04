`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/05 21:41:57
// Design Name: 
// Module Name: flash_led_ctl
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
module flash_led_ctl(
    input clk,
    input rst,
    input direction,
    input clk_bps,
    output reg [15:0] led

);
    always @(posedge clk or posedge rst)
        if(rst) begin    
            led <= 16'b0000_0000_0000_0011;
        end else if(clk_bps) begin
            if(direction == 1'b0) begin     
                if(led[15:14] == 2'b11) 

                    led <= {led[13:0], 2'b00} | 16'b0000_0000_0000_0011;
                else
                    led <= {led[13:0], 2'b00};
            end else begin
          if(led[1:0] == 2'b11)
                    led <= {2'b00, led[15:2]} | 16'b1100_0000_0000_0000;
                else
                    led <= {2'b00, led[15:2]};
            end
        end 
endmodule

