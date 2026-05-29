module mux2_1(
    input  d0_in,
    input  d1_in,
    input  sel_in,
    output d_out
);

assign d_out = sel_in ? d1_in : d0_in;

endmodule

module mux4_1 (
    input         d0_in,
    input         d1_in,
    input         d2_in,
    input         d3_in,
    input [1 : 0] sel_in,
    output reg    d_out
);

always @ (*) begin
    d_out = 0;
    case (sel_in)
        0: d_out = d0_in;
        1: d_out = d1_in;
        2: d_out = d2_in;
        3: d_out = d3_in;
    endcase
end
    
endmodule

module mux2n_1 # (
    parameter N = 2

) (
    input [2**N-1 : 0] d_in,
    input [N-1 : 0]    sel_in,
    output             d_out,
);

assign d_out = d_in[sel_in];

endmodule