`timescale 1ns/1ps

module tb_counter4;
    reg clk;
    reg rst;
    reg en;
    wire [3:0] q;

    counter4 alpha (
        .clk(clk),
        .rst(rst),
        .en(en),
        .q(q)
    );


    initial clk = 1'b0;
    always #5 clk = ~clk;


    initial begin

        
        $dumpfile("counter4.vcd");
        $dumpvars(0, alpha);
        

        $monitor("t=%0t ns | rst=%b en=%b | %b", $time, rst, en, q);

        rst = 1'b1; en = 1'b0;
        repeat (2) @(negedge clk);

        rst = 1'b0; en = 1'b0;
        repeat (2) @(negedge clk);

        en = 1'b1;
        repeat (18) @(negedge clk);

        en = 1'b0;
        repeat (4) @(negedge clk);

        en = 1'b1;
        repeat (3) @(negedge clk);

        rst = 1'b1;
        repeat (2) @(negedge clk); 

        rst = 1'b0;
        repeat (3) @(negedge clk);

        en = 1'b0;
        repeat (1) @(negedge clk);

        rst = 1'b1;
        repeat (1) @(negedge clk);

        en = 1'b1; rst = 1'b0;
        repeat (4) @(negedge clk);

        $finish;
    end
endmodule