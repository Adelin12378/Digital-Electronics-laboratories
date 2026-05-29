module pulseGenerator #(
    parameter CLK_PER_MS = 100
) (
    input      clk   ,
    input      rst_n ,

    output reg pulse
);

localparam MODULO = 1000 / CLK_PER_MS ;

localparam WIDTH = $clog2(MODULO)     ;

reg [WIDTH - 1 : 0] count             ;

always @(posedge clk or negedge rst_n) begin
    if      ( !rst_n ) pulse <= 0 ;
    else if ( !count ) pulse <= 1 ;
    else               pulse <= 0 ;
end

always @(posedge clk or negedge rst_n) begin
    if      ( !rst_n              ) count <= 0         ;
    else if ( count == MODULO - 1 ) count <= 0         ;
    else                            count <= count + 1 ;
end
    
endmodule