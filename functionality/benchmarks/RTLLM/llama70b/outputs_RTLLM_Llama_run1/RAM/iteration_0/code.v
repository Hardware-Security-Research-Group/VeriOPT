module RAM (
    input clk,
    input rst_n,
    input write_en,
    input [2:0] write_addr,
    input [5:0] write_data,
    input read_en,
    input [2:0] read_addr,
    output reg [5:0] read_data
);

// Step 1: Define the module and parameters
parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Declare the RAM array
reg [5:0] RAM [7:0];

// Step 3: Implement the write operation
// Create an always block that triggers on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // Implementation of Step 3a: On reset, clear all memory locations in the RAM array to 0
    if (!rst_n) begin
        // Initialize all memory locations to 0 on reset
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'b0;
        end
    end else if (write_en) begin
        // Implementation of Step 3b: Write data to the RAM array at the specified address
        // Check if the write address is out of range
        if (write_addr >= DEPTH) begin
            // Handle out of range write address
            $display("Error: Write address out of range");
        end else if (write_data == 6'bxxxxxx) begin
            // Handle invalid write data
            $display("Error: Invalid write data");
        end else begin
            // Handle the case where the read enable signal is not active
            if (read_en == 1'b0) begin
                // No action required
            end else if (read_addr == write_addr) begin
                // Handle simultaneous write and read operations
                $display("Warning: Simultaneous write and read operations detected");
            end
            // Write data to the RAM array
            RAM[write_addr] <= write_data;
        end
    end
end

// Step 4: Implement the read operation
// Create an always block that triggers on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // Implementation of Step 4a: On reset, clear the read_data register to 0
    if (!rst_n) begin
        // Clear the read_data register to 0 on reset
        read_data <= 6'b0;
    end else if (read_en) begin
        // Implementation of Step 4b: Assign the data at the specified address to the read_data register
        // Check if the read address is out of range
        if (read_addr >= DEPTH) begin
            // Handle out of range read address
            $display("Error: Read address out of range");
            read_data <= 6'b0;
        end else if (RAM[read_addr] == 6'bxxxxxx) begin
            // Handle invalid read data
            $display("Error: Invalid read data");
            read_data <= 6'b0;
        end else begin
            // Assign the data at the specified address to the read_data register
            read_data <= RAM[read_addr];
        end
    end else begin
        // Implementation of Step 4c: Clear the read_data register to 0 if read enable is not active
        read_data <= 6'b0;
    end
end

endmodule