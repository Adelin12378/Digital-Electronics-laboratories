module ex63_1 (
    input      [3 : 0] a  ,
    input      [3 : 0] b  ,
    input      [2 : 0] s  ,

    output reg [3 : 0] rez ,
    output reg         co
);
    
always @(*) begin
    case ( s )
        0 : begin
            rez = 0           ;
            co  = 0           ;
        end
        1 : begin
            rez = b - a       ;
            co = (b < a)      ;
        end
        2 : begin
            rez = a - b       ;
            co = (a < b)      ;
        end
        3 : begin
            {co, rez} = a + b ;
        end
        4 : begin
            rez = a ^ b       ;
            co  = 0           ;

        end
        5 : begin
            rez = a & b       ;
            co  = 0           ;

        end
        6 : begin
            rez = a | b       ;
            co  = 0           ;

        end
        7 : begin
            rez = a           ;
            co  = 0           ;
        end
        default : begin
            rez = 0           ;
            co  = 0           ;
        end
    endcase
end

endmodule