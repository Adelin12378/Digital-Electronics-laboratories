module comparator_8bit(
    input [7:0]     a,
    input [7:0]     b,
    output reg      eq,
    output reg      gt,
    output reg      ls
);

wire [7:0] a_complement;
wire [7:0] b_complement;
assign a_complement = a[7] ? (~a + 1) : a;
assign b_complement = b[7] ? (~b + 1) : b;

always @ (*) begin
    eq = 0; gt = 0; ls = 0;

    if (a_complement == b_complement) begin
        eq = 1;
    end else if (a[7] != b[7]) begin
        if (a[7] == 0) begin
            gt = 1;
        end else begin
            ls = 1;
        end
    end else if (a[7] == 0 && b[7] == 0) begin
        if (a_complement > b_complement) begin
            gt = 1;
        end else begin
            ls = 1;
        end
    end else if (a[7] == 1 && b[7] == 1) begin
        if (a_complement > b_complement) begin
            ls = 1;
        end else begin
            gt = 1;
        end
    end
end

endmodule