`timescale 1ns / 1ps

module id_tb();
    reg [15:0] fs_to_ds_bus;
    reg [7:0] rx_value, ry_value;
    wire [27:0] ds_to_es_bus;
    wire [1:0] rx, ry;
    
    id uut(
        .fs_to_ds_bus(fs_to_ds_bus),
        .ds_to_es_bus(ds_to_es_bus),
        .rx(rx),
        .ry(ry),
        .rx_value(rx_value),
        .ry_value(ry_value)
    );
    
    initial begin
        fs_to_ds_bus = 16'b0;
        rx_value = 8'b0;
        ry_value = 8'b0;
        
        // move(op=0001)
        #10 fs_to_ds_bus = {8'h12, 4'b0001, 2'b01, 2'b10}; 
        rx_value = 8'hAA;
        ry_value = 8'hBB;
        
        // add(op=0010)
        #10 fs_to_ds_bus = {8'h34, 4'b0010, 2'b00, 2'b11}; 
        rx_value = 8'h11;
        ry_value = 8'h22;
        
        // sub(op=0011)
        #10 fs_to_ds_bus = {8'h56, 4'b0011, 2'b10, 2'b01}; 
        rx_value = 8'h33;
        ry_value = 8'h44;
        
        // mul(op=0100)
        #10 fs_to_ds_bus = {8'h78, 4'b0100, 2'b11, 2'b00}; 
        rx_value = 8'h55;
        ry_value = 8'h66;
        
        // ÎÞÐ§
        #10 fs_to_ds_bus = {8'h9A, 4'b1111, 2'b01, 2'b10}; 
        rx_value = 8'h77;
        ry_value = 8'h88;
        
        #10 $finish;
    end
    
    initial begin
        $monitor("Time=%0t: fs_bus=%h, rx=%d, ry=%d, rx_val=%h, ry_val=%h, ds_bus=%h",
                 $time, fs_to_ds_bus, rx, ry, rx_value, ry_value, ds_to_es_bus);
    end
    
endmodule