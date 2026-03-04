`timescale 1ns/1ps

module HalfAdder(
    input wire A,
    input wire B,
    output wire Sum,
    output wire Carry
);
    assign Sum = A ^ B;
    assign Carry = A & B;
endmodule