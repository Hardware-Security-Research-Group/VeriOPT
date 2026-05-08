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

// Step 1: Declare the parameters
parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Declare the RAM array
reg [5:0] RAM [7:0]; // RAM array with size DEPTH and width WIDTH

// Step 3: Implement the write operation
// Create an always block that triggers on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // On reset, clear all memory locations in the RAM array to 0
    if (!rst_n) begin
        // Use a for loop to initialize the RAM array to 0 on reset
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'd0;
        end
    end else if (write_en) begin
        // If the write enable signal (write_en) is active, write the data (write_data) to the RAM array at the specified address (write_addr)
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the read operation
reg [5:0] read_data_reg; // Declare a register to store the read data
always @(posedge clk or negedge rst_n) begin
    // On reset, clear the read_data register to 0
    if (!rst_n) begin
        read_data_reg <= 6'd0;
    end else if (read_en) begin
        // If the read enable signal (read_en) is active, assign the data at the specified address (read_addr) in the RAM array to the read_data register
        read_data_reg <= RAM[read_addr];
    end else begin
        // If the read enable signal is not active, clear the read_data register to 0
        read_data_reg <= 6'd0;
    end
end

// Assign the read_data register to the output port
assign read_data = read_data_reg;

endmodule