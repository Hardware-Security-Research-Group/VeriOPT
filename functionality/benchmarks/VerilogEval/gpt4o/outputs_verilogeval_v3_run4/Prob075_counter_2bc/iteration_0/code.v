module TopModule (
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

// Step 2: State Register
// Declare a 2-bit register to store the current state of the counter
reg [1:0] state;

// Step 3: Reset Logic
// Implement asynchronous reset logic
always @(posedge areset or posedge clk) begin
    if (areset) begin
        // If areset is high, set state to 2'b01 (weakly not-taken)
        state <= 2'b01;
    end else begin
        // Step 4: Counter Logic
        // Implement counter logic on positive edge of the clock
        if (train_valid) begin
            if (train_taken) begin
                // If train_taken is 1 and state is less than 3, increment the state
                if (state < 2'b11) begin
                    state <= state + 2'b01;
                end
            end else begin
                // If train_taken is 0 and state is greater than 0, decrement the state
                if (state > 2'b00) begin
                    state <= state - 2'b01;
                end
            end
        end
        // If train_valid is 0, keep the state unchanged
    end
end

// Step 5: Output Assignment
// The state register is directly assigned to the output state
// (This is already achieved by declaring state as an output reg)

endmodule