`timescale 1ns/1ps

module TwoBitAdder(
    input wire [1:0] A,
    input wire [1:0] B,
    input wire Cin,
    output wire [1:0] Sum,
    output wire Cout
);
    // 内部进位信号
    wire carry0;
    
    // 低位全加器 (A[0] + B[0] + Cin)
    FullAdder FA_low(
        .A(A[0]),
        .B(B[0]),
        .Cin(Cin),
        .Sum(Sum[0]),
        .Cout(carry0)
    );
    
    // 高位全加器 (A[1] + B[1] + carry0)
    FullAdder FA_high(
        .A(A[1]),
        .B(B[1]),
        .Cin(carry0),
        .Sum(Sum[1]),
        .Cout(Cout)
    );
endmodule
