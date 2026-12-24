`timescale 1ns / 1ps

module tb_counter4;
    reg        clock;
    reg        rst;
    reg        en;
    wire [3:0] q;

    // Instantiate the counter
    counter4 uut (
        .clock (clock),
        .rst   (rst),
        .en    (en),
        .q     (q)
    );

    // 100 MHz clock (10ns period)
    initial clock = 0;
    always #5 clock = ~clock;

    initial begin
        // Dump waveforms for GTKWave
        $dumpfile("counter4.vcd");
        $dumpvars(0, tb_counter4);

        // Print signal changes in terminal
        $monitor("Time=%0t | rst=%b en=%b | q=%2d (%b)", $time, rst, en, q, q);

        // 1. Start disabled
        rst = 1;
        en  = 0;
        #20;

        //stop first reset
        rst = 0;

        // 2. Enable counting 
        en = 1;
        #180;

        en = 0;
        #20;

        rst = 1;
        #20;

        en = 1;
        #20;

        rst = 0;
        #40;

        $finish;
    end
endmodule
