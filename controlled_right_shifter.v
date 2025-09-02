`timescale 1ns / 1ps

module controlled_right_shift
    ( 
      input [3 : 0] in,
      input ctrl,
      output [3 : 0] out
    );
    
    assign out = ctrl ? (in >> 1) : in;
    
endmodule
