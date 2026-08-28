`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.09.2025 04:07:57
// Design Name: 
// Module Name: alu_16bit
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

module alu_16bit (
    input  wire [15:0] a,
    input  wire [15:0] b,
    input  wire [3:0]  alu_op,
    output reg  [15:0] result,
    output reg         carry_out,
    output wire        zero_flag
);
    reg [16:0] temp_result;

    always @(*) begin
        carry_out   = 1'b0;
        temp_result = 17'd0;

        case (alu_op)
            4'b0000: begin // ADD
                temp_result = a + b;
                result      = temp_result[15:0];
                carry_out   = temp_result[16];
            end
            4'b0001: begin // SUB
                temp_result = a - b;
                result      = temp_result[15:0];
                carry_out   = temp_result[16];
            end
            4'b0010: result = a & b;       // AND
            4'b0011: result = a | b;       // OR
            4'b0100: result = a ^ b;       // XOR
            4'b0101: result = ~(a | b);    // NOR
            4'b0110: result = ~(a & b);    // NAND
            4'b0111: result = ~(a ^ b);    // XNOR
            4'b1000: result = ~a;          // NOT A
            4'b1001: result = a << 1;      // Logical Shift Left
            4'b1010: result = a >> 1;      // Logical Shift Right
            4'b1011: result = a + 1'b1;    // Increment A
            4'b1100: result = a - 1'b1;    // Decrement A
            4'b1101: result = (a < b) ? 16'd1 : 16'd0; // Set on Less Than
            default: result = 16'd0;
        endcase
    end
    assign zero_flag = (result == 16'd0);
endmodule
