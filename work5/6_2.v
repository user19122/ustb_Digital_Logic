module pipeline2(
    input  wire        clk,
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire        cin,
    output reg  [31:0] sum,
    output reg         cout
);

    reg [31:0] a_r1, b_r1;
    reg        cin_r1;

    always @(posedge clk) begin
       
        a_r1   <= a;
        b_r1   <= b;
        cin_r1 <= cin;

        
        {cout, sum} <= a_r1 + b_r1 + cin_r1;
    end

endmodule
