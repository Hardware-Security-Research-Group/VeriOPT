// Step 1: Module Declaration
// Declare the module JC_counter with input ports clk and rst_n, and output port Q
module JC_counter(
    input clk, // Clock signal
    input rst_n, // Active-low reset signal
    output reg [63:0] Q // 64-bit register representing the current count value
);

// Step 2: Reset Logic
// On the negative edge of rst_n (reset signal), set the counter value Q to 0
// This ensures that when the reset signal is asserted (low), the counter is initialized to 0
always @(posedge clk or negedge rst_n) begin
    // Step 3: Counter Update Logic
    // On the positive edge of clk (clock signal), update the counter value Q based on the current state
    if (!rst_n) begin // Reset condition
        // Step 4: Reset Condition
        // Set Q to 0 on reset
        // Step 4.1: Reset Operation
        Q <= 64'd0; // Set Q to 0 on reset
    end else begin
        // Step 5: Increment Logic
        // If Q[0] is 0, increment the counter by shifting the current value of Q (excluding the least significant bit) to the right and appending a 1 at the most significant bit position
        if (Q[0] == 1'b0) begin // Increment condition
            // Step 6: Increment Operation
            // Shift right and append 1 at MSB
            Q <= {1'b1, Q[63:1]}; // Shift right and append 1 at MSB
        end else begin // Decrement condition
            // Step 7: Decrement Logic
            // If Q[0] is 1, decrement the counter by shifting the current value of Q (excluding the least significant bit) to the right and appending a 0 at the most significant bit position
            // Step 8: Decrement Operation
            // Shift right and append 0 at MSB
            Q <= {1'b0, Q[63:1]}; // Shift right and append 0 at MSB
        end
    end
end

endmodule