module top_module (
    input a,
    input b,
    input c,
    input d,
    output out1,
    output out2
);

    // 实例化mod_a模块，按名称连接端口
    mod_a instance1 (
        .out1(out1),   
        .out2(out2),   
        .in1(a),        
        .in2(b),        
        .in3(c),        
        .in4(d)       
    );

endmodule