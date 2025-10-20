`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2025 10:27:31 PM
// Design Name: 
// Module Name: alu_8bit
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


module alu_8bit(
    input [7:0] a,
    input [7:0] b,
    input [2:0] op,   
    output reg [7:0] result,
    output reg zero
);
//    0add
//    1sub
//    2and
//    3or
//    4xor
    wire [7:0] sum, diff;
    wire cout1, cout2;

    rca_8bit adder1(.a(a), .b(b), .cin(1'b0), .sum(sum), .cout(cout1));
    rca_8bit adder2(.a(a), .b(~b), .cin(1'b1), .sum(diff), .cout(cout2));

    always @* begin
        case(op)
            3'b000: result = sum;
            3'b001: result = diff;
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            default: result = 8'b00000000;
        endcase

        if(result == 8'b00000000)
            zero = 1;
        else
            zero = 0;
    end

endmodule

