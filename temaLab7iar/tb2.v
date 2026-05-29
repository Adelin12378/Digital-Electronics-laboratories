//------------------------------------------------------------------------------
// Universitatea Transilvania din Brasov
// Facultatea IESC
// Proiect     : Laborator ED
// Modul       : circuit_ffs
// Autor       : 
// Data        : Mar. 15, 2025
//------------------------------------------------------------------------------
`timescale 1ns/1ps

module tb2;

    localparam CLK_PERIOD_NS = 20;

    reg  clk, d1;
    wire q_out, q1, q2, q3, q4;

    assign q1 = dffex2_inst.q1;
    assign q2 = dffex2_inst.q2;
    assign q3 = dffex2_inst.q3;
    assign q4 = dffex2_inst.q4;

    dffex2 dffex2_inst (
        .clk_i ( clk    ),
        .a_i   ( d1     ),
        .q_o   ( q_out  )
    );

    initial begin
        clk = 1;
        forever #(CLK_PERIOD_NS/2) clk = !clk;
    end

    initial begin
        d1 = 1'b0;
        @(posedge clk);
        d1 <= 1'b1;
        @(posedge clk);
        d1 <= 1'b1;
        @(posedge clk);
        d1 <= 1'b0;
        repeat (5) @(posedge clk);
        d1 <= 1'b1;
        repeat (3) @(posedge clk);
        d1 <= 1'b0;
        repeat (7) @(posedge clk);
        $stop;
    end
    
endmodule