`timescale 1ns / 1ps

module alarm_system(
    input wire clk,
    input wire rst_n,
    input wire btn1,       
    input wire btn2,        // 重置
    input wire k1, k2,      // 拨码开关
    output wire alarm_led,  // 报警LED 
    output wire [7:0] seg,  // 段选
    output wire [7:0] an    // 位选
);

    wire btn1_db, btn2_db;
    wire alarm_state;
    wire [7:0] alarm_count;
    wire blink_signal;

    // 按键消抖
    debounce debounce_btn1(
        .clk(clk),
        .rst_n(rst_n),
        .btn_i(btn1),
        .btn_o(btn1_db)
    );
    
    debounce debounce_btn2(
        .clk(clk),
        .rst_n(rst_n),
        .btn_i(btn2),
        .btn_o(btn2_db)
    );

    // 报警控制
    alarm_controller alarm_ctrl(
        .clk(clk),
        .rst_n(rst_n),
        .btn1(btn1_db),
        .btn2(btn2_db),
        .alarm_state(alarm_state),
        .alarm_count(alarm_count)
    );

    // 闪烁控制
    blink_controller blink_ctrl(
        .clk(clk),
        .rst_n(rst_n),
        .alarm_state(alarm_state),
        .alarm_count(alarm_count),
        .k1(k1),
        .k2(k2),
        .blink_signal(blink_signal)
    );

    // 显示控制
    display_controller display_ctrl(
        .clk(clk),
        .rst_n(rst_n),
        .alarm_count(alarm_count),
        .seg(seg),
        .an(an)
    );

    assign alarm_led = (alarm_state) ? blink_signal : 1'b0;

endmodule