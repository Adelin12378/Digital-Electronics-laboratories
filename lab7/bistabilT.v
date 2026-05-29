module bistabilT (
    input      t,
    input      clk,
    input      rst_n,
    output reg q
);

reg v = 0;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        q <= 1'b0;
    else if (t)
        q <= !q;
end
    
endmodule