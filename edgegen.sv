`timescale 1ns/1ps
module edgegen(
input [7:0] in,
input rowselect,
output reg [7:0] out
);
always @(posedge rowselect) begin
    			out <= in;
    	end
endmodule
