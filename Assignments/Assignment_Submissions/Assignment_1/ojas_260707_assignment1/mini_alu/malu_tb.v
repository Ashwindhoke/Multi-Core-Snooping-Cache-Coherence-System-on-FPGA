`timescale 1ns/1ps

module tb_mini_alu;
    reg  [3:0] a;
    reg  [3:0] b;
    reg  [1:0] op;
    wire [3:0] result;
    wire       zero;

    
    mini_alu uut (
        .a(a),
        .b(b),
        .op(op),
        .result(result),
        .zero(zero)
    );

    initial begin
        
        $dumpfile("alu_wave.vcd");
        $dumpvars(0, tb_mini_alu);

        // Test Set 1: a = 6, b = 3
        a = 4'd6; b = 4'd3;
        op = 2'b00; #10; // Expected: 6 + 3 = 9 (1001)
        op = 2'b01; #10; // Expected: 6 - 3 = 3 (0011)
        op = 2'b10; #10; // Expected: 0110 & 0011 = 0010 (2)
        op = 2'b11; #10; // Expected: 0110 ^ 0011 = 0101 (5)

        // Test Set 2: Zero flag check (a = 10, b = 10)
        a = 4'd10; b = 4'd10;
        op = 2'b01; #10; // Expected: 10 - 10 = 0 (zero = 1)
        op = 2'b11; #10; // Expected: 1010 ^ 1010 = 0 (zero = 1)

        // Test Set 3: 4-bit overflow check (a = 15, b = 2)
        a = 4'd15; b = 4'd2;
        op = 2'b00; #10; // Expected: 15 + 2 = 17 -> wraps to 1 (0001)
        op = 2'b10; #10; // Expected: 1111 & 0010 = 0010 (2)

        #10 $finish;
    end
endmodule