module colocviu (
    input  clk    ,
    input  rst_n  ,
    input  dataIn ,

    output dataOut
);
    
reg  Q1, Q2, Q3 ;

wire D2, Q1_neg ;

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) Q1 <= 0      ;
    else          Q1 <= dataIn ;
end

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) Q2 <= 0  ;
    else          Q2 <= D2 ;
end

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) Q3 <= 0  ;
    else          Q3 <= Q2 ;
end

assign D2      = dataIn & (!Q1) ;

assign dataOut = Q2 | Q3        ;

assign Q1_neg  = ~Q1            ;

endmodule