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

// Step 1: Define the module and parameters
parameter WIDTH = 6;
parameter DEPTH = 8;

// Step 2: Declare the RAM array
reg [5:0] RAM [7:0]; // Initialize all memory locations in the RAM array to 0
initial begin
    for (int i = 0; i < DEPTH; i++) begin
        RAM[i] = 6'd0;
    end
end

// Step 3: Implement the write operation
// Create an always block that triggers on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // On reset, clear all memory locations in the RAM array to 0
    if (!rst_n) begin
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'd0;
        end
    end 
    // If the write_en signal is active, write the write_data to the RAM array at the specified write_addr
    else if (write_en) begin
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the read operation
reg [5:0] read_data_reg; // Define a register to store the data read from the RAM array
// Create another always block that triggers on the positive edge of the clock signal (posedge clk) or the negative edge of the reset signal (negedge rst_n)
always @(posedge clk or negedge rst_n) begin
    // On reset, clear the read_data register to 0
    if (!rst_n) begin
        read_data_reg <= 6'd0;
    end 
    // If the read_en signal is active, assign the data at the specified read_addr in the RAM array to the read_data register
    else if (read_en) begin
        read_data_reg <= RAM[read_addr];
    end 
    // If the read_en signal is not active, clear the read_data register to 0
    else begin
        read_data_reg <= 6'd0;
    end
end

// Step 5: Assign the read_data register to the output
assign read_data = read_data_reg;

endmodule