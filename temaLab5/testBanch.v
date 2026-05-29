`timescale 1ns/1ps
module testBench;

reg [7:0] a;
reg [7:0] b;
wire eq, gt, ls;
integer file;

comparator_8bit comparator_inst (
    .a(a),
    .b(b),
    .eq(eq),
    .gt(gt),
    .ls(ls)
);

initial begin
    $display("a \t    b \t      eq gt ls");

    file = $fopen("test_cases.txt", "r");
    
    if (file == 0) begin
        $display("oops, eroare");
        $stop;
    end

    while (!$feof(file)) begin
        $fscanf(file, "%d %d", a, b);
        #10;
        $display("%08b\t %08b\t %b  %b  %b", a, b, eq, gt, ls);
    end

    $fclose(file);
    $stop;
end

endmodule