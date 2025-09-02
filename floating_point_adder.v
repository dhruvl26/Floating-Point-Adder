`timescale 1ns / 1ps

module floating_point_adder
    ( 
      input [7 : 0] A, B,
      output [7 : 0] F
    );
    
    wire [3:0] Ex = A[3:0];
    wire [3:0] Ey = B[3:0];
    wire [3:0] Mx = A[7:4];
    wire [3:0] My = B[7:4];
    wire [3:0] Ez, Mz; //final mantissa and exponent
    
    wire [4:0] diff;
    wire z0, z1;
    wire [3:0] shift_value;
    wire [3:0] Mx1, My1, Ey1, Mx2, My2;
    wire [4:0] sum;
    
    // Substractor
    
    assign diff = Ex - Ey;
    
    assign z0 = diff[4];
    
    controlled_twos_complement c2c( .in(diff), .ctrl(z0), .out(shift_value));
    
    assign Mx1 = z0 ? Mx : My;
    assign My1 = z0 ? My : Mx;

    comb_right_shifter cr1(.in(Mx1), .shift(shift_value), .out(Mx2));
    //comb_right_shifter cr2(.in(My1), .shift(shift_value), .out(My2));
    
    assign sum = Mx2 + My1; 
    assign z1 = sum[4];
    
    controlled_right_shift crs1(.in(sum[3:0]), .ctrl(z1), .out(Mz));
    
    assign Ey1 = z0 ? Ey : Ex;
    
    controlled_incrementer ci1( .in(Ey1), .ctrl(z1), .out(Ez));
    
    assign F = {Mz, Ez};
      
endmodule