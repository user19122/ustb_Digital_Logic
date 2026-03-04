module PalindromicSequenceDetector(
    input wire CLK,
    input wire IN,
    output wire OUT
);
    reg [3:0] r;
    
    // ¼ÆÊýÆ÷
    reg [2:0] count;
    
    initial begin
        r = 4'b0;
        count = 3'b0;
    end
    

    always @(posedge CLK) begin
   
        r <= {r[2:0], IN};
       
        if (count < 5)
            count <= count + 1;
    end
    
    assign OUT = (count >= 5) && (r[3] == IN) && (r[2] == r[0]);

endmodule