`timescale 1ns/1ns

// Step 1: Module Declaration
module RAM (
    input clk,                // Clock signal
    input rst_n,              // Active-low reset signal
    input write_en,           // Write enable signal
    input [7:0] write_addr,   // 8-bit write address (adjusted to match testbench)
    input [5:0] write_data,   // 6-bit write data
    input read_en,            // Read enable signal
    input [7:0] read_addr,    // 8-bit read address (adjusted to match testbench)
    output reg [5:0] read_data // 6-bit read data output
);

// Step 2: RAM Array Declaration
// Declaration of RAM with DEPTH = 256 (adjusted for 8-bit address space) and WIDTH = 6
reg [5:0] RAM [255:0]; // Adjusted for 8-bit address space

// Step 3: Write Operation
// This always block handles writing data to the RAM
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // On reset, initialize all RAM locations to 6'b000000
        integer i;
        for (i = 0; i < 256; i = i + 1) begin
            RAM[i] <= 6'b000000;
        end
    end
    else if (write_en) begin
        // If write enable is active, write data to the specified address
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Read Operation
// This always block handles reading data from the RAM
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // On reset, clear read_data to 6'b000000
        read_data <= 6'b000000;
    end
    else if (read_en) begin
        // If read enable is active, read data from the specified address
        read_data <= RAM[read_addr];
    end
    else begin
        // Clear read_data when read_en is not active
        read_data <= 6'b000000;
    end
end

endmodule