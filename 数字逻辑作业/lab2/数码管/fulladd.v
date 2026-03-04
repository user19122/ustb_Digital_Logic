`timescale 1ns/1ps

module FullAdder(
    input wire A,
    input wire B,
    input wire Cin,
    output wire Sum,
    output wire Cout
);
    wire sum_ha1, carry_ha1, carry_ha2;

    HalfAdder HA1(
        .A(A),
        .B(B),
        .Sum(sum_ha1),
        .Carry(carry_ha1)
    );

    HalfAdder HA2(
        .A(sum_ha1),
        .B(Cin),
        .Sum(Sum),
        .Carry(carry_ha2)
    );

    assign Cout = carry_ha1 | carry_ha2;
endmodule

