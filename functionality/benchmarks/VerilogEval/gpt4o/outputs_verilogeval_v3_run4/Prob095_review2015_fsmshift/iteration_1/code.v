module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

// Define States
parameter IDLE = 1'b0, ASSERT = 1'b1;

// Declare Registers
reg state, next_state;
reg [2:0] counter; // 3-bit counter for counting 4 cycles

// Step 3: State Transition Logic
// Fix: Ensure synchronous reset and correct state transition
always @(posedge clk) begin
    if (reset) begin
        // On reset, move to ASSERT state and reset counter
        state <= ASSERT;
        counter <= 3'd0;
    end else begin
        state <= next_state; // Transition to next state
    end
end

// Step 4: Next State Logic
// Fix: Correct state transitions based on reset and counter
always @(*) begin
    next_state = state; // Default to current state
    case (state)
        IDLE: begin
            if (reset) begin
                // Transition to ASSERT on reset
                next_state = ASSERT;
            end
        end
        ASSERT: begin
            if (counter < 4) begin
                // Stay in ASSERT if counter is less than 4
                next_state = ASSERT;
            end else begin
                // Transition to IDLE after 4 cycles
                next_state = IDLE;
            end
        end
    endcase
end

// Step 5: Output Logic
// Fix: Assert shift_ena only in ASSERT state
always @(*) begin
    shift_ena = (state == ASSERT); // Assert shift_ena in ASSERT state
end

// Step 6: Counter Logic
// Fix: Ensure counter increments correctly and resets appropriately
always @(posedge clk) begin
    if (reset || state == IDLE) begin
        // Reset counter on reset or when in IDLE
        counter <= 3'd0;
    end else if (state == ASSERT) begin
        // Increment counter in ASSERT state
        counter <= counter + 1'b1;
    end
end

endmodule