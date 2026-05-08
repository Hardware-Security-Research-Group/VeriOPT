module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);

// Step 1: Define the module and its ports
// (Already defined above)

// Step 2: Initialize variables and counters
reg [9:0] accumulated_sum; // Initialize a register to store the accumulated sum
reg [1:0] counter; // Initialize a counter to keep track of the number of valid input data received
reg valid_out_reg; // Initialize a flag to indicate when the accumulated sum is ready to be output

// Define a 2-bit constant for the maximum value of the counter
parameter MAX_COUNTER = 2'd3;

always @(posedge clk or negedge rst_n) begin
    // Step 6: Reset logic
    if (~rst_n) begin
        // Reset the counter, accumulated sum, and flag when rst_n is 0
        accumulated_sum <= 10'd0;
        counter <= 2'd0;
        valid_out_reg <= 1'b0;
    end else begin
        // Step 3: Accumulate input data
        if (valid_in) begin
            // Add the input data to the accumulated sum
            accumulated_sum <= accumulated_sum + data_in;
            // Increment the counter for each valid input data received
            if (counter == MAX_COUNTER) begin
                counter <= 2'd0;
            end else begin
                counter <= counter + 1'b1;
            end
        end
        // If valid_in is 0, do not update the counter and accumulated sum
        else begin
            // This is a fix to handle the case where valid_in is 0
            // We do not update the counter and accumulated sum when valid_in is 0
        end

        // Step 4: Check for accumulated sum readiness
        if (counter == MAX_COUNTER) begin
            // Set the flag to indicate that the accumulated sum is ready to be output
            valid_out_reg <= 1'b1;
        end else begin
            valid_out_reg <= 1'b0;
        end

        // Step 5: Output accumulated sum and set valid_out
        if (valid_out_reg) begin
            // Reset counter and accumulated sum when output is ready
            counter <= 2'd0;
            accumulated_sum <= 10'd0;
            // Fix: Reset the valid_out_reg flag after output is ready
            valid_out_reg <= 1'b0; // This is the fix to reset the valid_out_reg flag after output is ready
        end
    end
end

// Step 5: Output accumulated sum and set valid_out
assign valid_out = valid_out_reg;
assign data_out = (valid_out_reg) ? accumulated_sum : 10'd0;

endmodule