`timescale 1ns/1ps

module tb_counter4;
    reg clk;
    reg rst;
    reg en;
    wire [3:0] q;

    counter4 dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .q(q)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("tb_counter4.vcd");
        $dumpvars(0, tb_counter4);

        rst = 1'b1; en = 1'b0; #30;
        rst = 1'b0; en = 1'b1; #30;
        en  = 1'b0;            #30;
        en  = 1'b1;            #30;
        rst = 1'b1;            #30;
        rst = 1'b0;            #30;


        //flipping check
        rst=1'b0; en=1'b1;
        #160;

        $finish;
    end
endmodule