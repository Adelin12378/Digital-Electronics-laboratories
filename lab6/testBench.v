`timescale 1ns / 1ps

module tb_Multiplu16;

    // Semnale pentru conectarea la modul
    reg  [7:0] data_in;
    wire [7:0] out_lower;
    wire [7:0] out_upper;

    // Instanțierea modulului (Unit Under Test - UUT)
    Multiplu16 uut (
        .data_in(data_in),
        .out_lower(out_lower),
        .out_upper(out_upper)
    );

    // Procesul de testare
    initial begin
        // Afișăm capul de tabel în consolă
        $display("Timpul\tIn (dec)\tLower (dec)\tUpper (dec)");
        $display("----------------------------------------------");

        // Cazul 1: Număr care nu este multiplu (ex: 35)
        data_in = 8'd35; 
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        // Cazul 2: Număr care ESTE deja multiplu (ex: 64)
        data_in = 8'd64; 
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        // Cazul 3: Număr mic (ex: 7)
        data_in = 8'd7; 
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        // Cazul 4: Valoarea maximă (255)
        data_in = 8'd255; 
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        // Cazul 5: Zero
        data_in = 8'd0; 
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        // Test 6 (Lângă zero)
        data_in = 8'd1;
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        data_in = 8'd15;
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);
        
        data_in = 8'd16;
        #10;
        $display("%0t\t%d\t\t%d\t\t%d", $time, data_in, out_lower, out_upper);

        $finish; // Oprește simularea
    end
      
endmodule