`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 20:35:10
// Design Name: 
// Module Name: tb_alu8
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

module tb_alu8;

    logic [7:0] a, b;
    logic [3:0] op;
    logic [7:0] result;
    logic zero, negative, carry, overflow;

    int pass_count = 0;
    int fail_count = 0;

    
    alu8 dut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero(zero),
        .negative(negative),
        .carry(carry),
        .overflow(overflow)
    );

    // Self-checking task
    task automatic check(
        input logic [7:0] x, y,
        input logic [3:0] operation,
        input logic [7:0] expected_result,
        input logic [3:0] expected_flags
    );

        begin
            a = x;
            b = y;
            op = operation;

            #10;

            if ((result === expected_result) &&
                ({zero, negative, carry, overflow}
                 === expected_flags))
            begin
                $display("PASS: op=%h a=%h b=%h result=%h flags=%b",
                         op, a, b, result,
                         {zero, negative, carry, overflow});

                pass_count++;
            end
            else begin
                $display("FAIL: op=%h a=%h b=%h", op, a, b);

                $display("Expected result=%h flags=%b",
                         expected_result, expected_flags);

                $display("Actual result=%h flags=%b",
                         result,
                         {zero, negative, carry, overflow});

                fail_count++;
            end
        end
    endtask

    initial begin

        $display("----- ALU TEST STARTED -----");

 

check(8'd10, 8'd5, 4'h0, 8'd15, 4'b0000); 
        check(8'd10, 8'd5, 4'h1, 8'd5,  4'b0010); 
        check(8'd10, 8'd0, 4'h2, 8'd11, 4'b0000); 
        check(8'd10, 8'd0, 4'h3, 8'd9,  4'b0010); 

        
        check(8'hAA, 8'h55, 4'h4, 8'h00, 4'b1000);
        check(8'hAA, 8'h55, 4'h5, 8'hFF, 4'b0100);
        check(8'hAA, 8'h55, 4'h6, 8'hFF, 4'b0100);
        check(8'hAA, 8'h00, 4'h7, 8'h55, 4'b0000);

  
        check(8'h81, 8'h00, 4'h8, 8'h02, 4'b0010);
        check(8'h81, 8'h00, 4'h9, 8'h40, 4'b0010);
        check(8'h81, 8'h00, 4'hA, 8'hC0, 4'b0110);

     
        check(8'h81, 8'h00, 4'hB, 8'h03, 4'b0010);
        check(8'h81, 8'h00, 4'hC, 8'hC0, 4'b0110);

       
        check(8'd10, 8'd10, 4'hD, 8'h01, 4'b0000);
        check(8'hFF, 8'h01, 4'hE, 8'h01, 4'b0000);
        check(8'hFF, 8'h01, 4'hF, 8'h00, 4'b1000);

     
        check(8'hFF, 8'h01, 4'h0, 8'h00, 4'b1010);
        check(8'h7F, 8'h01, 4'h0, 8'h80, 4'b0101);
        check(8'h00, 8'h01, 4'h1, 8'hFF, 4'b0100);
        check(8'h80, 8'h01, 4'h1, 8'h7F, 4'b0011);

        $display("----------------------------");
        $display("Total Passed = %0d", pass_count);
        $display("Total Failed = %0d", fail_count);
        $display("----------------------------");

        $finish;

    end

endmodule
