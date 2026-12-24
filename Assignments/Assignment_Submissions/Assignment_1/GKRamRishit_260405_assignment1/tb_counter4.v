`timescale 1ns/1ps

module tb_counter4;
    reg        clk;
    reg        rst;
    reg        en;
    wire [3:0] q;

    counter4 uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .q(q)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_counter4);

        rst = 1; en = 0;
        #12;

        rst = 0; en = 1;
        #180;

        en = 0;
        #30;

        en = 1;
        #30;

        rst = 1;
        #20;

        rst = 0;
        #20;

        $finish;
    end
endmodule
