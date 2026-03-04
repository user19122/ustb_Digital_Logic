`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/22 09:02:17
// Design Name: 
// Module Name: id
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module id(
    input wire [15:0] fs_to_ds_bus,   
    output wire [27:0] ds_to_es_bus,  
    output wire [1:0] rx,            
    output wire [1:0] ry,             
    input wire [7:0] rx_value,        
    input wire [7:0] ry_value         
);
    wire [7:0] pc = fs_to_ds_bus[15:8];  // PC
    wire [3:0] op = fs_to_ds_bus[7:4];   // 操作码
    
    // 操作码到独热码的转换
    reg [3:0] op_one_hot;
    always @(*) begin
        case(op)
            4'b0001: op_one_hot = 4'b1000; // move
            4'b0010: op_one_hot = 4'b0100; // add
            4'b0011: op_one_hot = 4'b0010; // sub
            4'b0100: op_one_hot = 4'b0001; // mul
            default: op_one_hot = 4'b0000; 
        endcase
    end
    
    // ds_to_es_bus输出
    assign ds_to_es_bus[27:24] = op_one_hot;  
    assign ds_to_es_bus[23:16] = pc;         
    assign ds_to_es_bus[15:8] = rx_value;     
    assign ds_to_es_bus[7:0] = ry_value;      
    
    // 寄存器地址
    assign rx = fs_to_ds_bus[3:2];
    assign ry = fs_to_ds_bus[1:0];

endmodule
