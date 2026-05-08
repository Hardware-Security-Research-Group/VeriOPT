module counter_12(
    input rst_n, 
    input clk, 
    input valid_count,
    output reg [3:0] out
);
    
    // Step 1: Declare the module and its ports
    // This step is already implemented in the module definition above
    
    // Step 2: Define the reset logic
    // Check if the reset signal is active and reset the counter to 0
    always @(posedge clk or negedge rst_n) begin
        // Step 2: Reset logic
        if (!rst_n) begin
            // Reset the counter to 0 when the reset signal is active
            out <= 4'b0000;
        end
        // Step 3: Define the counting logic
        else begin
            // Step 3a: Check if the valid_count signal is active
            if (valid_count) begin
                // Step 3b: Check if the current count value is equal to 4'd11 (maximum count value)
                if (out == 4'd11) begin
                    // Wrap around and reset the counter to 0
                    out <= 4'b0000;
                end
                else begin
                    // Increment the counter
                    out <= out + 1;
                end
            end
            // Step 3c: If valid_count is 0, out remains unchanged
            else begin
                // Do nothing, out remains the same
            end
        end
    end
    
    // Step 4: Define the clocked logic
    // This step is already implemented in the always block above
    // The always block is sensitive to the positive edge of the clock signal and the negative edge of the reset signal
    
    // Step 5: Assign the output
    // This step is already implemented in the always block above
    // The output is assigned inside the always block

endmodule