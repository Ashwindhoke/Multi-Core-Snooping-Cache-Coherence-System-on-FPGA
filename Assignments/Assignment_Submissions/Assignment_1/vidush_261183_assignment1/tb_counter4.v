
`timescale 1ns/1ps

module tb_counter4;

reg clk, rst, en;
wire [3:0] q;

counter4 uut (
    .clk(clk),
    .rst(rst),
    .en(en),
    .q(q)
);

// Generate clock with 10 ns period
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("counter4.vcd");
    $dumpvars(0, tb_counter4);

    rst = 1;
    en = 0;

    #12 rst = 0;
    en = 1;

    #100 en = 0;
    #30 en = 1;

    #100 rst = 1;
    #10 rst = 0;

    #50;
    $finish;
end

initial begin
    $monitor("Time=%0t rst=%b en=%b q=%d",
             $time, rst, en, q);
end

endmodule
