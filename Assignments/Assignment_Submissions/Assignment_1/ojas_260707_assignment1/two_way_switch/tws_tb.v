`timescale 1ns/1ps

module tb_two_way_switch;
    reg  sw1;
    reg  sw2;
    wire light;

    
    two_way_switch uut (
        .sw1(sw1),
        .sw2(sw2),
        .light(light)
    );

    initial begin
       
        $dumpfile("switch_wave.vcd");
        $dumpvars(0, tb_two_way_switch);

        // Test all 4 input combinations
        sw1 = 1'b0; sw2 = 1'b0; #10; // Expected: light = 0
        sw1 = 1'b0; sw2 = 1'b1; #10; // Expected: light = 1
        sw1 = 1'b1; sw2 = 1'b0; #10; // Expected: light = 1
        sw1 = 1'b1; sw2 = 1'b1; #10; // Expected: light = 0

        #10 $finish;
    end
endmodule