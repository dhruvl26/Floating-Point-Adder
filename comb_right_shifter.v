`timescale 1ns / 1ps

module comb_right_shifter (
    input  [3:0] in,         
    input  [3:0] shift,      
    output [3:0] out        
);

    reg [3:0] s;

    always @(*) 
    begin
        case (shift)
            4'b0000 : s = in;                       // no shift
            4'b0001 : s = {1'b0, in[3:1]};          // shift right by 1
            4'b0010 : s = {2'b00, in[3:2]};         // shift right by 2
            4'b0011 : s = {3'b000, in[3]};          // shift right by 3
            default: s = 4'b0000;              
        endcase
    end

    assign out = s;

endmodule
