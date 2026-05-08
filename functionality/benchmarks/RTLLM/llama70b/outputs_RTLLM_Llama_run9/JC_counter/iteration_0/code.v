module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 1: Declare the module and its ports
// The module JC_counter is declared with input ports clk and rst_n, and output port Q.

// Step 2: Initialize the counter
// Initialize the counter value Q to 0 when the reset signal rst_n is low.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the counter value Q to 0
        Q <= 64'd0;
    end else begin
        // Step 3: Update the counter value
        // On every rising edge of the clock signal clk or the falling edge of the reset signal rst_n, update the counter value Q.
        if (Q[0] == 1'b0) begin
            // Step 4: Increment the counter
            // If Q[0] is 0, shift the current value Q[63:1] to the right and append a 1 at the most significant bit position.
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Step 5: Decrement the counter
            // If Q[0] is 1, shift the current value Q[63:1] to the right and append a 0 at the most significant bit position.
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule