module top_module(
    input clk,
    input areset,   
    input in,
    output out
);

    reg state;
    
    parameter B = 1'b0;
    parameter A = 1'b1;
    
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= B;
        end else begin
            case (state)
                B: state <= in ? B : A;  
                A: state <= in ? A : B;  
            endcase
        end
    end
    assign out = (state == B) ? 1'b1 : 1'b0;

endmodule