// Step 1: Declare the module and its ports
module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 2: Initialize the counter value
always @(posedge clk or negedge rst_n) begin
    // Implementation Step 2: If the reset signal (rst_n) is low, set the counter value (Q) to 0
    if (!rst_n) begin
        Q <= 64'd0; // Reset condition: set Q to 0
    end else begin
        // Step 3: Update the counter value
        // If the least significant bit (Q[0]) is 0, increment the counter by shifting the current value (Q[63:1]) to the right and appending a 1 at the most significant bit position
        // If the least significant bit (Q[0]) is 1, decrement the counter by shifting the current value (Q[63:1]) to the right and appending a 0 at the most significant bit position
        if (Q[0] == 1'b0) begin
            // Implementation Step 3: Increment Q
            Q <= {1'b1, Q[63:1]}; // Increment Q by shifting Q[63:1] to the right and appending a 1 at the most significant bit position
        end else begin
            // Implementation Step 3: Decrement Q
            Q <= {1'b0, Q[63:1]}; // Decrement Q by shifting Q[63:1] to the right and appending a 0 at the most significant bit position
        end
    end
end

endmodule