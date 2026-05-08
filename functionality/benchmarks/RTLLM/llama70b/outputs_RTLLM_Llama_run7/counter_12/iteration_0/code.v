module counter_12 (
    input rst_n, 
    input clk, 
    input valid_count, 
    output reg [3:0] out
);

// Step 1: Declare the module and input/output ports
// The module name is counter_12 with input ports rst_n, clk, and valid_count, and output port out.

// Step 2: Declare the output register
// Declare a 4-bit output register out to store the current count value.
reg [3:0] temp_out; // Temporary register for counting

// Step 3: Implement the reset logic
// Check if the reset signal rst_n is active (i.e., !rst_n).
// If the reset signal is active, reset the output register out to 0.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Reset condition
        // Step 3: Reset the output register to 0
        out <= 4'b0000;
    end
    else if (valid_count) begin // Counting condition
        // Step 4: Implement the counting logic
        if (out == 4'd11) begin // Maximum count value
            // Wrap around and reset the output register to 0
            out <= 4'b0000;
        end
        else begin
            // Increment the output register by 1
            out <= out + 1;
        end
    end
    // If valid_count is 0, the counter will stop, and the output register out remains unchanged
    // This is already handled by the else condition above
end

// No need for Step 5: Implement the clock edge detection as it is already handled by the always block

endmodule