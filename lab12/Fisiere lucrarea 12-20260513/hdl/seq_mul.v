//---------------------------------------------------------------
// Proiect    : Electronica Digitala
//              Carte de invatatura
// Autor      : Dan NICULA 
// An         : 2025
//---------------------------------------------------------------
// Descriere  : Multiplicator secvential pe baza 
//              algoritmului de adunare repetata
//---------------------------------------------------------------

module seq_mul #(
parameter DW = 'd4 // Data width, numar de biti ai operanzilor 
)(
input                   clk       , // semnal de ceas, 
input                   rst_n     , // reset asincron activ 0
input                   req       , // cerere
output reg              ack       , // confirmare, puls activ 1
input      [DW+DW -1:0] req_data  , // {op1, op2}
output reg [2*DW  -1:0] ack_data    // rezultat
);

wire [DW - 1 : 0] op1                                                                                                  ;
wire [DW - 1 : 0] op2                                                                                                  ;
wire              start                                                                                                ;
wire              op1_eq_0                                                                                             ;
wire              op1_eq_1                                                                                             ;
wire              op2_eq_0                                                                                             ;
wire              op2_eq_1                                                                                             ;
wire              set                                                                                                  ;

reg  [DW - 1 : 0] iteration                                                                                            ;
reg               req_d                                                                                                ;
reg               ack_d                                                                                                ;

assign {op1, op2} = req_data                                                                                           ;
//nu conteaza unde il folosesc daca e reg sau wire conteaza unde ii dam date

assign start      = ( !req_d | ack_d ) & req                                                                           ;

assign set        = ( start & op2_eq_1 ) | ( start & ( op2_eq_0 | op1_eq_0 ) ) | ( !start & ( iteration == 1 ) & req ) ;

always @(posedge clk or negedge rst_n) begin // contor descrescator
    if      ( !rst_n ) iteration <= 0             ;
    else if ( start  ) iteration <= op2 - 1       ;
    else if ( req    ) iteration <= iteration - 1 ;
end

always @(posedge clk or negedge rst_n) begin // bistabil req
    if ( !rst_n ) req_d <= 0   ;
    else          req_d <= req ;
end

always @(posedge clk or negedge rst_n) begin // bistabil ack
    if ( !rst_n ) ack_d <= 0   ;
    else          ack_d <= ack ;
end

assign op1_eq_0 = ( op1 == 0 ) ;
assign op1_eq_1 = ( op1 == 1 ) ;
assign op2_eq_0 = ( op2 == 0 ) ;
assign op2_eq_1 = ( op2 == 1 ) ;

always @(posedge clk or negedge rst_n) begin // rsff pentru semnalul ack de iesire
    if      ( !rst_n ) ack <= 0 ;
    else if ( ack    ) ack <= 0 ;            // are prioritare reset pentru ca vrem sa primim un singur tact conform protocolului req-ack
    else if ( set    ) ack <= 1 ;
end

always @(posedge clk or negedge rst_n) begin // bistabil pentru iesirea datelor ack
    if      ( !rst_n                          ) ack_data <= 0                           ;
    else if ( start & ( op2_eq_0 | op1_eq_0 ) ) ack_data <= 0                           ;
    else if ( start                           ) ack_data <= {op1, iteration}            ;
    else if ( req                             ) ack_data <= ack_data + {op1, iteration} ;
end

endmodule // seq_mul