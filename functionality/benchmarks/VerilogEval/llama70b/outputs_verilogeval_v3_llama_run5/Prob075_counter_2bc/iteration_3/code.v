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

// Always block to implement the counter logic (step 2: Counter Increment/Decrement Logic)
always @(posedge clk) begin
    // FIX: Changed to only trigger on positive edge of clock
    // Counter increment/decrement logic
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
end

// Always block to implement the reset logic (step 4: Reset Logic)
always @(negedge areset) begin
    // FIX: Changed to only trigger on negative edge of areset
    // Asynchronous reset logic
    state <= 2'b01; // Reset the counter to 2'b01
    next_state <= 2'b01; // Reset next_state to a known value
end

// Continuous assignment to update state (step 5: Next State Logic)
always @(posedge clk) begin
    state <= next_state;
end

endmodule