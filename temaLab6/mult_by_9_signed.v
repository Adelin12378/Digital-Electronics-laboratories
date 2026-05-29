module mult_by_9_signed (
    input  signed [15:0] in,
    output signed [15:0] out,
    output reg           overflow
);
    wire signed [19:0] intermediate;
    
    assign intermediate = (in << 3) + in;
    assign out = intermediate[15:0];
    
    // Overflow occurs if the bits above index 15 are not all the same as the sign bit (index 15)
    assign overflow = (intermediate > 20'sd32767) || (intermediate < -20'sd32768);
endmodule