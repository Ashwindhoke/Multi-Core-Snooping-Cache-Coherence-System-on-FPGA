`timescale 1ns/1ps

module counter4(
    input wire clock,
    input wire rst,
    input wire en,
    output reg [3:0]q
);

always @(posedge clock) begin
    if(rst) begin
        q <= 4'b0000;
    end else if(en) begin
        q <= q+4'b0001;
    end
end
endmodule