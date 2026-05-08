module TopModule(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

// Parameter to represent the maximum value of the counter (step 1: Parameters and Registers)
parameter max_value = 2'd3;
// Parameter to represent the minimum value of the counter (step 1: Parameters and Registers)
parameter min_value = 2'd0;
// Register to store the next state value (step 1: Parameters and Registers)
reg [1:0] next_state;

// Always block to implement the reset logic and the counter logic (step 2: Reset Logic and Counter Increment/Decrement Logic)
always @(posedge clk or negedge areset) begin
    // Asynchronous reset logic (step 2a: Reset Logic) - FIX: Added reset of next_state to a known value
    if (!areset) begin
        state <= 2'b01; // Reset the counter to 2'b01
        next_state <= 2'b01; // Reset next_state to a known value - FIX
    end else begin
        // Counter increment/decrement logic (step 2b: Counter Increment/Decrement Logic)
        if (train_valid) begin
            // Increment logic (step 2b1: Increment Logic)
            if (train_taken) begin
                // Saturate at max value (step 3: Saturating Counter Logic)
                if (state == max_value) begin
                    next_state <= max_value; // Saturate at max value
                end else begin
                    next_state <= state + 1; // Increment the counter
                end
            end else begin
                // Decrement logic (step 2b2: Decrement Logic)
                // Saturate at min value (step 3: Saturating Counter Logic)
                if (state == min_value) begin
                    next_state <= min_value; // Saturate at min value
                end else begin
                    next_state <= state - 1; // Decrement the counter
                end
            end
        end else begin
            // Keep counter unchanged (step 2c: Keep Counter Unchanged)
            next_state <= state;
        end
        // Assign the next state value to the current state (step 4: Next State Logic)
        state <= next_state;
    end
end

// Assign the state output to the current state value (step 5: Output Logic)
// assign state = next_state; // Not needed as state is already assigned in the always block

endmodule