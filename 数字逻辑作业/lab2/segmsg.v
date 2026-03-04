 `timescale 1ns/1ps 
module segMsg_tb(); //模块
 reg key1, key2, key3, key4; //DUT的输入输出信号
 wire [ 3: 0] pos;
  wire [ 7: 0] seg;
 
 initial begin //初始化
#10;
  key1=1'b0; key2=1'b0; key3=1'b0; key4=1'b0;
  #10;
  key1=1'b1; key2=1'b1; key3=1'b1; key4=1'b1;
  #10;
  forever #20 {key4, key3, key2, key1}={$random}%4'b1111; //生成随机数
 end
 
  initial begin
  #10000;
  $finish; //或使用$stop;
  end
 
 segMsg DUT (key1, key2, key3, key4, pos, seg);
//实例化模块

  endmodule
