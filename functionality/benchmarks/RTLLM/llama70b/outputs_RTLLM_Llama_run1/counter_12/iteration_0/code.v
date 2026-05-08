module counter_12 (
    input rst_n,
    input clk,
    input valid_count,
    output reg [3:0] out
);

// Step 1: Declare the module and its ports
// Module name: counter_12
// Input ports: rst_n, clk, valid_count
// Output port: out

// Step 2: Initialize the output register
// Declare a 4-bit output register out to store the current count value
// Initialize the output register out to 0 when the reset signal rst_n is active
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Implement the reset logic
        // Reset the output register out to 0 when the reset signal rst_n is active
        out <= 4'b0000;
    end else begin
        // Step 3: Implement the counting logic
        // Check if the valid_count signal is active (1)
        if (valid_count) begin
            // If valid_count is active, increment the output register out by 1
            // Check if the current count value out is equal to 4'd11 (maximum count value)
            if (out == 4'd11) begin
                // Wrap around and reset the output register out to 0
                out <= 4'b0000;
            end else begin
                // Increment the output register out by 1
                out <= out + 1;
            end
        end else begin
            // If valid_count is inactive (0), do not increment the output register out
            // Keep its current value unchanged
            out <= out;
        end
    end
end

endmodule