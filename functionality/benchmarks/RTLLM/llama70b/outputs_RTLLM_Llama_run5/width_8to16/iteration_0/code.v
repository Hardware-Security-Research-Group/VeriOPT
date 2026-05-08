module width_8to16(
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 2: Define Internal Registers and Wires
reg [7:0] data_lock; // Register to hold the first valid 8-bit data input
reg flag; // Flag to track whether the first data has been stored

// Step 1: Declare the Module and Parameters
// (Already done in the module declaration)

// Step 3: Implement the Logic for Data Storage and Concatenation
// Step 4: Handle the Output Valid Signal
// Step 6: Implement the Data Output Register
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 5: Reset Logic
        // Reset all internal registers to their initial states
        data_out <= 16'd0;
        data_lock <= 8'd0;
        flag <= 1'b0;
        valid_out <= 1'b0;
    end else begin
        // Check if the input data is valid and the flag is not set
        if (valid_in && !flag) begin
            // Store the first valid 8-bit data input in data_lock
            data_lock <= data_in;
            // Set the flag to indicate that the first data is stored
            flag <= 1'b1;
            // Reset the valid_out signal
            valid_out <= 1'b0;
        end else if (valid_in && flag) begin
            // Concatenate the stored data in data_lock with the current data_in
            data_out <= {data_lock, data_in};
            // Reset the flag
            flag <= 1'b0;
            // Set the valid_out signal to indicate that the output data is valid
            valid_out <= 1'b1;
        end else begin
            // If the input data is not valid or the flag is not set, reset the valid_out signal
            valid_out <= 1'b0;
        end
    end
end

endmodule