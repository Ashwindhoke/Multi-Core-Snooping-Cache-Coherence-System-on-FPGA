`timescale 1ns/1ps

module tb_two_way_switch;
	reg sw1;
	reg sw2;
	wire light;

	two_way_switch uut (.sw1(sw1), .sw2(sw2), .light(light));

	initial begin
		$dumpfile("two_way_switch.vcd");
		$dumpvars(0, tb_two_way_switch);

		sw1 = 1'b0; sw2 = 1'b0; #10;
		sw1 = 1'b0; sw2 = 1'b1; #10;
		sw1 = 1'b1; sw2 = 1'b0; #10;
		sw1 = 1'b1; sw2 = 1'b1; #10;
		$finish;
	end

	initial begin
        $monitor("time=%0t sw1=%b sw2=%b light=%b", $time, sw1, sw2, light);
	end
endmodule

