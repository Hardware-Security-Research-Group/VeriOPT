// Step 1: Declare the module and its ports
module RAM (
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

// Step 2: Define the RAM array
reg [5:0] RAM [7:0];

// Step 3: Implement the write operation
// This block writes data to the RAM array on the positive edge of the clock or the negative edge of the reset signal
always @(posedge clk or negedge rst_n) begin
    // Step 3a: On reset, clear all memory locations in the RAM array to 0
    if (!rst_n) begin
        for (int i = 0; i < DEPTH; i++) begin
            RAM[i] <= 6'd0;
        end
    end 
    // Step 3b: If the write_en signal is active, write the write_data to the RAM array at the specified write_addr
    else if (write_en) begin
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the read operation
// This block reads data from the RAM array on the positive edge of the clock or the negative edge of the reset signal
reg [5:0] read_data_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 4a: On reset, clear the read_data register to 0
    if (!rst_n) begin
        read_data_reg <= 6'd0;
    end 
    // Step 4b: If the read_en signal is active, assign the data at the specified read_addr in the RAM array to the read_data register
    else if (read_en) begin
        read_data_reg <= RAM[read_addr];
    end 
    // Step 4c: If the read_en signal is not active, clear the read_data register to 0
    else begin
        read_data_reg <= 6'd0;
    end
end

// Step 5: Assign the read_data_reg to the output read_data
// This assigns the value of read_data_reg to the output port read_data
assign read_data = read_data_reg;

endmodule