//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : circuit_ffs
// Autor       : Adelin Olteanu
// Data        : Mar. 15, 2025
//------------------------------------------------------------------------------
module dff (
    input          clk_i ,
    input          a_i   ,
    output         q_o
);

    reg q1, q2, q3, q4; 
    
    always @ (posedge clk_i) begin
        q1 <= a_i; 
    end

    always @(posedge clk_i) begin
        q2 <= a_i & ~q1;
    end

    always @(posedge clk_i) begin
        q3 <= q2;
    end

    always @(posedge clk_i) begin
        q4 <= q3;
    end

    assign q_o = q2 | q3 | q4;

endmodule