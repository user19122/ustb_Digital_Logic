`timescale 1ns / 1ps

module blink_controller(
    input wire clk,
    input wire rst_n,
    input wire alarm_state,
    input wire [7:0] alarm_count,
    input wire k1, k2,
    output reg blink_signal
);
    reg [31:0] counter;    
    reg [31:0] threshold;  
    reg blink_state;  
    
    reg [31:0] base_threshold; 

    
    always @(*) begin
        
        case (alarm_count)
            8'd0: base_threshold = 32'd50_000; 
            8'd1: base_threshold = 32'd50_000; 
            8'd2: base_threshold = 32'd40_000; 
            8'd3: base_threshold = 32'd30_000; 
            8'd4: base_threshold = 32'd25_000;
            8'd5: base_threshold = 32'd20_000; 
            8'd6: base_threshold = 32'd15_000; 
            8'd7: base_threshold = 32'd10_000; 
            default: base_threshold = 32'd5_000; 
        endcase
       
        if (k1 && k2)
            threshold = base_threshold >> 3; // 8N 
        else if (k2)
            threshold = base_threshold >> 2; // 4N 
        else if (k1)
            threshold = base_threshold >> 1; // 2N 
        else
            threshold = base_threshold;      // 1N 
        if (threshold < 32'd1_0000)
            threshold = 32'd1_0000;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 32'd0;
            blink_state <= 1'b0;
            blink_signal <= 1'b0; 
        end 
        else if (alarm_state) begin
            if (counter >= threshold) begin
                counter <= 32'd0;
                blink_state <= ~blink_state;
                blink_signal <= ~blink_state; 
            end else begin
                counter <= counter + 1;
            end
        end 
        else begin
            counter <= 32'd0;
            blink_state <= 1'b0;
            blink_signal <= 1'b0; 
        end
    end

endmodule