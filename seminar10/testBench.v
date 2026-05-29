module testBench (
    input      clk,
    input      rst_n,
    
    output reg a
);
    initial begin
        a <= 1'bx; // initial stare necunoscuta
        @(negedge rst_n);
        a <= 1'b0; // reset asincron activat
        @(posedge rst_n);
        repeat (5) @(posedge clk);
        repeat(50) begin
            a <= $random;
            @(posedge clk);
        end
        $display ("%M %0t INFO: Final simulare.", $time);
        $stop;
    end
endmodule