module RAM #(
    parameter WIDTH = 6,
    parameter DEPTH = 8
)(
    input clk,
    input rst_n,
    input write_en,
    input [2:0] write_addr,
    input [WIDTH-1:0] write_data,
    input read_en,
    input [2:0] read_addr,
    output [WIDTH-1:0] read_data
);

// Step 1: Define the RAM array
reg [WIDTH-1:0] RAM [DEPTH-1:0];
reg [WIDTH-1:0] read_data_reg;

// Step 2: Initialize the RAM array to 0
integer i;
initial begin
    // Initialize all memory locations in the RAM array to 0
    for (i = 0; i < DEPTH; i++) begin
        RAM[i] = 0;
    end
end

// Step 3: Implement the write operation
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Reset the RAM array to 0 on reset
    if (!rst_n) begin
        for (i = 0; i < DEPTH; i++) begin
            RAM[i] <= 0;
        end
    end 
    // Step 3b: Write data to the RAM array at the specified address if write_en is active
    else if (write_en) begin
        RAM[write_addr] <= write_data;
    end
end

// Step 4: Implement the read operation
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Reset the read_data register to 0 on reset
    if (!rst_n) begin
        read_data_reg <= 0;
    end 
    // Step 4b: Read data from the RAM array at the specified address if read_en is active
    else if (read_en) begin
        read_data_reg <= RAM[read_addr];
    end 
    // Step 4c: Clear the read_data register to 0 if read_en is not active
    else begin
        read_data_reg <= 0;
    end
end

// Step 5: Assign the read_data output
assign read_data = read_data_reg;

endmodule