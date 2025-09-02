`timescale 1ns / 1ps

module floating_tb();
     reg [7:0] A, B;
     wire [7:0] F;
     
     floating_point_adder dut(.A(A), .B(B), .F(F));
     
     initial 
     begin
     
     A = 8'b1000_0000;
     B = 8'b1011_0000;
     #10;
     
     A = 8'b0000_1111;
     B = 8'b1010_1101;
     #10;
     
     A = 8'b1011_0111;
     B = 8'b1001_0101;
     #10;
     
     A = 8'b1001_0101;
     B = 8'b1011_0111;   
     #10;
     
     A = 8'b1101_0101;
     B = 8'b1110_0111;   
     #10; 
     $finish;
     end
endmodule
