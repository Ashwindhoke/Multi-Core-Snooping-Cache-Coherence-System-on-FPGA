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

    // Clock: period = 10 ns (rising edges at 5, 15, 25, ...)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        $dumpfile("counter_wave.vcd");
        $dumpvars(0, tb_counter4);

        // test 1
        rst = 1; en = 0; #20; 

        // test 2
        rst = 0; en = 1; #50;

        // test3
        en = 0; #30;

        // test 4
        en = 1; #140;   

        // test 5
        en = 0; #10;          
        en = 1; #10;          
        en = 0; #10;          
        en = 1; #10;          

        // test 6
        rst = 1; en = 1; #10; 
        rst = 0; en = 1; #30; 

        // test7
        rst = 1; en = 0; #10;
        rst = 0; en = 0; #20;

        #10 $finish;
    end
endmodule