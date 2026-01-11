`timescale 1ns/1ps
module up (
    input wire clk,               // Clock input
    input wire rowselect,
    //input wire pixin,             // Asynchronous pixin
    input wire [7:0] load_value,  // Input value to load into the counter
    output reg full_flag          // Flag that indicates counter is full
);
reg [7:0] count;       // 4-bit counter output
    // Main counter logic
    always @(posedge clk) begin
            if (count != 8'hff) begin
            /* verilator lint_off BLKSEQ */
                count = count + 1; // Increment the counter
                /* verilator lint_off BLKSEQ */
            end
            if (count == 8'hff) begin
                full_flag = 1'b1;  // Set full_flag when counter reaches maximum value
            end
    end
    always @(posedge rowselect) begin
            count = load_value;    // Load the counter with the input value
            full_flag = 1'b0;      // Clear the full_flag when loading a new value
        end 
endmodule

