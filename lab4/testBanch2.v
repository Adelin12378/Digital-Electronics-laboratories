`timescale 1ns/1ps // unit de mas / precizie
module testBench;

reg [2 : 0] cnt; // sau se mai poate scrie integer cnt;
wire vot;

votMajoritar vot_inst(
    .v1_in  (cnt[0]),
    .v2_in  (cnt[1]),
    .v3_in  (cnt[2]),
    .vot_out()
);

initial begin
    for (cnt = 0; cnt < 7; cnt = cnt + 1)
        #10; // intarziere de 10 * timescale (se noteaza cu #)
    $stop; // diferit de $finish
    
end

endmodule