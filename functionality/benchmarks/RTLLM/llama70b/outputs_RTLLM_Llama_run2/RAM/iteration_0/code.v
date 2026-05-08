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

// Step 1: Declare the parameters for the RAM
parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Declare the RAM array
reg [WIDTH-1:0] RAM [DEPTH-1:0]; // Declare the RAM array with depth DEPTH and width WIDTH

// Step 3: Implement the write operation
always @(posedge clk or negedge rst_n) begin
    // Step 3a: On reset, clear all memory locations in the RAM array to 0
    if (!rst_n) begin
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'd0; // Clear each memory location to 0
        end
    end else if (write_en) begin
        // Step 3b: If the write enable signal is active, write data to the RAM array at the specified address
        RAM[write_addr] <= write_data; // Write data to the RAM array at the specified address
    end
end

// Step 4: Implement the read operation
reg [WIDTH-1:0] read_data_reg; // Declare a register to hold the read data
always @(posedge clk or negedge rst_n) begin
    // Step 4a: On reset, clear the read_data register to 0
    if (!rst_n) begin
        read_data_reg <= 6'd0; // Clear the read_data register to 0
    end else if (read_en) begin
        // Step 4b: If the read enable signal is active, read data from the RAM array at the specified address
        read_data_reg <= RAM[read_addr]; // Read data from the RAM array at the specified address
    end else begin
        // Step 4c: If the read enable signal is not active, clear the read_data register to 0
        read_data_reg <= 6'd0; // Clear the read_data register to 0
    end
end

// Step 5: Assign the read_data output
assign read_data = read_data_reg; // Assign the read_data register to the read_data output

endmodule