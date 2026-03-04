module proc_fsm (
    input  wire        clk,        
    input  wire        rst,        
    input  wire        w,          
    input  wire [1:0]  F,          
    input  wire [1:0]  Rx,         
    input  wire [1:0]  Ry,         
    output reg         Done,       
    output reg [3:0]   Rin,        
    output reg [3:0]   Rout,       
    output reg         Ain,        
    output reg         Gin,        
    output reg         Gout,       
    output reg         addsub,     
    output reg         externx     
);

    parameter IDLE  = 5'd0,    
              LOAD1 = 5'd1,    
              LOAD2 = 5'd2,    
              MOVE1 = 5'd3,    
              MOVE2 = 5'd4,    
              ADD1  = 5'd5,    
              ADD2  = 5'd6,    
              ADD3  = 5'd7,    
              ADD4  = 5'd8,    
              ADD5  = 5'd9,    
              ADD6  = 5'd10,   
              SUB1  = 5'd11,   
              SUB2  = 5'd12,   
              SUB3  = 5'd13,   
              SUB4  = 5'd14,   
              SUB5  = 5'd15,   
              SUB6  = 5'd16;   

    reg [4:0] current_state;  
    reg [4:0] next_state;     

    always @(posedge clk) begin  
        if (rst)
            current_state <= IDLE;  
        else
            current_state <= next_state;  
    end

    always @(*) begin
        Done    = 1'b0;
        Rin     = 4'b0000;
        Rout    = 4'b0000;
        Ain     = 1'b0;
        Gin     = 1'b0;
        Gout    = 1'b0;
        addsub  = 1'b0;
        externx = 1'b0;
        next_state = current_state;  

        case (current_state)
            IDLE: begin
                if (w) begin  
                    case (F)
                        2'b00: begin // Load
                            next_state = LOAD1;
                            externx = 1'b1;  
                        end
                        2'b01: begin // Move
                            next_state = MOVE1;
                            case(Ry)
                                2'b00: Rout[0] = 1'b1;
                                2'b01: Rout[1] = 1'b1;
                                2'b10: Rout[2] = 1'b1;
                                2'b11: Rout[3] = 1'b1;
                            endcase
                        end
                        2'b10: begin // Add
                            next_state = ADD1;
                            case(Rx)
                                2'b00: Rout[0] = 1'b1;
                                2'b01: Rout[1] = 1'b1;
                                2'b10: Rout[2] = 1'b1;
                                2'b11: Rout[3] = 1'b1;
                            endcase
                        end
                        2'b11: begin // Sub
                            next_state = SUB1;
                            case(Rx)
                                2'b00: Rout[0] = 1'b1;
                                2'b01: Rout[1] = 1'b1;
                                2'b10: Rout[2] = 1'b1;
                                2'b11: Rout[3] = 1'b1;
                            endcase
                        end
                        default: next_state = IDLE;
                    endcase
                end else begin
                    next_state = IDLE;
                end
            end

            LOAD1: begin 
                next_state = LOAD2;
                case(Rx)
                    2'b00: Rin[0] = 1'b1;
                    2'b01: Rin[1] = 1'b1;
                    2'b10: Rin[2] = 1'b1;
                    2'b11: Rin[3] = 1'b1;
                endcase
                externx = 1'b0;
            end
            LOAD2: begin 
                Done = 1'b1;
                next_state = IDLE;
            end

            MOVE1: begin 
                next_state = MOVE2;
                case(Rx)
                    2'b00: Rin[0] = 1'b1;
                    2'b01: Rin[1] = 1'b1;
                    2'b10: Rin[2] = 1'b1;
                    2'b11: Rin[3] = 1'b1;
                endcase
                Rout = 4'b0000;
            end
            MOVE2: begin 
                Done = 1'b1;
                next_state = IDLE;
            end

            ADD1: begin 
                next_state = ADD2;
                Ain = 1'b1; 
                Rout = 4'b0000;
            end
            ADD2: begin 
                next_state = ADD3;
                case(Ry)
                    2'b00: Rout[0] = 1'b1;
                    2'b01: Rout[1] = 1'b1;
                    2'b10: Rout[2] = 1'b1;
                    2'b11: Rout[3] = 1'b1;
                endcase
                Ain = 1'b0;
            end
            ADD3: begin 
                next_state = ADD4;
                addsub = 1'b1; 
                Gin = 1'b1;   
                Rout = 4'b0000;
            end
            ADD4: begin 
                next_state = ADD5;
                Gout = 1'b1;  
                Gin = 1'b0;
            end
            ADD5: begin 
                next_state = ADD6;
                case(Rx)
                    2'b00: Rin[0] = 1'b1;
                    2'b01: Rin[1] = 1'b1;
                    2'b10: Rin[2] = 1'b1;
                    2'b11: Rin[3] = 1'b1;
                endcase
                Gout = 1'b0;
            end
            ADD6: begin 
                Done = 1'b1;  
                next_state = IDLE;
            end

            SUB1: begin 
                next_state = SUB2;
                Ain = 1'b1; 
                Rout = 4'b0000;
            end
            SUB2: begin 
                next_state = SUB3;
                case(Ry)
                    2'b00: Rout[0] = 1'b1;
                    2'b01: Rout[1] = 1'b1;
                    2'b10: Rout[2] = 1'b1;
                    2'b11: Rout[3] = 1'b1;
                endcase
                Ain = 1'b0;
            end
            SUB3: begin 
                next_state = SUB4;
                addsub = 1'b0; 
                Gin = 1'b1;   
                Rout = 4'b0000;
            end
            SUB4: begin 
                next_state = SUB5;
                Gout = 1'b1;  
                Gin = 1'b0;
            end
            SUB5: begin 
                next_state = SUB6;
                case(Rx)
                    2'b00: Rin[0] = 1'b1;
                    2'b01: Rin[1] = 1'b1;
                    2'b10: Rin[2] = 1'b1;
                    2'b11: Rin[3] = 1'b1;
                endcase
                Gout = 1'b0;
            end
            SUB6: begin 
                Done = 1'b1;  
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

endmodule