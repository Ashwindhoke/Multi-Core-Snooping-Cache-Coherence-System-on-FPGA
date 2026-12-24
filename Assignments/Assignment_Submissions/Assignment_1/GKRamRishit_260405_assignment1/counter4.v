module counter4 (
    input  wire       clk,
    input  wire       rst,
    input  wire       en,
    output reg  [3:0] q
);

    always @(posedge clk) begin
        if (rst) begin
            q <= 4'd0;
        end else if (en) begin
            q <= q + 4'd1;
        end
    end

endmodule
