`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/05 21:37:54
// Design Name: 
// Module Name: counter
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
module counter(
    input wire clk,
    input wire rst,
    input wire [7:0] sw_i,  
    output wire direction, 
    output wire clk_bps    
);
    
    reg [31:0] cnt_delay;
    reg [31:0] threshold;
   
    wire [3:0] active_sw_count;
    assign active_sw_count = sw_i[0] + sw_i[1] + sw_i[2] + sw_i[3] + 
                             sw_i[4] + sw_i[5] + sw_i[6] + sw_i[7];
    assign direction = (active_sw_count < 4) ? 1'b1 : 1'b0;
  
    always @(*) begin
        case(active_sw_count)
            4'd0: threshold = 32'd10_000_000;   
            4'd1: threshold = 32'd20_000_000;   
            4'd2: threshold = 32'd30_000_000;
            4'd3: threshold = 32'd40_000_000;
            4'd4: threshold = 32'd50_000_000;   
            4'd5: threshold = 32'd40_000_000;
            4'd6: threshold = 32'd30_000_000;
            4'd7: threshold = 32'd20_000_000;
            4'd8: threshold = 32'd10_000_000;  
            default: threshold = 32'd5_000_000;
        endcase
    end

    
    always @(posedge clk)
        if(rst)
            cnt_delay <= 32'd0;
        else if(cnt_delay >= threshold) 
            cnt_delay <= 32'd0;
        else
            cnt_delay <= cnt_delay + 1'b1;

    assign clk_bps = (cnt_delay == threshold);
    
 
endmodule