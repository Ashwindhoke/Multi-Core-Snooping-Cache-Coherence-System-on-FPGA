`timescale 1ns/1ps

module tb_counter4;

	reg clk;
	reg rst;
	reg en;
	wire [3:0] q;

	counter4 uut( clk, rst, en, q );

	initial clk = 0;
	always #5 clk = ~clk;

	initial begin
		$dumpfile("counter4.vcd");
		$dumpvars(0, tb_counter4);

		en = 1;
		rst = 1;
		repeat (2) @(negedge clk);
		rst = 0;

		en = 0;
		repeat (3) @(posedge clk);
		en = 1;
		repeat (20) @(posedge clk);
		en = 0;
		repeat (3) @(posedge clk);
		rst = 1;
		repeat (2) @(posedge clk);
		rst = 0;
		en = 1;
		repeat (20) @(posedge clk);
		$finish;
	end

	initial begin
        $monitor("time=%0t rst=%b en=%b q=%h", $time, rst, en, q);
    end

endmodule


