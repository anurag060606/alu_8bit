`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2025 10:30:54 PM
// Design Name: 
// Module Name: alu_8bit_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module alu_8bit_tb;

    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] result;
    wire zero;
    
    
    alu_8bit uut(
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero(zero)
    );

    initial begin

        //add
        a = 8'b00001111; b = 8'b00000001; op = 3'b000; #10;

        //subtract
        a = 8'b00001111; b = 8'b00000001; op = 3'b001; #10;

        //binary and
        a = 8'b10101010; b = 8'b11001100; op = 3'b010; #10;

        //binary or
        a = 8'b10101010; b = 8'b11001100; op = 3'b011; #10;

        // xor
        a = 8'b10101010; b = 8'b11001100; op = 3'b100; #10;

        // flag
        a = 8'b00000000; b = 8'b00000000; op = 3'b000; #10;

        $finish;
    end

endmodule
