`timescale 1ms/1ps

module tb;
    
localparam CK_PER = 50 ;

reg clk, rst ;

wire puls    ;

initial begin
    clk = 1 ;
    forever #(CK_PER/2) clk = ~clk;
end

endmodule