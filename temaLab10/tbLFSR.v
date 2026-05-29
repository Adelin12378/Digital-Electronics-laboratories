//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : tbLFSR
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

`timescale 1ns/1ps
module tbLFSR;

localparam CLK_PERIOD_NS = 20 ;

reg clk, rst                  ;
wire [4 - 1 : 0] d            ;

lfsr_4 lfsr_i (
    .clk      ( clk ) ,
    .rst_n    ( rst ) ,
    .data_out ( d   )
);

initial begin
    clk = 0                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

initial begin
    rst = 1              ;
    #(CLK_PERIOD_NS)     ;
    rst = 0              ;
    #(CLK_PERIOD_NS)     ;
    rst = 1              ;
    #(CLK_PERIOD_NS * 5) ;
    rst = 0              ;
    #(CLK_PERIOD_NS * 5) ;
    rst = 1              ;
    #(CLK_PERIOD_NS * 5) ;
	$stop                ;
end

endmodule