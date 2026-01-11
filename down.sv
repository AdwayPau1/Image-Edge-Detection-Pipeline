`timescale 1ns/1ps
module down (
    input wire clk,     // Clock for counting down
    input wire rowselect,     // Clock for counting down
    input wire pixin,        // Asynchronous reset
    output reg [7:0] count   // 4-bit counter output
);

    // Main counter logic
    always @(posedge clk) begin
        if (!pixin)
        /* verilator lint_off BLKSEQ */
            count = count - 1;
            /* verilator lint_off BLKSEQ */
    end
    always @(posedge rowselect) begin
            count = 8'hff;    // Initialize counter to the maximum value (optional) 
    end
endmodule

