module mult_by_9 (
    input [7:0] in,
    output reg [11:0] out
);
    // x * 8 is a shift left by 3 bits
    assign out = (in << 3) + in;
endmodule