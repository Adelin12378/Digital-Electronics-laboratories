//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : tbCounter
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

`timescale 1ns/1ps
module tbCounter;

localparam CLK_PERIOD_NS = 20 ;
localparam WIDTH         = 8  ;
localparam MODULO        = 17 ;

reg clk, rst, ce, ld, cu, cd  ;
reg [WIDTH - 1 : 0] d         ;

counter #(
    .WIDTH  ( WIDTH  ) ,
    .MODULO ( MODULO )
) counter_i (
    .clk     ( clk ) ,
    .rst_n   ( rst ) ,
    .ce      ( ce  ) ,
    .ld      ( ld  ) ,
    .cu      ( cu  ) ,
    .cd      ( cd  ) ,
    .data_in ( d   )
);

initial begin
    clk = 0                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

// initial begin
//     rst = 0              ;
//     ce  = 0              ;
//     ld  = 0              ;
//     cu  = 0              ;
//     cd  = 0              ;
//     d   = 0              ;
//     repeat(2) @(posedge clk) ;
//     rst = 1              ;
//     d   = 16             ;
//     ce  = 1              ;
//     ld  = 1              ;
//     @(posedge clk)     ;
//     ld  = 0              ;
//     cu  = 1              ;
//     repeat(2) @(posedge clk) ;
//     cu  = 0              ;
//     cd  = 1              ;
//     repeat(2) @(posedge clk) ;
//     cd  = 0              ;
//     d   = 21             ;
//     ld  = 1              ;
//     @(posedge clk)     ;
//     ld  = 0              ;
//     @(posedge clk)     ;
//     rst = 0              ;
//     @(posedge clk)     ;
//     rst = 1              ;
//     ce  = 1              ;
//     cu  = 1              ;
//     cd  = 1              ;
//     repeat(2) @(posedge clk) ;
//     cu  = 0              ;
//     cd  = 0              ;
//     cu  = 1              ;
//     @(posedge clk) ;
//     ce  = 0              ;
//     repeat(2) @(posedge clk) ;
//     ce  = 1              ;    
//     repeat(2) @(posedge clk) ;
//     ce = 0 ;
//     repeat(5) @(posedge clk) ;
//     $stop                ;
// end

initial begin
    rst = 0              ;
    ce  = 0              ;
    ld  = 0              ;
    cu  = 0              ;
    cd  = 0              ;
    d   = 0              ;
    #(CLK_PERIOD_NS * 2) ;
    rst = 1              ;
    d   = 16             ;
    ce  = 1              ;
    ld  = 1              ;
    #(CLK_PERIOD_NS)     ;
    ld  = 0              ;
    cu  = 1              ;
    #(CLK_PERIOD_NS * 2) ;
    cu  = 0              ;
    cd  = 1              ;
    #(CLK_PERIOD_NS * 2) ;
    cd  = 0              ;
    d   = 21             ;
    ld  = 1              ;
    #(CLK_PERIOD_NS)     ;
    ld  = 0              ;
    #(CLK_PERIOD_NS)     ;
    rst = 0              ;
    #(CLK_PERIOD_NS)     ;
    rst = 1              ;
    ce  = 1              ;
    cu  = 1              ;
    cd  = 1              ;
    #(CLK_PERIOD_NS * 2) ;
    cu  = 0              ;
    cd  = 0              ;
    cu  = 1              ;
    #(CLK_PERIOD_NS)     ;
    ce  = 0              ;
    #(CLK_PERIOD_NS * 2) ;
    ce  = 1              ;    
    #(CLK_PERIOD_NS * 2) ;
    ce = 0               ;
    #(CLK_PERIOD_NS * 5) ;
    $stop                ;
end

endmodule