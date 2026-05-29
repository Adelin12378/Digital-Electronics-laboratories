module Multiplu16 (
    input  [7:0] data_in,     // Numărul de intrare pe 8 biți
    output [7:0] out_lower,   // Cel mai mare multiplu <= data_in
    output [7:0] out_upper    // Cel mai mic multiplu >= data_in
);

    // 1. Calculăm out_lower prin mascarea ultimilor 4 biți (LSB)
    // Practic, facem data_in AND cu 11110000 (0xF0)
    assign out_lower = data_in & 8'hF0;

    // 2. Calculăm out_upper
    // Dacă numărul este deja divizibil cu 16, out_upper = out_lower (adică data_in)
    // Altfel, out_upper = out_lower + 16
    assign out_upper = (data_in[3:0] == 4'b0000) ? out_lower : (out_lower + 8'd16);

endmodule