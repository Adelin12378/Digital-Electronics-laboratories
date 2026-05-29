module fib (
    input               clk     , // ceas (front pozitiv)
    input               rst_n   , // reset asincron activ 0
    input               ce      , // chip enable, activ 1
    input      [4  : 0] idx     , // index numar, in domeniul 0..20

    output reg [12 : 0] fib_out   // numarul lui Fibonacci
                                  // asociat indexului idx
);

integer         i   ;
reg [12 : 0]    a   ;
reg [12 : 0]    b   ;
reg [12 : 0]    out ;

always @(*) begin
    a = 'b0         ;
    b = 'b1         ;
    for ( i = 2; i <= idx; i = i + 1 ) begin
        out = a + b ;
        a   = b     ;
        b   = out   ;
    end
end

always @(posedge clk or negedge rst_n) begin
    if      ( !rst_n ) fib_out <= 'b0 ;
    else if ( ce ) begin
        if      ( idx == 0 ) fib_out <= 'b0 ;
        else if ( idx == 1 ) fib_out <= 'b1 ;
        else                 fib_out <= out ;
    end
end

endmodule // fib