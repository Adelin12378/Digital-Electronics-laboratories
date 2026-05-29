module bistabil8 (
    input            d,
    input      [7:0] clk,
    output reg [7:0] q
);

always @ (posedge clk) begin
    q <= d;
end
    
endmodule