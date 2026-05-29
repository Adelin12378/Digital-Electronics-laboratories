`timescale 1ns / 1ps

module ex63_1_tb;

    reg  [3:0] a   ;
    reg  [3:0] b   ;
    reg  [2:0] s   ;

    wire [3:0] rez ;
    wire       co  ;

    ex63_1 ex63_1_i (
        .a  (a)   ,
        .b  (b)   ,
        .s  (s)   ,
        .rez(rez) ,
        .co (co)
    );

    integer i ;

    initial begin
        a = 13 ;
        b = 5  ;
        for ( i = 0; i < 8; i = i + 1 ) begin
            s = i ;
            #10   ;
        end
        $stop  ;
    end

endmodule