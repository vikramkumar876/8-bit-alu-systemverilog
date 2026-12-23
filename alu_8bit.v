`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 18:56:52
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

`timescale 1ns/1ps
module alu8 (
    input  logic [7:0] a, b,
    input  logic [3:0] op,
    output logic [7:0] result,
    output logic       zero, negative, carry, overflow
);
    typedef enum logic [3:0] {
        ADD = 4'h0, SUB = 4'h1, INC = 4'h2, DEC = 4'h3,
        AND_OP = 4'h4, OR_OP = 4'h5, XOR_OP = 4'h6, NOT_OP = 4'h7,
        LSL = 4'h8, LSR = 4'h9, ASR = 4'hA, ROL = 4'hB,
        ROR = 4'hC, EQ = 4'hD, SLT = 4'hE, ULT = 4'hF
    } opcode_t;

    always_comb begin
       
        result = 8'h00;
        carry = 1'b0;
        overflow = 1'b0;
        case (op)
            ADD: begin
                {carry, result} = {1'b0, a} + {1'b0, b};
                overflow = (a[7] == b[7]) && (result[7] != a[7]);
            end
            SUB: begin
                
                {carry, result} = {1'b0, a} + {1'b0, ~b} + 9'd1;
                overflow = (a[7] != b[7]) && (result[7] != a[7]);
            end
            INC: begin
                {carry, result} = {1'b0, a} + 9'd1;
                overflow = (a == 8'h7F);
            end
            DEC: begin
                result = a - 8'd1;
                carry = (a != 0);
                overflow = (a == 8'h80);
            end
            AND_OP: result = a & b;
            OR_OP:  result = a | b;
            XOR_OP: result = a ^ b;
            NOT_OP: result = ~a;
            LSL: {carry, result} = {a, 1'b0};
            LSR: {result, carry} = {1'b0, a};
            ASR: {result, carry} = {a[7], a};
            ROL: {carry, result} = {a, a[7]};
            ROR: {result, carry} = {a[0], a};
            EQ:  result = {7'b0, a == b};
            SLT: result = {7'b0, $signed(a) < $signed(b)};
            ULT: result = {7'b0, a < b};
            default: result = 8'h00;
        endcase
        zero = (result == 0);
        negative = result[7];
    end
endmodule