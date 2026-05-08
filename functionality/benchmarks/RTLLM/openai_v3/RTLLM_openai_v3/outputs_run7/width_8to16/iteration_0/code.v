`timescale 1ns/1ns

module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 2: Register Declarations
reg [7:0] data_lock; // Register to hold the first 8-bit input
reg flag; // Flag to indicate first data is stored

// Step 3: Reset Logic and Data Processing
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset state
        data_out <= 16'd0;  // Clear data_out on reset
        data_lock <= 8'd0;  // Clear data_lock on reset
        flag <= 1'b0;       // Clear flag on reset
        valid_out <= 1'b0;  // Clear valid_out on reset
    end else begin
        // Step 4: Data Processing Logic
        if (valid_in) begin
            if (!flag) begin
                // First valid data received, store it and set flag
                data_lock <= data_in;  // Store the first 8-bit input
                flag <= 1'b1;          // Set flag to indicate first data is stored
                valid_out <= 1'b0;     // Output is not valid yet
            end else begin
                // Second valid data received, concatenate and output
                data_out <= {data_lock, data_in}; // Concatenate 8-bit data_lock and 8-bit data_in
                valid_out <= 1'b1;     // Set valid_out to indicate valid output
                flag <= 1'b0;          // Reset flag for next set of inputs
            end
        end else begin
            // If valid_in is low, keep valid_out low
            valid_out <= 1'b0;         // Ensure valid_out is low if no valid input
        end
    end
end

endmodule