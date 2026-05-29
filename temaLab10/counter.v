//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : counter
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

module counter #(
    parameter WIDTH   = 8 ,                // latime, in numar de biti
    parameter MODULO  = 17                 // lungime ciclu de numarare
)(
    input                        clk     , // ceas, activ pe front crescator
    input                        rst_n   , // reset activ in zero
                    
    input                        ce      , // chip enable
    input                        ld      , // load
    input                        cu      , // count up
    input                        cd      , // cound down
    input       [WIDTH - 1 : 0]  data_in , // date de intrare
    output reg  [WIDTH - 1 : 0]  data_out  // date de iesire
);

// ce  ld cu cd | data_out+   functie
// -------------+----------------------
//  0   -  -  - | data_out    pastreaza starea (circuit neselectat)
//  1   1  -  - | data_in     presetare
//  1   0  1  - | data_out+1  numara in sens crescator MODULO
//  1   0  0  1 | data_out-1  numara in sens descrescator MODULO
//  1   0  0  0 | data_out    pastreaza starea

always @(posedge clk or negedge rst_n) begin
    if      (!rst_n) data_out <= 'b0                             ;
    else if (ce) begin
        if      (ld) data_out <= data_in          % MODULO       ;
        else if (cu) begin
            if (data_out >= MODULO - 1) data_out <= 'b0          ;
            else                        data_out <= data_out + 1 ;
        end
        else if (cd) begin
            if (data_out == 'b0) data_out <= MODULO   - 1        ;
            else                 data_out <= data_out - 'b1      ;
        end
    end
end

endmodule // counter