module top_module (
    input x,
    input y,
    output z
);

 
    wire o1, o2, o3, o4;

   
    A IA1 ( .x(x), .y(y), .z(o1) );
    B IB1 ( .x(x), .y(y), .z(o2) );
    A IA2 ( .x(x), .y(y), .z(o3) );
    B IB2 ( .x(x), .y(y), .z(o4) );

 
    assign z = (o1 | o2) ^ (o3 & o4);

endmodule