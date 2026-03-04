module adder_top(
    input [7:0] a,
    input [7:0] b,
    input cin,
    output [7:0] s,
    output cout
);
    
    // 生成信号 G_i = A_i & B_i
    wire [7:0] G;
    assign G[0] = a[0] & b[0];
    assign G[1] = a[1] & b[1];
    assign G[2] = a[2] & b[2];
    assign G[3] = a[3] & b[3];
    assign G[4] = a[4] & b[4];
    assign G[5] = a[5] & b[5];
    assign G[6] = a[6] & b[6];
    assign G[7] = a[7] & b[7];
    
    // 传播信号 P_i = A_i | B_i
    wire [7:0] P;
    assign P[0] = a[0] | b[0];
    assign P[1] = a[1] | b[1];
    assign P[2] = a[2] | b[2];
    assign P[3] = a[3] | b[3];
    assign P[4] = a[4] | b[4];
    assign P[5] = a[5] | b[5];
    assign P[6] = a[6] | b[6];
    assign P[7] = a[7] | b[7];
    
    // 进位计算 C_i = G_i | (P_i & C_{i-1})
    wire [7:0] C;
    assign C[0] = G[0] | (P[0] & cin);
    assign C[1] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & cin);
    assign C[2] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & cin);
    assign C[3] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | 
                  (P[3] & P[2] & P[1] & P[0] & cin);
    assign C[4] = G[4] | (P[4] & G[3]) | (P[4] & P[3] & G[2]) | (P[4] & P[3] & P[2] & G[1]) | 
                  (P[4] & P[3] & P[2] & P[1] & G[0]) | (P[4] & P[3] & P[2] & P[1] & P[0] & cin);
    assign C[5] = G[5] | (P[5] & G[4]) | (P[5] & P[4] & G[3]) | (P[5] & P[4] & P[3] & G[2]) | 
                  (P[5] & P[4] & P[3] & P[2] & G[1]) | (P[5] & P[4] & P[3] & P[2] & P[1] & G[0]) | 
                  (P[5] & P[4] & P[3] & P[2] & P[1] & P[0] & cin);
    assign C[6] = G[6] | (P[6] & G[5]) | (P[6] & P[5] & G[4]) | (P[6] & P[5] & P[4] & G[3]) | 
                  (P[6] & P[5] & P[4] & P[3] & G[2]) | (P[6] & P[5] & P[4] & P[3] & P[2] & G[1]) | 
                  (P[6] & P[5] & P[4] & P[3] & P[2] & P[1] & G[0]) | 
                  (P[6] & P[5] & P[4] & P[3] & P[2] & P[1] & P[0] & cin);
    assign C[7] = G[7] | (P[7] & G[6]) | (P[7] & P[6] & G[5]) | (P[7] & P[6] & P[5] & G[4]) | 
                  (P[7] & P[6] & P[5] & P[4] & G[3]) | (P[7] & P[6] & P[5] & P[4] & P[3] & G[2]) | 
                  (P[7] & P[6] & P[5] & P[4] & P[3] & P[2] & G[1]) | 
                  (P[7] & P[6] & P[5] & P[4] & P[3] & P[2] & P[1] & G[0]) | 
                  (P[7] & P[6] & P[5] & P[4] & P[3] & P[2] & P[1] & P[0] & cin);
    
    // 和计算 S_i = A_i ^ B_i ^ C_{i-1}
    assign s[0] = a[0] ^ b[0] ^ cin;
    assign s[1] = a[1] ^ b[1] ^ C[0];
    assign s[2] = a[2] ^ b[2] ^ C[1];
    assign s[3] = a[3] ^ b[3] ^ C[2];
    assign s[4] = a[4] ^ b[4] ^ C[3];
    assign s[5] = a[5] ^ b[5] ^ C[4];
    assign s[6] = a[6] ^ b[6] ^ C[5];
    assign s[7] = a[7] ^ b[7] ^ C[6];
    
    assign cout = C[7];

endmodule