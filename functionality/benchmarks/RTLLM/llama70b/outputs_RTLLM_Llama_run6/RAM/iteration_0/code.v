module RAM(
    input clk,
    input rst_n,
    input write_en,
    input [2:0] write_addr,
    input [5:0] write_data,
    input read_en,
    input [2:0] read_addr,
    output [5:0] read_data
);

// Step 1: Declare the module and parameters
parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Declare the RAM array
reg [5:0] RAM [7:0]; // RAM array with depth 8 and width 6

// Initialize RAM array to 0
initial begin
    // Step 2: Initialize all memory locations in the RAM array to 0
    for (int i = 0; i < DEPTH; i++) begin
        RAM[i] = 6'd0;
    end
end

// Step 3: Implement the write operation
reg [5:0] read_data_reg; // Register to hold the read data
always @(posedge clk or negedge rst_n) begin
    // Step 3: Write operation
    if (!rst_n) begin
        // Reset: clear all memory locations to 0
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'd0;
        end
    end else if (write_en) begin
        // Write data to RAM array at specified address
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the read operation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Read operation
    if (!rst_n) begin
        // Reset: clear read_data register to 0
        read_data_reg <= 6'd0;
    end else if (read_en) begin
        // Read data from RAM array at specified address
        read_data_reg <= RAM[read_addr];
    end else begin
        // Clear read_data register to 0 if read_en is not active
        read_data_reg <= 6'd0;
    end
end

// Step 5: Assign the read data
assign read_data = read_data_reg; // Assign read_data register to output port

endmodule