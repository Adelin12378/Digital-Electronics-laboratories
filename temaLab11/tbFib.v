`timescale 1ns/1ps
module tbFib;

localparam CLK_PERIOD_NS = 20 ;

reg clk, rst, ce              ;
reg  [5  - 1 : 0] in          ;
// reg  [13 - 1 : 0] out         ;

fib fib_i (
    .clk      ( clk ) ,
    .rst_n    ( rst ) ,
    .ce       ( ce  ) ,
    .idx      ( in  )
);

initial begin
    clk = 0                               ;
    forever #(CLK_PERIOD_NS/2) clk = !clk ;
end

initial begin
    rst = 1                  ;
    ce  = 1                  ;
    #(CLK_PERIOD_NS)         ;
    rst = 0                  ;
    in  = 10                 ;
    #(CLK_PERIOD_NS * 2)     ;
    in  = 1                  ;
    #(CLK_PERIOD_NS * 2)     ;
    in  = 0                  ;
    #(CLK_PERIOD_NS * 2)     ;
    in  = 2                  ;
    #(CLK_PERIOD_NS * 2)     ;
    in  = 16                 ;
    #(CLK_PERIOD_NS * 2)     ;
	$stop                    ;
end

endmodule