`timescale 1ns/1ps

module testBench_bcd_7seg;

reg [3:0] bcd_in;
wire a_out, b_out, c_out, d_out, e_out, f_out, g_out;

bcd_7seg instantiere(
    .bcd(bcd_in),
    .a(a_out), .b(b_out), .c(c_out), .d(d_out), .e(e_out), .f(f_out), .g(g_out)
);

initial begin
    for (bcd_in = 0; bcd_in < 16; bcd_in = bcd_in + 1) begin
        #display("bcd_in = %b", bcd_in);
        #display("a = %b, b = %b, c = %b, d = %b, e = %b, f = %b, g = %b", a_out, b_out, c_out, d_out, e_out, f_out, g_out);
        #10;
    end
    $stop;
end

endmodule