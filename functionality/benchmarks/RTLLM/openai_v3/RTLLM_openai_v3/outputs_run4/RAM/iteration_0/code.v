`timescale 1ns/1ns

module RAM (
    input clk,                  // Clock signal for synchronous operations
    input rst_n,                // Active-low reset signal
    input write_en,             // Write enable signal
    input [2:0] write_addr,     // Write address (3 bits for DEPTH=8)
    input [5:0] write_data,     // Write data (6 bits for WIDTH=6)
    input read_en,              // Read enable signal
    input [2:0] read_addr,      // Read address (3 bits for DEPTH=8)
    output reg [5:0] read_data  // Read data output (6 bits for WIDTH=6)
);

    // Step 2: RAM Array Initialization
    // Define a 2D register array for RAM storage
    reg [5:0] RAM [7:0];  // DEPTH of 8, WIDTH of 6

    // Step 3: Write Operation Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // On reset, clear all RAM locations to 0
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                RAM[i] <= 6'b000000;
            end
        end else if (write_en) begin
            // If write enable is high, write data to RAM at specified address
            RAM[write_addr] <= write_data;
        end
    end

    // Step 4: Read Operation Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // On reset, clear read_data to 0
            read_data <= 6'b000000;
        end else if (read_en) begin
            // If read enable is high, read data from RAM at specified address
            read_data <= RAM[read_addr];
        end else begin
            // Step 5: Default condition if read_en is not active
            read_data <= 6'b000000;
        end
    end

endmodule