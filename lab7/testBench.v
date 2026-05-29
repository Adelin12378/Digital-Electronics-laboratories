`timescale 1ns/1ps

module testBench;

localparam CLK_PR_NS = 10;

reg clk, rst_n;
reg d, en;

initial begin
    clk = 0;
    forever begin
        #(CLK_PR_NS / 2) clk = ~clk;
    end
end

initial begin
    rst_n = 1;
    #15 rst_n = 0;
    @ (posedge clk);
    rst_n = 1;
end

initial begin
    d = 1'bx;
    en = 0;
    @ (posedge clk);
    d = 0;
    en = 1;
    @ (posedge clk);
    d = 1;
    @ (posedge clk);
    en = 0;
    repeat (4) @ (posedge clk);
    d = 0;
    @ (posedge clk);
    d = 1;
    $stop;
end

endmodule