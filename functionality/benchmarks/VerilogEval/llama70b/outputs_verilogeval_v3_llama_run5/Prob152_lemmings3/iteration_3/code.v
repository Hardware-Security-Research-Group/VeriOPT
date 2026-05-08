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
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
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
        // Fix: Update the state variable correctly
        state <= next_state;
        // Update previous state to keep track of walking direction
        prev_state <= state;
    end
end

// Step 4: Handle the ground and digging conditions
always @(posedge clk) begin
    case (state)
        FALLING: begin
            // Set aaah to 1 when in the falling state
            aaah <= 1'b1;
        end
        default: begin
            // Fix: Set aaah to 0 when not in the falling state
            aaah <= 1'b0;
        end
    endcase
    case (state)
        DIGGING: begin
            // Set digging to 1 when in the digging state
            digging <= 1'b1;
        end
        default: begin
            // Fix: Set digging to 0 when not in the digging state
            digging <= 1'b0;
        end
    endcase
end

// Step 5: Handle the bump conditions
// No need for separate always block, handled in state machine logic

// Step 6: Implement the output logic
always @(posedge clk) begin
    case (state)
        WALK_LEFT: begin
            // Set walk_left to 1 and walk_right to 0 when in the walking left state
            walk_left <= 1'b1;
            walk_right <= 1'b0;
        end
        WALK_RIGHT: begin
            // Set walk_left to 0 and walk_right to 1 when in the walking right state
            walk_left <= 1'b0;
            walk_right <= 1'b1;
        end
        default: begin
            // Fix: Set walk_left and walk_right to 0 when not in a walking state
            walk_left <= 1'b0;
            walk_right <= 1'b0;
        end
    endcase
end

// Fix: Added an initial block to initialize the variables
initial begin
    state <= WALK_LEFT;
    prev_state <= WALK_LEFT;
    walk_left <= 1'b0;
    walk_right <= 1'b0;
    aaah <= 1'b0;
    digging <= 1'b0;
end

endmodule