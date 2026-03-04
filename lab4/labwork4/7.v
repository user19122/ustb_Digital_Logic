`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/11/09 18:27:54
// Design Name: 
// Module Name: 7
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


module top_module(
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

    always @(posedge clk) begin
        if (load) begin
        
            q <= data;
        end else if (ena) begin
   
            case (amount)
                2'b00: begin
    
                    q <= {q[62:0], 1'b0};
                end
                2'b01: begin
                 
                    q <= {q[55:0], 8'b0};
                end
                2'b10: begin
              
                    q <= {q[63], q[63:1]};
                end
                2'b11: begin

                    q <= {{8{q[63]}}, q[63:8]};
                end
            endcase
        end
    end

endmodule
