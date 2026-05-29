module ex62_3 (
    input              clk      ,
    input              rst_n    ,
    input      [7 : 0] a        ,
    input              verifPar ,

    output reg [7 : 0] paritate
);
    
always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) paritate <= 0                 ;
    else          paritate <= ( ^a ) ^ verifPar ;
end

endmodule