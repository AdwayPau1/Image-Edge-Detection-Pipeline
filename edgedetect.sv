`timescale 1ns/1ps
module edgedetect(
input pixel1, pixel2, pixel3, pixel4, centrepixel, pixel5, pixel6, pixel7, pixel8, clk, rowselect,
output reg [7:0] edgepixel);
wire high, low, diff1, diff2;
reg [7:0] count1, count2;
assign high = pixel1 || pixel2 || pixel3 || pixel4 || pixel5 || pixel6 || pixel7 || pixel8;
assign low = pixel1 && pixel2 && pixel3 && pixel4 && pixel5 && pixel6 && pixel7 && pixel8;
assign diff1 = high ^ centrepixel;
assign diff2 = low ^ centrepixel;
    // Main counter logic
    always @(posedge clk or negedge clk) begin
       if (diff1)
       /* verilator lint_off BLKSEQ */
            count1 = count1 + 1; // Increment counter if enabled
            /* verilator lint_off BLKSEQ */
       if (diff2)
            count2 = count2 + 1; // Increment counter if enabled
    end
    always @(posedge rowselect) begin
    	    count1 = 8'h00;
    	    /* verilator lint_off BLKSEQ */
    	    count2 = 8'h00;
    	    /* verilator lint_off BLKSEQ */
    	    edgepixel = 8'h00;
    end
    always @(negedge diff2) begin
    	//if ((count1*count1 + count2*count2 - 2*count1*count2) > 16'h18d8 && (count1*count1 + count2*count2 - 2*count1*count2) < 16'h2100)
    	//	edgepixel = 8'hff;
    	//else if ((count1*count1 + count2*count2 - 2*count1*count2) > 16'h1200 && (count1*count1 + count2*count2 - 2*count1*count2) < 16'h1500)
    	//	edgepixel = 8'hff;
    	//else if ((count1*count1 + count2*count2 - 2*count1*count2) > 16'h1000 && (count1*count1 + count2*count2 - 2*count1*count2) < 16'h1150)
    	//	edgepixel = 8'hff;
    	//else
    	//	edgepixel = 8'h00;
    	edgepixel = ((count1*count1 + count2*count2 - 2*count1*count2) > 16'h1ced && (count1*count1 + count2*count2 - 2*count1*count2) < 16'h3d00) ? count1 : count2;
    	//edgepixel = ((count1*count1 + count2*count2 - 2*count1*count2) !== (count1 >> 1 + count2 >> 1)) ? count1 : count2;
    	end
endmodule

