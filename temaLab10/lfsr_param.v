//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : lfsr_param
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

module lfsr_param #(
    parameter WIDTH   = 'd10 ,         // numarul de biti
    parameter POLYNOM = 'b00_1000_0001 // polinomul caracteristic
    // implicit X10+X7+1
)(
    input                      clk   , // ceas
    input                      rst_n , // reset asincron activ 0
    output reg [WIDTH - 1 : 0] data_o  // iesirea LFSR
);

integer i ;
reg     feedback ;

always @(posedge clk or negedge rst_n) begin
    if ( !rst_n ) data_o <= { { ( WIDTH - 1 ){ 1'b0 } }, 1'b1 } ;
    else          data_o <= { data_o[WIDTH - 2 : 0], feedback } ;
end

always @(*) begin
    feedback = 0 ;
    for (i = 0; i < WIDTH; i = i + 1)
        if (POLYNOM[i]) feedback = feedback ^ data_o[i];
end

endmodule // lfsr_param