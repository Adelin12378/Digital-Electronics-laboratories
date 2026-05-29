// Helper Full Adder Module
module full_adder (
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module pop_count_5 (
    input [4:0] in,
    output [2:0] count
);
    wire s1_0, c1_0, s1_1, c1_1;
    wire s2_0, c2_0;

    // Stage 1: Add bits 0,1,2 and 3,4
    full_adder fa1 (in[0], in[1], in[2], s1_0, c1_0);
    full_adder fa2 (in[3], in[4], 1'b0,   s1_1, c1_1);

    // Stage 2: Combine results (this requires manual logic or more FAs to sum the weights)
    // To keep it purely structural as requested, you continue chaining FAs 
    // based on bit weights (weight 1 and weight 2).
    wire final_s;
    full_adder fa_w1 (s1_0, s1_1, 1'b0, count[0], final_s); // Sum of LSBs
    full_adder fa_w2 (c1_0, c1_1, final_s, count[1], count[2]); // Sum of Carries
endmodule