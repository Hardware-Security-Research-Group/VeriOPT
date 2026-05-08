module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 1: Declare the module and its ports
// The module JC_counter is declared with input ports clk and rst_n, and output port Q

// Step 2: Initialize the counter value
// On every rising edge of the clock signal (clk) or the falling edge of the reset signal (rst_n), the counter value is updated
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // If the reset signal (rst_n) is low, indicating a reset condition, the counter value (Q) is set to 0
        Q <= 64'd0; // Step 2: Initialize the counter value to 0 on reset
    end else begin
        // Step 3: Update the counter value based on the least significant bit
        // If the least significant bit (Q[0]) is 0, the counter increments by shifting the current value (Q[63:1]) to the right and appending a 1 at the most significant bit position
        if (Q[0] == 1'b0) begin
            // Step 4: Increment the counter value
            Q <= {1'b1, Q[63:1]}; // Step 4: Increment the counter value by shifting Q[63:1] to the right and appending a 1
        end else begin
            // Step 4: Decrement the counter value
            Q <= {1'b0, Q[63:1]}; // Step 4: Decrement the counter value by shifting Q[63:1] to the right and appending a 0
        end
    end
end

// Step 5: Assign the updated counter value to the output port
// The updated counter value is already assigned to the output port Q in the previous step

endmodule