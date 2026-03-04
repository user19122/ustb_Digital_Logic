module top_module(
    input clk,
    input areset,    
    input bump_left, 
    input bump_right, 
    output walk_left, 
    output walk_right 
);

    reg state;
    parameter Left = 1'b0, Right = 1'b1;

    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= Left;
        end else begin
            case (state)
                Left:  state <= bump_left ? Right : Left;
                Right: state <= bump_right ? Left : Right;
                default: state <= Left;
            endcase
        end
    end

    assign walk_left = (state == Left);
    assign walk_right = (state == Right);

endmodule