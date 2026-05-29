`timescale 1s/1ps //perioada de 1 secunda

module tb;
    reg clk      ;
    reg rst      ;
    reg button   ;

    wire red     ;
    wire yellow  ;
    wire green   ;

    wire masini  ;
    wire pietoni ;

    localparam real CLK_PER_NS = 1 ; //freq de 1Hz

    semafor semafor_i (
        .clk_i     (clk    ) ,
        .rst_n_i   (rst    ) ,
        .button_i  (button ) ,
        .red_o     (red    ) ,
        .yellow_o  (yellow ) ,
        .green_o   (green  ) ,
        .masini_o  (masini ) ,
        .pietoni_o (pietoni)
    );

    initial begin
        clk = 1                              ;
        forever #(CLK_PER_NS / 2) clk = ~clk ;
    end


    // initial begin
    //     rst        = 0 ;
    //     button     = 0 ;
    //     #10 rst    = 1 ;
    //     #10 button = 1 ; 
    //     #2  button = 0 ; 
    //     #60            ;
    //     #100           ;
    //     #5 button  = 1 ; 
    //     #1 button  = 0 ;
    //     #2 button  = 1 ; 
    //     #1 button  = 0 ;
    //     #2 button  = 1 ; 
    //     #1 button  = 0 ;
    //     #60            ;
    //     #150           ; 
    //     button     = 1 ;
    //     #2 button  = 0 ;
    //     $stop          ;
    // end

    initial begin //scenariul sugerat counterul merge peste maximul lui
        rst       = 0 ;
        button    = 0 ;
        #2 rst    = 1 ;
        #340          ;
        button    = 1 ;
        #2 button = 0 ;
        #100          ;
        $stop         ;
    end

endmodule