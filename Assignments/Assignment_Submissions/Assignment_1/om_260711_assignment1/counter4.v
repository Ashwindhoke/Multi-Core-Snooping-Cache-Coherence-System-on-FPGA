module counter4(
	input clk,
	input rst,
	input en,
	output reg [3:0] q
);
	always @(posedge clk) begin
		if (~en) begin 

		end else if (rst) begin
			q <= 0;
		end else begin
			q <= q + 1;
		end
	end

endmodule


