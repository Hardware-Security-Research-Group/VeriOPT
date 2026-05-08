`timescale 1ns/1ns

module RAM (
    input clk,
    input rst_n,
    input write_en,
    input [2:0] write_addr,
    input [WIDTH-1:0] write_data,
    input read_en,
    input [2:0] read_addr,
    output reg [WIDTH-1:0] read_data
);

parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Define the RAM Array
// Declare a register array to represent the RAM with DEPTH and WIDTH
reg [WIDTH-1:0] RAM [0:DEPTH-1];

// Step 3: Implement the Write Operation
// Always block sensitive to clock and reset for writing data
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // On reset, initialize all memory locations in the RAM array to 0
        integer i;
        for (i = 0; i < DEPTH; i = i + 1) begin
            RAM[i] <= 6'b000000; // Initialize each location to 000000
        end
    end else if (write_en) begin
        // If write_en is active, write write_data to RAM at write_addr
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the Read Operation
// Always block sensitive to clock and reset for reading data
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // On reset, set read_data to 0
        read_data <= 6'b000000;
    end else if (read_en) begin
        // If read_en is active, assign data from RAM at read_addr to read_data
        read_data <= RAM[read_addr];
    end else begin
        // If read_en is not active, set read_data to 0
        read_data <= 6'b000000;
    end
end

endmodule