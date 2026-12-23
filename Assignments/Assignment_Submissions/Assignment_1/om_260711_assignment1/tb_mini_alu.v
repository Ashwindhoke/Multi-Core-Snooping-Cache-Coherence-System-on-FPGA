`timescale 1ns/1ps

module tb_mini_alu;
	reg [3:0] a;
	reg [3:0] b;
	reg [1:0] op;
	wire [3:0] result;
	reg [3:0] expected;
	wire zero;

	mini_alu uut(a, b, op, result, zero);

	initial begin
		$dumpfile("mini_alu.vcd");
		$dumpvars(0, tb_mini_alu);

		a = 4'b0110; b = 4'b0011;
		op = 2'b00; expected = 4'b1001; #10;
		op = 2'b01; expected = 4'b0011; #10;
		op = 2'b10; expected = 4'b0010; #10;
		op = 2'b11; expected = 4'b0101; #10;

		a = 4'b0010; b = 4'b0010;
		op = 2'b01; expected = 4'b0000; #10;
		op = 2'b11; expected = 4'b0000; #10;

		a = 4'b1111; b = 4'b0010;
		op = 2'b00; expected = 4'b0001; #10;
		op = 2'b10; expected = 4'b0010; #10;

		$finish;
	end

	initial begin
        $monitor("time=%0t a=%h b=%h op=%b result=%h expected=%h zero=%b",
			$time, a, b, op, result, expected, zero);
	end
endmodule
