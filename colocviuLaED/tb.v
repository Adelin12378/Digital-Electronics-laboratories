`timescale 1ns/1ps
module tb;

localparam CLK_PERIOD_NS = 20 ;

reg clk, rst, in;
wire out;

initial begin
    clk = 1                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

colocviu col_i (
    .clk     ( clk ) ,
    .rst_n   ( rst ) ,
    .dataIn  ( in  ) ,

    .dataOut ( out )
);

initial begin
    rst <= 0                 ;
    in  <= 0                 ;
    repeat(6) @(posedge clk) ;
    rst <= 1                 ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    repeat(3) @(posedge clk) ;
    in  <= 0                 ;
    repeat(3) @(posedge clk) ;
    in  <= 1                 ;
    repeat(2) @(posedge clk) ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    repeat(2) @(posedge clk) ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    @(posedge clk)           ;
    in  <= 1                 ;
    @(posedge clk)           ;
    in  <= 0                 ;
    repeat(6) @(posedge clk) ;
    in  <= 1                 ;
    repeat(6) @(posedge clk) ;
    in  <= 0                 ;
    repeat(3) @(posedge clk) ;
    $stop                    ;
end

endmodule