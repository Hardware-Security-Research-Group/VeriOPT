`timescale 1ns/1ns

module RAM (
    input clk,
    input rst_n,
    input write_en,
    input [2:0] write_addr, // 3 bits to address 8 locations
    input [5:0] write_data, // 6-bit wide data
    input read_en,
    input [2:0] read_addr, // 3 bits to address 8 locations
    output reg [5:0] read_data // 6-bit wide data
);

    // Step 2: Declare the RAM array
    // RAM is a 2D array with DEPTH of 8 and WIDTH of 6 bits
    reg [5:0] RAM [0:7]; // 8 locations, each 6 bits wide

    // Step 3: Write Operation Logic
    // This block handles writing data to the RAM
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Initialize RAM to zero on reset
            integer i;
            for (i = 0; i < 8; i = i + 1) begin
                RAM[i] <= 6'b000000;
            end
        end else if (write_en) begin
            // If write enable is active, write data to the specified address
            RAM[write_addr] <= write_data;
        end
    end

    // Step 4: Read Operation Logic
    // This block handles reading data from the RAM
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Clear read data on reset
            read_data <= 6'b000000;
        end else if (read_en) begin
            // If read enable is active, read data from the specified address
            read_data <= RAM[read_addr];
        end else begin
            // If read enable is not active, output zero
            read_data <= 6'b000000;
        end
    end

endmodule