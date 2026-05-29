`timescale 1ns/1ps
module tb;




j, k, clk, rst, q;

jkff ff_inst (
    .j_i   (j  ),
    .k_i   (k  ),
    .clk_i (clk),
    .rst_i (rst),
    q_o    (q  )
);

initial begin
    clk = 0;
    forever     #(CLK_PERIOD_NS/2) clk = !clk;
end
    


endmodule