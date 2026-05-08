// Step 1: Define the states of the finite state machine
typedef enum {WALK_LEFT, WALK_RIGHT, FALLING, DIGGING} state_t;

// Step 2: Define the parameters for the module
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

// Step 3: Define the output signals
reg [1:0] state; // current state
reg prev_state; // previous state

// Step 4: Implement the asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin // asynchronous reset
        // Step 1: Reset the state machine to WALK_LEFT
        state <= WALK_LEFT;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        digging <= 1'b0;
        prev_state <= WALK_LEFT; // Initialize prev_state to WALK_LEFT
    end else begin
        // Step 5: Implement the sequential logic
        case (state)
            WALK_LEFT: begin
                // Step 5.1: Check for bump_left and transition to WALK_RIGHT
                if (bump_left) begin
                    state <= WALK_RIGHT;
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                end
                // Step 5.2: Check for dig and transition to DIGGING
                else if (dig && ground) begin
                    state <= DIGGING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    digging <= 1'b1;
                end
                // Step 5.3: Check for ground and transition to FALLING
                else if (!ground) begin
                    state <= FALLING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                end
            end
            WALK_RIGHT: begin
                // Step 5.4: Check for bump_right and transition to WALK_LEFT
                if (bump_right) begin
                    state <= WALK_LEFT;
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                end
                // Step 5.5: Check for dig and transition to DIGGING
                else if (dig && ground) begin
                    state <= DIGGING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    digging <= 1'b1;
                end
                // Step 5.6: Check for ground and transition to FALLING
                else if (!ground) begin
                    state <= FALLING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                end
            end
            FALLING: begin
                // Step 5.7: Check for ground and transition to previous walking state
                if (ground) begin
                    if (prev_state == WALK_LEFT) begin
                        state <= WALK_LEFT;
                        walk_left <= 1'b1;
                        walk_right <= 1'b0;
                        aaah <= 1'b0;
                    end else begin
                        state <= WALK_RIGHT;
                        walk_left <= 1'b0;
                        walk_right <= 1'b1;
                        aaah <= 1'b0;
                    end
                end
                // Step 5.8: Ignore bump_left and bump_right while falling
                else if (bump_left || bump_right) begin
                    // Do nothing
                end
                // Step 5.9: Ignore dig while falling
                else if (dig) begin
                    // Do nothing
                end
            end
            DIGGING: begin
                // Step 5.10: Check for ground and transition to FALLING
                if (!ground) begin
                    state <= FALLING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                    digging <= 1'b0;
                end
                // Step 5.11: Ignore bump_left and bump_right while digging
                else if (bump_left || bump_right) begin
                    // Do nothing
                end
            end
            default: begin
                state <= WALK_LEFT;
                walk_left <= 1'b1;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
        endcase
        // Step 6: Update previous state
        prev_state <= state;
    end
end

// Fix 1: Initialize prev_state to WALK_LEFT in the asynchronous reset block
// Fix 2: Ignore bump_left and bump_right while falling
// Fix 3: Ignore dig while falling
// Fix 4: Ignore bump_left and bump_right while digging
// Fix 5: Transition to previous walking state when ground reappears while falling
// Fix 6: Transition to FALLING when ground disappears while digging

endmodule