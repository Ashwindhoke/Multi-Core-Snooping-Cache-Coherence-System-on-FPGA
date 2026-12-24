module counter4(
	input clk,
	input rst,
	input en,
	output reg [3:0] q
);
	always @(posedge clk) begin
		if (rst) begin 
			q <= 4'h0;
		end else if (en) begin
			q <= q + 4'h1;
		end
	end

endmodule


