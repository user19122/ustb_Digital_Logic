`timescale 1ns/1ps

module adder_tb();
    reg [1:0] A;
    reg [1:0] B;
    reg Cin;
    wire [1:0] Sum;
    wire Cout;

    // 实例化两位全加器 - 修正了实例化语句
    TwoBitAdder DUT(
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        // 测试用例1：01+01+0= [0]10
        A = 2'b01; B = 2'b01; Cin = 1'b0;
        #10;
        $display("Test 1: A=%b, B=%b, Cin=%b -> Cout=%b, Sum=%b", A, B, Cin, Cout, Sum);

        // 测试用例2：11+11+0= [1]10
        A = 2'b11; B = 2'b11; Cin = 1'b0;
        #10;
        $display("Test 2: A=%b, B=%b, Cin=%b -> Cout=%b, Sum=%b", A, B, Cin, Cout, Sum);

        // 测试用例3：11+01+1= [1]01
        A = 2'b11; B = 2'b01; Cin = 1'b1;
        #10;
        $display("Test 3: A=%b, B=%b, Cin=%b -> Cout=%b, Sum=%b", A, B, Cin, Cout, Sum);

        // 测试用例4：00+00+1= [0]01
        A = 2'b00; B = 2'b00; Cin = 1'b1;
        #10;
        $display("Test 4: A=%b, B=%b, Cin=%b -> Cout=%b, Sum=%b", A, B, Cin, Cout, Sum);

        $stop;
    end
  endmodule
