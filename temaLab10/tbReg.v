//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : tbReg
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

`timescale 1ns/1ps
module tbReg;

localparam CLK_PERIOD_NS = 20 ;
localparam WIDTH         = 8  ;

reg clk, rst, ld              ;
reg [WIDTH - 1 : 0] d         ;

reg_val #(
    .WIDTH ( WIDTH )
) reg_i (
    .clk     ( clk ) ,
    .rst_n   ( rst ) ,
    .load    ( ld  ) ,
    .data_in ( d   )
);

initial begin
    clk = 0                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

initial begin
    rst = 1              ;
    ld  = 0              ;
    d   = 21             ;
    #(CLK_PERIOD_NS)     ;
    rst = 0              ;
    #(CLK_PERIOD_NS)     ;
    rst = 1              ;
    #(CLK_PERIOD_NS)     ;
    d   = 8              ;
    ld  = 1              ;
    #(CLK_PERIOD_NS)     ;
    ld  = 0              ;
    d   = 8              ;
    #(CLK_PERIOD_NS * 2) ;
    d   = 10             ;
    ld  = 1              ;
    #(CLK_PERIOD_NS)     ;
    d   = (1 << WIDTH)   ;
    #(CLK_PERIOD_NS * 3) ;
    ld  = 0              ;
    #(CLK_PERIOD_NS)     ;
    rst = 0              ;
    #(CLK_PERIOD_NS)     ;
    $stop                ;
end

endmodule