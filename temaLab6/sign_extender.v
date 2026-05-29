module sign_extender #(
    parameter IN_WIDTH = 8,
    parameter OUT_WIDTH = 16
)(
    input  [IN_WIDTH-1:0]  in,
    output reg [OUT_WIDTH-1:0] out
);
    // Logic: Replicate the MSB (in[IN_WIDTH-1]) for the upper bits
    assign out = {{OUT_WIDTH-IN_WIDTH{in[IN_WIDTH-1]}}, in};
endmodule