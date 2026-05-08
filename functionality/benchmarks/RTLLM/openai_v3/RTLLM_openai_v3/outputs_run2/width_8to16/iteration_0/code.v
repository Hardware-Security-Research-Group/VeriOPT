`timescale 1ns/1ns

module width_8to16 (
    input clk,           // Clock signal
    input rst_n,         // Active-low reset
    input valid_in,      // Input validity signal
    input [7:0] data_in, // 8-bit input data
    output reg valid_out, // Output validity signal
    output reg [15:0] data_out // 16-bit output data
);

    // Internal registers
    reg [7:0] data_lock; // To temporarily store the first 8-bit data
    reg flag; // To indicate if the first 8-bit data has been received

    // always block triggered on positive edge of clk or negative edge of rst_n
    always @(posedge clk or negedge rst_n) begin
        // Step 2: Reset Logic
        if (!rst_n) begin
            data_lock <= 8'b0; // Clear data_lock on reset
            flag <= 1'b0; // Clear flag on reset
            data_out <= 16'b0; // Clear data_out on reset
            valid_out <= 1'b0; // Clear valid_out on reset
        end else if (valid_in) begin
            // Step 3: Data Handling Logic
            if (!flag) begin
                // Store the first 8-bit data and set the flag
                data_lock <= data_in;
                flag <= 1'b1; // Set flag indicating first data stored
                valid_out <= 1'b0; // Ensure valid_out is low initially
            end else begin
                // Concatenate and output the 16-bit data
                data_out <= {data_lock, data_in}; // Concatenate stored and new data
                valid_out <= 1'b1; // Set valid_out indicating valid data
                flag <= 1'b0; // Clear flag after output
            end
        end else begin
            // Step 5: Ensure Output Validity
            valid_out <= 1'b0; // Ensure valid_out is low if no valid input
        end
    end

endmodule