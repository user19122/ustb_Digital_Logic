module pipeline_adder(
    input  wire        clk,
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire        cin,
    output reg  [31:0] sum,
    output reg         cout
);

    // ------- stage 1 -------
    reg [31:0] a_s1, b_s1;
    reg        cin_s1;

    // ------- stage 2 -------
    reg [31:0] a_s2, b_s2;
    reg        cin_s2;

    // ------- stage 3 -------
    reg [31:0] sum_s3;
    reg        cout_s3;


    always @(posedge clk) begin
        // -------- stage1 ÊäÈë¼Ä´æ --------
        a_s1   <= a;
        b_s1   <= b;
        cin_s1 <= cin;

        // -------- stage2 ¼ÌĞø¼Ä´æ --------
        a_s2   <= a_s1;
        b_s2   <= b_s1;
        cin_s2 <= cin_s1;

        // -------- stage3 ×ö¼Ó·¨ --------
        {cout_s3, sum_s3} <= a_s2 + b_s2 + cin_s2;


        // -------- Êä³ö¼Ä´æ --------
        sum  <= sum_s3;
        cout <= cout_s3;
    end

endmodule
