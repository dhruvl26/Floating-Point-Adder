`timescale 1ns / 1ps

module controlled_incrementer
    ( 
      input [3:0] in,
      input ctrl,   
      output [3:0] out
    );
    
    wire c0, c1, c2, c3;

    assign c0 = ctrl & in[0];                     
    assign c1 = ctrl & in[1] & in[0];             
    assign c2 = ctrl & in[2] & in[1] & in[0];     
    assign c3 = ctrl & in[3] & in[2] & in[1] & in[0]; 

    assign out[0] = in[0] ^ ctrl;   
    assign out[1] = in[1] ^ c0;
    assign out[2] = in[2] ^ c1;
    assign out[3] = in[3] ^ c2;

endmodule
