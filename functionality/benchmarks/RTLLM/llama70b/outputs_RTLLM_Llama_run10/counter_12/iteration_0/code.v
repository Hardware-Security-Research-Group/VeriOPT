module counter_12 (
    input rst_n, 
    input clk, 
    input valid_count,
    output reg [3:0] out
);

// Step 1: Declare the module and its ports
// The module name is counter_12, and the ports are rst_n, clk, valid_count, and out

// Step 2: Initialize the counter
// If the reset signal rst_n is active (low), reset the counter to 0 by assigning 4'b0000 to the out register
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the counter to 0
        out <= 4'b0000; // Step 2: Reset the counter
    end else begin
        // Step 3: Implement the counting logic
        if (valid_count) begin
            // Check if the current count value is equal to 4'd11 (maximum count value)
            if (out == 4'd11) begin
                // Wrap around and reset the counter to 0
                out <= 4'b0000; // Step 3: Wrap around and reset the counter
            end else begin
                // Increment the counter
                out <= out + 1; // Step 3: Increment the counter
            end
        end else begin
            // Step 4: Handle the case when valid_count is 0
            // The counter should stop, and the out register remains unchanged
            // No need to do anything, as the out register will keep its current value
        end
    end
end

// Step 5: Use an always block to implement the counter logic
// The always block is sensitive to the positive edge of the clock signal (posedge clk) and the negative edge of the reset signal (negedge rst_n)
// This is already implemented in the above always block

endmodule