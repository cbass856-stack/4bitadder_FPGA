`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Company: Student 
// Engineer: Sebastian Cardona
// 
// Create Date: 09/28/2025 06:12:52 PM
// Design Name: 4bit adder
// Module Name: four_bit_adder // Renamed to follow Verilog rules
// Project Name: 4bit adder
// Target Devices: Basys 3
// Tool Versions: 
// Description: 4 bit adder with LED outputs
// 
// Dependencies: 
// The fulladd module is a dependency.
// 
//////////////////////////////////////////////////////////////////////////////////
module four_bit_adder(sum, c_out, a, b ,c_in);
output [3:0] sum;
output c_out;
input [3:0] a; // Declare 'a' as a 4-bit input
input [3:0] b; // Declare 'b' as a 4-bit input
input c_in;
wire c1, c2, c3;

// Each module instance must have a unique name
fulladd fa0(sum[0], c1,    a[0], b[0], c_in);
fulladd fa1(sum[1], c2,    a[1], b[1], c1);
fulladd fa2(sum[2], c3,    a[2], b[2], c2);
fulladd fa3(sum[3], c_out, a[3], b[3], c3);

endmodule