module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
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

// Fix: Initialize valid_out to 0 on reset
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Reset the counter, accumulated sum, and flag when rst_n is 0
        accumulated_sum <= 10'd0;
        counter <= 2'd0;
        valid_out_reg <= 1'b0;
        valid_out <= 1'b0;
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
            valid_out_reg <= 1'b0; 
        end
    end
end

// Fix: Update valid_out based on valid_out_reg
reg valid_out_next;
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        valid_out <= 1'b0;
        valid_out_next <= 1'b0;
    end else begin
        if (valid_out_reg) begin
            // Fix: Set valid_out to 1 when valid_out_reg is 1
            valid_out_next <= 1'b1;
        end else begin
            // Fix: Reset valid_out to 0 when valid_out_reg is 0
            valid_out_next <= 1'b0;
        end
        valid_out <= valid_out_next;
    end
end

// Fix: Update data_out based on valid_out
// Fix: Use non-blocking assignment for data_out
assign data_out = (valid_out) ? accumulated_sum : 10'd0;

// Fix: Add comments to explain the purpose of each section of code
// The above code implements the accumulation logic for the accu module
// It takes in data_in, valid_in, and clk as inputs and produces valid_out and data_out as outputs

endmodule