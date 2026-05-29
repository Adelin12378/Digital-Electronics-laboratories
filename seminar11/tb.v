`timescale 1ns/1ps

module tb;
    
    localparam CLK_PERIOD_NS = 20;

    reg clk, rst, sens, en, activ10;
    reg [3 : 0] nr;

    numaratorSincorn numS_i (
        .clk_i       (clk    ) ,
        .rst_n_i     (rst    ) ,
        .sens_i      (sens   ) ,
        .en_i        (en     ) ,

        .q_o         (nr     ) ,
        .q_activ10_o (activ10)
    );

    initial begin
        clk = 1                               ;
        forever #(CLK_PERIOD_NS/2) clk = !clk ;
    end

    initial begin
        rst = 1 ;
        #150  ;
    end

    initial begin
        en = 1 ;
        #20    ;
        en = 0 ;
        #30    ;
        en = 1 ;
        #50    ;
        en = 0 ;
    end

    initial begin
        sens = 0 ;
        #40      ;
        sens = 1 ;
        #40      ;
        sens = 0 ;
        #40      ;
        sens = 1 ;
        #40      ;
    end
endmodule