module colocviu (
    input      clk   ,
    input      rst_n ,
    input      A     ,

    output reg Q4
);

reg Q1, Q2, Q3      ;

wire D2, D4         ;

assign D2 = Q1 & A  ;
assign D4 = Q2 | Q3 ;

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) Q1 <= 0 ;
    else          Q1 <= A ;
end

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) Q2 <= 0  ;
    else          Q2 <= D2 ;
end

always @(posedge clk or negedge rst_n) begin
    if      ( !rst_n ) Q3 <= 0   ;
    else if ( A      ) Q3 <= !Q3 ;
end

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) Q4 <= 0  ;
    else          Q4 <= D4 ;
end

endmodule