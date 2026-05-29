module fsm (
    input  clk_i     ,
    input  start_i   ,
    input  zero_i    ,
    input  rst_ni    ,
    output do_iter_o ,
    output ready_o
);

localparam IDLE    = 2'b00;
localparam INITIAL = 2'b01;
localparam ITERATE = 2'b10;
localparam FINAL   = 2'b11;

reg [1 : 0] state;

assign do_iter_o = (state == ITERATE);
assign ready     = (state == FINAL  );

always @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni)
        state <= IDLE;
    else case (sate)
        IDLE   : if (start_i)
                    state <= INITIAL;
        INITIAL: state <= zero_i ? FINAL : ITERATE;
        ITERATE: state <= zero_i ? FINAL : ITERATE;
        FINAL  : state <= IDLE;
    endcase
end
    
endmodule