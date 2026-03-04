`timescale 1ns / 1ps

module lock_tb;
    reg clk;
    reg rst;
    reg in;
    wire unlock;
    
    lock uut (
        .clk(clk),
        .rst(rst),
        .in(in),
        .unlock(unlock)
    );
    
    always #5 clk = ~clk;
    
    task send_digit;
        input [3:0] digit_in;
        begin
            @(negedge clk) in = digit_in[3];
            @(negedge clk) in = digit_in[2];
            @(negedge clk) in = digit_in[1];
            @(negedge clk) in = digit_in[0];
        end
    endtask
    
    initial begin
        clk = 0;
        rst = 1;
        in = 0;
        
        $dumpfile("lock_wave.vcd");
        $dumpvars(0, lock_tb);
        $dumpvars(0, uut);
      
        #20 rst = 0;
        @(posedge clk);
        #1;
       
        // ²âÊÔ 1: ÕıÈ·ÃÜÂë 2894#
        send_digit(4'd2);
        send_digit(4'd8);
        send_digit(4'd9);
        send_digit(4'd4);
        send_digit(4'b1010); 
        #100;
        
        // ²âÊÔ 2: ´íÎóÃÜÂë 1235#
        send_digit(4'd1);
        send_digit(4'd2);
        send_digit(4'd3);
        send_digit(4'd5);
        send_digit(4'b1010); 
        #100;

        // ²âÊÔ 3: ¹ı¶ÌÃÜÂë 12#
        send_digit(4'd1);
        send_digit(4'd2);
        send_digit(4'b1010); 
        #100;
        
        // ²âÊÔ 4: Ë³Ğò´íÎó 8942#
        send_digit(4'd8);
        send_digit(4'd9);
        send_digit(4'd4);
        send_digit(4'd2);
        send_digit(4'b1010); 
        #100;
        
        // ²âÊÔ 5: ²¿·ÖÕıÈ· 2895#
        send_digit(4'd2);
        send_digit(4'd8);
        send_digit(4'd9);
        send_digit(4'd5);
        send_digit(4'b1010); 
        #100;
        
        // ²âÊÔ 6: È«ÊÇ´íÎó 0000#
        send_digit(4'd0);
        send_digit(4'd0);
        send_digit(4'd0);
        send_digit(4'd0);
        send_digit(4'b1010); 
        #100;
        
        // ²âÊÔ 7: ÔÙ´ÎÕıÈ·ÃÜÂë 2894#
        send_digit(4'd2);
        send_digit(4'd8);
        send_digit(4'd9);
        send_digit(4'd4);
        send_digit(4'b1010); 
        #100;
        
        $finish;
    end
endmodule