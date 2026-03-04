`timescale 1ns / 1ps

module breathing_led_simple_tb;

    reg clk;
    reg rst;
    wire led;
    
    breathing_led uut (
        .clk(clk),
        .rst(rst),
        .led(led)
    );
    
    // 50MHz时钟
    always #10 clk = ~clk;
    
    // 内部信号监测
    wire [7:0] duty_cycle = uut.duty_cycle;
    wire direction = uut.direction;
    
    initial begin
        // 初始化
        clk = 0;
        rst = 0;
        // 复位测试
        #15 rst = 1;
        #100 rst = 0;
        
        // 观察一段时间
        #10000; // 
        $display("当前占空比: %d, 方向: %s", duty_cycle, direction ? "递减" : "递增");
        
        #10000000; // 再观察10ms
        
        $display("仿真结束");
        $finish;
    end
    
endmodule