module automatFinit (
    input  clk_i,
    input  rst_n_i,
    input  a_i,
    
    output x_o
);
    
    reg [2 : 0] state;

    always @(posedge clk_i or negedge rst_n_i) begin
        if (!rst_n_i) begin
            state <= 3'b000;
        end else case (state)
            3'b000 : state <= 3'b001;
            3'b001 : state <= 3'b010;
            3'b010 : state <= 3'b011;
            3'b011 : state <= 3'b100;
            3'b100 : state <= a_i ? 3'b101 : 3'b000;
            3'b101 : state <= 3'b110;
            3'b110 : state <= 3'b000;
        endcase
    end

    assign x_o = (state == 3'b000);

endmodule