`timescale 1ns/1ps
module testBench;

localparam mux_N = 2;
localparam CLC_N = 2**mux_N + mux_N;
reg [CLC_N : 0] cnt;

initial begin
    for (cnt = 0; cnt < (2**CLC_N-1); cnt = cnt + 1)
        #10;
    $stop;    
end

mux2n_1 #(
    .N(mux_N)
) mux_inst (
    .d_in(cnt[CLC_N-1 : mux_N]),
    .sel_in(cnt[mux_N-1 : 0]),
    .d_out(),
);

endmodule