module reaction_timer_tb;
    reg clk, rst_n, start_btn, response_btn;
    wire led;
    wire [7:0] seg, an;
    
    reaction_timer uut(
        .clk(clk),
        .rst_n(rst_n),
        .start_btn(start_btn),
        .response_btn(response_btn),
        .led(led),
        .seg(seg),
        .an(an)
    );
    
    // 50MHz时钟生成
    always #10 clk = ~clk;
    
    initial begin
        clk = 0; rst_n = 0; start_btn = 0; response_btn = 0;
        
        // 复位系统
        #100 rst_n = 1;
        
        #200 start_btn = 1;
        #1000000 start_btn = 0;  
     
        #25000000 response_btn = 1;
        #1000000 response_btn = 0;
        
     
        #10000000;
        
      //复位
        #100 rst_n = 0;
        #100 rst_n = 1;
     end
    
  
    
endmodule