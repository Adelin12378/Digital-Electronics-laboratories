module mult_by_5 (
    input [7:0] in,
    output reg [10:0] out // Output needs more bits to prevent overflow
);
    // x * 4 is a shift left by 2 bits
    assign out = (in << 2) + in; 
endmodule