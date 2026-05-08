module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 1: Define the states
parameter STATE_WALK_LEFT = 1'b0;
parameter STATE_WALK_RIGHT = 1'b1;

// Step 2: Define the state register
reg state;

// Step 3: Implement the state machine logic
// This block will handle the state transitions based on the input signals
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the asynchronous reset logic
    if (areset) begin
        // Reset the state machine to the initial state
        state <= STATE_WALK_LEFT;
        // Step 4: Implement the output logic
        // Set the output signals based on the current state
        walk_left <= 1'b1;
        walk_right <= 1'b0;
    end else begin
        // Step 3: Implement the state machine logic
        case (state)
            STATE_WALK_LEFT: begin
                // Check the input signals to determine the next state
                if (bump_left || bump_right) begin
                    // Switch to the right state
                    state <= STATE_WALK_RIGHT;
                    // Step 4: Implement the output logic
                    // Update the output signals based on the new state
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                end else begin
                    // Stay in the left state
                    state <= STATE_WALK_LEFT;
                    // Step 4: Implement the output logic
                    // Update the output signals based on the current state
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                end
            end
            STATE_WALK_RIGHT: begin
                // Check the input signals to determine the next state
                if (bump_left || bump_right) begin
                    // Switch to the left state
                    state <= STATE_WALK_LEFT;
                    // Step 4: Implement the output logic
                    // Update the output signals based on the new state
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                end else begin
                    // Stay in the right state
                    state <= STATE_WALK_RIGHT;
                    // Step 4: Implement the output logic
                    // Update the output signals based on the current state
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                end
            end
        endcase
    end
end

// Step 6: Implement the sequential logic
// This is already implemented in the above always block

endmodule