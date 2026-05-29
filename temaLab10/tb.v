`timescale 1ns/1ps
module tb;

localparam CLK_PERIOD_NS = 20 ;
localparam WIDTH         = 8  ;
localparam MODULO        = 17 ;

reg clk, rst, ce, ld, cu, cd ;
reg [WIDTH - 1 : 0] d        ;

reg_val #(
    .WIDTH ( WIDTH )
) reg_i (
    .clk     ( clk ) ,
    .rst_n   ( rst ) ,
    .load    ( ld  ) ,
    .data_in ( d   )
);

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

lfsr_4 lfsr_i (
    .clk     ( clk ) ,
    .rst_n   ( rst )
);

initial begin
    clk = 0                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

initial begin
    clk = 0              ;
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
    $stop                ;
end

endmodule