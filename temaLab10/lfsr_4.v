//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : lfsr_4
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

module lfsr_4(
input                    clk     , // ceas, activ pe front crescator
input                    rst_n   , // reset activ in zero
                      
output reg  [4  - 1 : 0] data_out  // date de iesire
);

// polinom X^4 + X^3 + 1

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) data_out <= 4'b0001                                    ;
    else        data_out <= {data_out[2:0], data_out[3] ^ data_out[0]} ;
end

endmodule // lfsr_4