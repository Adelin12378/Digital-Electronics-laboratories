module numaratorSincron (
    input              clk_i   ,
    input              rst_n_i ,
    input              sens_i  ,
    input              en_i    ,

    output reg [3 : 0] q_o,
    output reg         q_activ10_o
);

// always @(posedge clk_i or negedge rst_n_i) begin
//     if (~rst_n_i)         q_o <= 3       ;
//     else if (q_o != 14) q_o <= q_o + 1   ;
//     else                  q_o <= 'b3     ;
// end
    
always @(posedge clk_i or negedge rst_n_i) begin
    if (~rst_n_i)         q_o <= 3;
    else if (en_i) begin
        if      (sens_i && (q_o == 3))   q_o <= 14                         ;
        else if (~sens_i && (q_o == 14)) q_o <= 3                          ;
        else                             q_o <= sens_i ? q_o - 1 : q_o + 1 ;
    end
end

assign q_activ10_o = (q_o == 10);

endmodule