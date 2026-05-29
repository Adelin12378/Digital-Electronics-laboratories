module votMajoritar(
    input  v1_in,
    input  v2_in,
    input  v3_in,
    output vot_out
);

assign vot_out = (v1_in & v2_in) | (v1_in & v3_in) | (v2_in & v3_in);

endmodule

{a ,b, c, d, e, f, g} = 7`b