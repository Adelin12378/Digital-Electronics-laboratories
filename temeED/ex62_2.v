module ex62_2 (
    input              clk   ,
    input              rst_n ,
    input              a     ,

    output reg [7 : 0] prod12
);
    
always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) prod12 <= 0                       ;
    else          prod12 <= ( a << 3 ) + ( a << 2 ) ;
end

endmodule