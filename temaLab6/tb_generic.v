module tb_generic();
    reg [15:0] test_in;
    wire [31:0] test_out;
    wire ovf;

    // Instantiate your module here
    mult_by_9_signed uut (.in(test_in[15:0]), .out(test_out[15:0]), .overflow(ovf));

    initial begin
        $monitor("In: %d | Out: %d | OVF: %b", $signed(test_in), $signed(test_out[15:0]), ovf);
        
        test_in = 10; #10;
        test_in = -5; #10;
        test_in = 5000; #10; // Should overflow if mult by 9
        test_in = -10000; #10;
        
        $finish;
    end
endmodule