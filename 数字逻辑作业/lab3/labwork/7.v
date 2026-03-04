module top_module (
    input [4:0] a, b, c, d, e, f,
    output [7:0] w, x, y, z
);
    
    wire [29:0] concatenated = {a, b, c, d, e, f};
    
   
    assign w = concatenated[29:22];
    assign x = concatenated[21:14];
    assign y = concatenated[13:6];
    assign z = {concatenated[5:0], 2'b11};
    
endmodule