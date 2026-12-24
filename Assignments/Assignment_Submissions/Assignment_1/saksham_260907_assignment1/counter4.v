module count4(
    input clk,
    input rst,
    input en,
    output reg [3:0] q
);
    always @(posedge clk) begin
        if (rst) q <= 4'b0;
        else if (en) q <= q + 4'b1;
        else q <= q;
    end
endmodule
