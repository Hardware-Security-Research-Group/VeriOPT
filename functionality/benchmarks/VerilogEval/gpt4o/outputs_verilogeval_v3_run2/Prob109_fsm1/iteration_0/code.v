module TopModule (
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Parameters for state encoding
parameter STATE_A = 1'b0;
parameter STATE_B = 1'b1;

// Registers to hold the current and next state
reg state;
reg next_state;

// Step 2: State Register Logic
// This always block updates the current state on the positive edge of the clock
// or asynchronously resets the state to STATE_B if areset is high.
always @(posedge clk or posedge areset) begin
    // Substep 2a: If areset is high, set state to STATE_B
    if (areset) begin
        state <= STATE_B;
    end else begin
        // Substep 2b: Otherwise, update state with next_state
        state <= next_state;
    end
end

// Step 3: Next State Logic
// This always block determines the next state based on the current state and input 'in'.
always @(*) begin
    // Substep 3a: If the current state is STATE_A
    if (state == STATE_A) begin
        if (in == 1'b0) begin
            next_state = STATE_B; // Transition to STATE_B on in == 0
        end else begin
            next_state = STATE_A; // Stay in STATE_A on in == 1
        end
    end
    // Substep 3b: If the current state is STATE_B
    else if (state == STATE_B) begin
        if (in == 1'b0) begin
            next_state = STATE_A; // Transition to STATE_A on in == 0
        end else begin
            next_state = STATE_B; // Stay in STATE_B on in == 1
        end
    end
end

// Step 4: Output Logic
// Determine the output 'out' based on the current state.
always @(*) begin
    // Substep 4a: If state is STATE_A, set out to 0
    if (state == STATE_A) begin
        out = 1'b0;
    end
    // Substep 4b: If state is STATE_B, set out to 1
    else if (state == STATE_B) begin
        out = 1'b1;
    end
end

endmodule