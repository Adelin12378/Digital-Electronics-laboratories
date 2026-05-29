module ex62_1 (
    input              clk   ,
    input              rst_n ,
    input              a     ,

    output reg [7 : 0] prod9
);
    
always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) prod9 <= 0              ;
    else          prod9 <= ( a << 3 ) + a ;
end

endmodule