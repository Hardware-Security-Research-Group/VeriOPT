`timescale 1ns/1ns

// Step 1: Module Declaration and Port List
module width_8to16(
    input clk,            // Clock signal
    input rst_n,          // Active-low reset signal
    input valid_in,       // Validity of input data
    input [7:0] data_in,  // 8-bit input data
    output reg valid_out, // Validity of output data
    output reg [15:0] data_out // 16-bit output data
);

// Step 2: Declare Internal Registers
reg [7:0] data_lock;     // Register to store the first 8-bit data
reg flag;                // Flag to indicate reception of the first data

// Step 3: Always Block for Data Processing
always @(posedge clk or negedge rst_n) begin
    // Substep 3a: Reset Logic
    if (!rst_n) begin
        data_out <= 16'b0;   // Clear data_out on reset
        data_lock <= 8'b0;   // Clear data_lock on reset
        valid_out <= 1'b0;   // Clear valid_out on reset
        flag <= 1'b0;        // Clear flag on reset
    end else begin
        // Substep 3b: Data Processing Logic
        if (valid_in) begin
            if (!flag) begin
                data_lock <= data_in; // Store first 8-bit data
                flag <= 1'b1;         // Set flag to indicate first data received
            end else begin
                data_out <= {data_lock, data_in}; // Concatenate data_lock and data_in
                valid_out <= 1'b1;    // Set valid_out to indicate valid output
                flag <= 1'b0;         // Reset flag after output generation
            end
        end else begin
            valid_out <= 1'b0;        // Ensure valid_out is cleared if no valid output is generated
        end
    end
end

endmodule