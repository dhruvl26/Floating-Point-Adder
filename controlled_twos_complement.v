`timescale 1ns / 1ps

module controlled_twos_complement
    ( 
      input [3:0] in,
      input ctrl,
      output [3:0] out
    );

    wire a1, a2, a3;
    
    assign a1 = ctrl & in[0];                
    assign a2 = ctrl & (in[1] | in[0]);      
    assign a3 = ctrl & (in[2] | in[1] | in[0]);

    assign out[0] = in[0];
    assign out[1] = in[1] ^ a1;
    assign out[2] = in[2] ^ a2;
    assign out[3] = in[3] ^ a3;

endmodule
