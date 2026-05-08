// Module Declaration: Step 1
module JC_counter(
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Register Declaration: Step 2
reg [63:0] Q;

// Reset Condition: Step 3
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset condition
    if (!rst_n) begin
        // Reset the counter value Q to 0
        Q <= 64'd0;
    end else begin
        // Step 4: Counter Update
        // Check the least significant bit Q[0]
        if (Q[0] == 1'b0) begin
            // Increment the counter by shifting the current value Q[63:1] to the right and appending a 1 at the most significant bit position: Step 4
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Decrement the counter by shifting the current value Q[63:1] to the right and appending a 0 at the most significant bit position: Step 4
            Q <= {1'b0, Q[63:1]};
        end
    end
end

// Output Assignment: Step 5
// The output Q is already assigned in the always block above

endmodule