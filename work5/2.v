module mealy (
    input wire clk,
    input wire areset,
    input wire in,
    output reg out
);

parameter STATE_A = 1'b0; // ״̬A: y=0
parameter STATE_B = 1'b1; // ״̬B: y=1

reg current_state, next_state;

always @(posedge clk or posedge areset) begin
    if (areset) begin
        current_state <= STATE_A;
    end else begin
        current_state <= next_state;
    end
end

always @(*) begin
    case (current_state)
        STATE_A: next_state = in ? STATE_B : STATE_A;
        STATE_B: next_state = in ? STATE_B : STATE_A;
        default: next_state = STATE_A;
    endcase
end


always @(*) begin
    if (areset) begin
        out = 1'b0;
    end else begin
        case (current_state)
            STATE_A: out = 1'b0;
            STATE_B: out = in; 
            default: out = 1'b0;
        endcase
    end
end

endmodule