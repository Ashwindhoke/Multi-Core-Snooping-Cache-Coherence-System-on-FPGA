module counter4 (
    input  wire clk,
    input  wire rst,
    input  wire en,
    output reg  [3:0]q=4'b0000     
);
    always @(posedge clk) begin
        if(rst==1)
        q<=4'd0;
        else if(en==1)
         q<=q+4'd1;
    end
endmodule