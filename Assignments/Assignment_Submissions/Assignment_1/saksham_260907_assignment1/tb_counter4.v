`timescale 1ns/1ps;
module tb_count4;
    reg clk = 0;
    reg rst,en;
    wire [3:0] q;
    always #5 clk = ~clk;
    count4 cnt(clk, rst, en, q);
    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_count4);
        rst = 1;
        #10;
        rst = 0;
        en = 1;
        #170;
        rst = 1;
        #20;
        rst = 0;
        #40;
        en = 0;
        #30;
        $finish;

        
    end
endmodule
