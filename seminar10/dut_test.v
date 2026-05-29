module dut_test;
    
    wire clk, rst_n, a, out;
    reg [2 : 0] state;

    ck_rst_tb # (
        .CK_SEMIPERIOD ( 'd15 )
    ) ck_rst_tb_i (
        .clk   ( clk   ),
        .rst_n ( rst_n )
    );
    
    testBench testBench_i (
        .clk   ( clk   ),
        .rst_n ( rst_n ),
        .a     ( a     )
    );

    automatFinit automatFinit_i (
        .clk_i   ( clk   ),
        .rst_n_i ( rst_n ),
        .a_i     ( a     ),
        .x_o     ( out   )
    );

endmodule