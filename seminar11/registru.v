module registru (
    input clk_i   ,
    input rst_n_i ,
    input SH      ,
    input LD      ,

    output [3 : 0] stare;
);

always @(posedge clk_i or negedge rst_n_i) begin
    if      (~rst_n_i) state <= 0;
    else if (SH)       state <= {state[2 : 0], 1'b0} ;
end
    
endmodule