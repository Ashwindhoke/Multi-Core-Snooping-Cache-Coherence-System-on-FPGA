`timescale 1ns/1ps

module counter4 (
    input clk, rst, en,
    output reg [3:0] q
);
    always @(posedge clk) begin

        if (~rst & en) begin
            q <= q + 4'b0001;
        end

        else if (rst) begin
            q <= 4'b0;
        end
    end
endmodule