// Step 1: Define the states of the finite state machine
parameter WALK_LEFT = 2'd0;
parameter WALK_RIGHT = 2'd1;
parameter FALLING = 2'd2;
parameter DIGGING = 2'd3;

module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging
);

// Step 2: Determine the state transitions
reg [1:0] state; // Current state
reg [1:0] next_state; // Next state
reg [1:0] prev_state; // Previous state to keep track of walking direction

// Step 3: Implement the state machine logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 7: Reset the state machine
        state <= WALK_LEFT;
        prev_state <= WALK_LEFT;
    end else begin
        // Step 3: Implement the state machine logic
        case (state)
            WALK_LEFT: begin
                if (bump_left) begin
                    // Switch direction when bumped on the left
                    next_state <= WALK_RIGHT;
                end else if (bump_right) begin
                    // Switch direction when bumped on the right
                    next_state <= WALK_LEFT;
                end else if (~ground) begin
                    // Start falling when ground disappears
                    next_state <= FALLING;
                end else if (dig) begin
                    // Start digging when dig signal is high
                    next_state <= DIGGING;
                end else begin
                    // Stay in the same state if no conditions are met
                    next_state <= WALK_LEFT;
                end
            end
            WALK_RIGHT: begin
                if (bump_right) begin
                    // Switch direction when bumped on the right
                    next_state <= WALK_LEFT;
                end else if (bump_left) begin
                    // Switch direction when bumped on the left
                    next_state <= WALK_RIGHT;
                end else if (~ground) begin
                    // Start falling when ground disappears
                    next_state <= FALLING;
                end else if (dig) begin
                    // Start digging when dig signal is high
                    next_state <= DIGGING;
                end else begin
                    // Stay in the same state if no conditions are met
                    next_state <= WALK_RIGHT;
                end
            end
            FALLING: begin
                if (ground) begin
                    // Resume walking in the same direction as before the fall
                    if (prev_state == WALK_LEFT) begin
                        next_state <= WALK_LEFT;
                    end else begin
                        next_state <= WALK_RIGHT;
                    end
                end else begin
                    // Stay in the falling state if ground is still low
                    next_state <= FALLING;
                end
            end
            DIGGING: begin
                if (~ground) begin
                    // Stop digging and start falling when ground disappears
                    next_state <= FALLING;
                end else begin
                    // Stay in the digging state if ground is still high
                    next_state <= DIGGING;
                end
            end
        endcase
        state <= next_state;
        // Update previous state to keep track of walking direction
        prev_state <= state;
    end
end

// Step 4: Handle the ground and digging conditions
always @(posedge clk) begin
    if (~ground) begin
        // Set aaah to 1 when ground disappears
        aaah <= 1'b1;
    end else begin
        // Set aaah to 0 when ground is high
        aaah <= 1'b0;
    end
end

always @(posedge clk) begin
    if (state == DIGGING) begin
        // Set digging to 1 when in the digging state
        digging <= 1'b1;
    end else begin
        // Set digging to 0 when not in the digging state
        digging <= 1'b0;
    end
end

// Step 5: Handle the bump conditions
// No need for separate always block, handled in state machine logic

// Step 6: Implement the output logic
assign walk_left = (state == WALK_LEFT) ? 1'b1 : 1'b0;
assign walk_right = (state == WALK_RIGHT) ? 1'b1 : 1'b0;

endmodule