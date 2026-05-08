// Module Declaration: Step 1
module JC_counter(
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Reset Condition and Counter Update: Step 3 and Step 4
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset condition
    if (!rst_n) begin
        // Reset the counter value Q to 0: Fix - Removed the reg declaration for Q
        // This was causing the error because Q was already declared as an output port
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

endmodule