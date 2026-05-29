module semafor (
    input      clk_i    ,      
    input      rst_n_i  ,        
    input      button_i ,
    
    output reg red_o    , //bloc always => reg
    output reg yellow_o , //bloc always => reg
    output reg green_o  , //bloc always => reg

    output     masini_o ,
    output     pietoni_o
);

    localparam RED_ST    = 2'b00 ;
    localparam GREEN_ST  = 2'b01 ;
    localparam YELLOW_ST = 2'b10 ;

    reg [1:0]  state   ; //3 stari => 2 biti
    reg [7:0]  count   ; //am marit couterul la 8 biti ca sa pot numara pana la 130
    reg        ovf     ;
    reg        pressed ;

    assign pietoni_o = ( state == RED_ST ) ;
    assign masini_o  = ~pietoni_o          ;

    always @(posedge clk_i or negedge rst_n_i) begin //pentru semnalu state
        if ( !rst_n_i )                                  state <= RED_ST    ;
        else begin
            case ( state )
                RED_ST:    if ( count == 30    ) state <= GREEN_ST  ;
                GREEN_ST:  if ( ovf && pressed ) state <= YELLOW_ST ;
                YELLOW_ST: if ( count == 5     ) state <= RED_ST    ;
                default:                         state <= RED_ST    ;
            endcase
        end
    end

    always @(posedge clk_i or negedge rst_n_i) begin //pentru semnalu count
        if ( !rst_n_i )                             count <= 0         ;
        else begin
            case ( state )
                RED_ST: begin
                    if ( count == 30              ) count <= 0         ;
                    else                            count <= count + 1 ;
                end
                GREEN_ST: begin
                    if      ( ovf && pressed      ) count <= 0         ;
                    else if ( count == 60 && !ovf ) count <= 0         ;
                    else                            count <= count + 1 ;
                end
                YELLOW_ST: begin
                    if ( count == 5               ) count <= 0         ;
                    else                            count <= count + 1 ;
                end
                default:                            count <= 0         ;
            endcase
        end
    end

    always @(posedge clk_i or negedge rst_n_i) begin //pentru semnalu pressed
        if ( !rst_n_i )                      pressed <= 0 ;
        else begin
            case ( state )
                RED_ST:   if ( count == 30 ) pressed <= 0 ;
                GREEN_ST: if ( button_i    ) pressed <= 1 ;
            endcase
        end
    end

    always @(posedge clk_i or negedge rst_n_i) begin //pentru semnalul de overflow
        if      ( !rst_n_i   )                       ovf <= 0 ;
        else if ( state == GREEN_ST && count >= 60 ) ovf <= 1 ;
        else if ( state != GREEN_ST                ) ovf <= 0 ;
    end

    always @(*) begin
        red_o    = ( state == RED_ST    ) ;
        green_o  = ( state == GREEN_ST  ) ;
        yellow_o = ( state == YELLOW_ST ) ;
    end
endmodule
