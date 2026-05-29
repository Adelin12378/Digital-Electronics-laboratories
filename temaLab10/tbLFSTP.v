//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : tbLFSRP
// Autor       : Adelin Olteanu
// Data        : May. 1, 2024
//------------------------------------------------------------------------------

`timescale 1ns/1ps
module tbLFSRP;

localparam CLK_PERIOD_NS = 20                 ;
localparam WIDTH1        = 'd10               ;
localparam POLYNOM1      = 10'b00_1000_0001   ;
localparam WIDTH2        = 'd5                ;
localparam POLYNOM2      = 5'b10110           ;
localparam WIDTH3        = 'd12               ;
localparam POLYNOM3      = 12'b1000_0010_1001 ;
localparam WIDTH4        = 'd7                ;
localparam POLYNOM4      = 7'b001_0011        ;

reg clk, rst                                  ;

wire [WIDTH1 - 1 : 0] d1                      ;
wire [WIDTH2 - 1 : 0] d2                      ;
wire [WIDTH3 - 1 : 0] d3                      ;
wire [WIDTH4 - 1 : 0] d4                      ;

lfsr_param #(
    .WIDTH   ( WIDTH1   ) ,
    .POLYNOM ( POLYNOM1 )
) lfsr_i1 (
    .clk    ( clk ) ,
    .rst_n  ( rst ) ,
    .data_o ( d1  )
);

lfsr_param #(
    .WIDTH   ( WIDTH2   ) ,
    .POLYNOM ( POLYNOM2 )
) lfsr_i2 (
    .clk    ( clk ) ,
    .rst_n  ( rst ) ,
    .data_o ( d2  )
);

lfsr_param #(
    .WIDTH   ( WIDTH3   ) ,
    .POLYNOM ( POLYNOM3 )
) lfsr_i3 (
    .clk    ( clk ) ,
    .rst_n  ( rst ) ,
    .data_o ( d3  )
);

lfsr_param #(
    .WIDTH   ( WIDTH4   ) ,
    .POLYNOM ( POLYNOM4 )
) lfsr_i4 (
    .clk    ( clk ) ,
    .rst_n  ( rst ) ,
    .data_o ( d4  )
);

initial begin
    clk = 0                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

initial begin
    rst = 1               ;
    #(CLK_PERIOD_NS)      ;
    rst = 0               ;
    #(CLK_PERIOD_NS)      ;
    rst = 1               ;
    #(CLK_PERIOD_NS * 5)  ;
    rst = 0               ;
    #(CLK_PERIOD_NS * 5)  ;
    rst = 1               ;
    #(CLK_PERIOD_NS * 25) ;
	$stop                 ;
end

endmodule