`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.09.2025 04:08:46
// Design Name: 
// Module Name: alu_16bit__tb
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


`timescale 1ns/1ps

module alu_16bit_tb;

    reg  [15:0] a;
    reg  [15:0] b;
    reg  [3:0]  alu_op;
    wire [15:0] result;
    wire        carry_out;
    wire        zero_flag;

    alu_16bit dut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(result),
        .carry_out(carry_out),
        .zero_flag(zero_flag)
    );

    initial begin
        $monitor("Time=%0t | Op=%b | A=%h | B=%h | Result=%h | Cout=%b | Zero=%b", 
                 $time, alu_op, a, b, result, carry_out, zero_flag);

        // ADD with carry
        a = 16'hFFFF; b = 16'h0001; alu_op = 4'b0000; #10;

        // SUB
        a = 16'h0010; b = 16'h0005; alu_op = 4'b0001; #10;

        // AND
        a = 16'hFF00; b = 16'h0FF0; alu_op = 4'b0010; #10;

        // OR
        a = 16'hAA00; b = 16'h0055; alu_op = 4'b0011; #10;

        // XOR
        a = 16'hAAAA; b = 16'h5555; alu_op = 4'b0100; #10;

        // NOR
        a = 16'h00F0; b = 16'h000F; alu_op = 4'b0101; #10;

        // NAND
        a = 16'hFF00; b = 16'hFFFF; alu_op = 4'b0110; #10;

        // XNOR
        a = 16'hAAAA; b = 16'hAAAA; alu_op = 4'b0111; #10;

        // NOT A
        a = 16'hF0F0; b = 16'h0000; alu_op = 4'b1000; #10;

        // Shift Left
        a = 16'h0001; b = 16'h0000; alu_op = 4'b1001; #10;

        // Shift Right
        a = 16'h8000; b = 16'h0000; alu_op = 4'b1010; #10;

        // Increment A
        a = 16'h00FF; b = 16'h0000; alu_op = 4'b1011; #10;

        // Decrement A
        a = 16'h0100; b = 16'h0000; alu_op = 4'b1100; #10;

        // SLT (A < B -> true)
        a = 16'h0002; b = 16'h0005; alu_op = 4'b1101; #10;

        // Zero Flag Check (SUB yielding 0)
        a = 16'h00AA; b = 16'h00AA; alu_op = 4'b0001; #10;

        #10;
        $finish;
    end

endmodule
