`timescale 1ns/1ps
module pipo (
    input wire rowselect,            // Asynchronous reset
    input wire [7:0] data_in,    // 4-bit parallel data input
    output reg [7:0] data_out    // 4-bit parallel data output
);
    // Register operation
    always @(posedge rowselect) begin
            data_out <= data_in; // Load data_in into data_out on clock edge
    end

endmodule

