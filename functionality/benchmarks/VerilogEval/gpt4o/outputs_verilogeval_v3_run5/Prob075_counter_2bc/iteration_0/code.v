module TopModule (
    input clk,          // Clock signal
    input areset,       // Asynchronous reset (active high)
    input train_valid,  // Training valid signal
    input train_taken,  // Training taken signal
    output reg [1:0] state // 2-bit output state (saturating counter)
);

    // Step 3: Asynchronous Reset
    // Check for asynchronous reset and set state to weakly not-taken (2'b01)
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= 2'b01; // Reset the counter to weakly not-taken
        end else begin
            // Step 4: Counter Logic
            // Check if train_valid is 1 to modify the counter
            if (train_valid) begin
                // Increment the counter if train_taken is 1 and state < 3
                if (train_taken && state < 2'b11) begin
                    state <= state + 1;
                end
                // Decrement the counter if train_taken is 0 and state > 0
                else if (!train_taken && state > 2'b00) begin
                    state <= state - 1;
                end
                // If train_valid is 0, keep the state unchanged
            end
        end
    end

    // Step 5: Output Assignment
    // The output state is directly assigned to the state register
    // (This is implicit by having 'state' declared as output reg)

endmodule