module counter_12 (
    input rst_n,
    input clk,
    input valid_count,
    output reg [3:0] out
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Initialize the output register
// (Initialized in the always block)

// Step 3: Implement the counting logic
// Step 4: Implement the reset logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement the reset logic
    if (!rst_n) begin
        // Reset the output register to 0 when reset signal is active
        out <= 4'b0000; 
    end else begin
        // Step 3: Implement the counting logic
        if (valid_count) begin
            // Check if the current count value is equal to 4'd11 (maximum count value)
            if (out == 4'd11) begin
                // Wrap around and reset to 0
                out <= 4'b0000; 
            end else begin
                // Increment the output register by 1
                out <= out + 1; 
            end
        end else begin
            // Do nothing, counter is paused
        end
    end
end

endmodule