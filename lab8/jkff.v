module jkff (
    input      clk_i,
    input      rst_i,
    input      j_i,
    input      k_i,
    output reg q_o
);

always @(posedge clk_i or posedge rst_i) begin
    if (rst_i)
        q_o <= 0;
    else if (j_i != k_i)
        q_o <= j_i;
    else if (j_i && k_i)
        q_o <= !q_o;
end
    
endmodule