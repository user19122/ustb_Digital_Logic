`timescale 1ns / 1ps

module debounce(
    input wire clk,
    input wire rst_n,
    input wire btn_i,
    output reg btn_o
);

    reg [19:0] counter;  
    reg btn_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 20'd0;
            btn_reg <= 1'b0;
            btn_o <= 1'b0;
        end else begin
            if (btn_i != btn_reg) begin
                btn_reg <= btn_i;
                counter <= 20'd0;
            end else if (counter == 20'd999) begin  // 10msÏû¶¶
                btn_o <= btn_reg;
            end else begin
                counter <= counter + 1;
            end
        end
    end

endmodule