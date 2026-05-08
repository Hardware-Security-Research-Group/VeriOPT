// Define the module and parameters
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

// Step 1: Define the parameters
parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Declare the RAM array
reg [5:0] RAM [7:0]; // RAM array declaration

// Step 3: Implement the Write Operation
// Create an always block that triggers on the positive edge of the clock signal or the negative edge of the reset signal
always @(posedge clk or negedge rst_n) begin
    // On reset, indicated by !rst_n, all memory locations in the RAM array are cleared to 0
    if (!rst_n) begin
        // Reset logic: clear the RAM array
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'd0;
        end
    end else if (write_en) begin
        // Write logic: write data to the RAM array at the specified address
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the Read Operation
reg [5:0] read_data_reg; // Declare a register for read_data
always @(posedge clk or negedge rst_n) begin
    // On reset, indicated by !rst_n, the read_data register is cleared to 0
    if (!rst_n) begin
        // Reset logic: clear the read_data register
        read_data_reg <= 6'd0;
    end else if (read_en) begin
        // Read logic: read data from the RAM array at the specified address
        read_data_reg <= RAM[read_addr];
    end else begin
        // If read_en is not active, clear the read_data register
        read_data_reg <= 6'd0;
    end
end

// Assign the read_data register to the output
assign read_data = read_data_reg;

// Step 5: Initialize the RAM Array (already done in the reset logic)

endmodule