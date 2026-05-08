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

// Step 1: Define the states of the finite state machine
parameter walking_left = 2'd0;
parameter walking_right = 2'd1;
parameter falling = 2'd2;
parameter digging_state = 2'd3;

// Step 2: Determine the state transitions
reg [1:0] current_state;
reg [1:0] next_state;

// Step 3: Implement the state machine logic
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the asynchronous reset
    if (areset) begin
        current_state <= walking_left;
    end else begin
        // Transition to next state
        current_state <= next_state;
    end
end

always @(*) begin
    // Step 3: Implement the state machine logic
    case (current_state)
        walking_left: begin
            // Check for transitions from walking left state
            if (!ground) begin
                // Transition to falling state
                next_state <= falling;
            end else if (bump_left) begin
                // Transition to walking right state
                next_state <= walking_right;
            end else if (dig && ground) begin
                // Transition to digging state
                next_state <= digging_state;
            end else begin
                // Stay in walking left state
                next_state <= walking_left;
            end
        end
        walking_right: begin
            // Check for transitions from walking right state
            if (!ground) begin
                // Transition to falling state
                next_state <= falling;
            end else if (bump_right) begin
                // Transition to walking left state
                next_state <= walking_left;
            end else if (dig && ground) begin
                // Transition to digging state
                next_state <= digging_state;
            end else begin
                // Stay in walking right state
                next_state <= walking_right;
            end
        end
        falling: begin
            // Check for transitions from falling state
            if (ground) begin
                // Transition to walking left or right state based on previous direction
                // Fix: Added a variable to keep track of the previous direction
                reg [1:0] previous_direction;
                always @(posedge clk) begin
                    if (current_state == walking_left) begin
                        previous_direction <= walking_left;
                    end else if (current_state == walking_right) begin
                        previous_direction <= walking_right;
                    end
                end
                if (previous_direction == walking_left) begin
                    next_state <= walking_left;
                end else begin
                    next_state <= walking_right;
                end
            end else begin
                // Stay in falling state
                next_state <= falling;
            end
        end
        digging_state: begin
            // Check for transitions from digging state
            if (!ground) begin
                // Transition to falling state
                next_state <= falling;
            end else begin
                // Stay in digging state
                next_state <= digging_state;
            end
        end
        default: begin
            next_state <= walking_left;
        end
    endcase
end

// Step 4: Handle the output signals
always @(*) begin
    // Determine output signals based on current state
    case (current_state)
        walking_left: begin
            walk_left <= 1'b1;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        walking_right: begin
            walk_left <= 1'b0;
            walk_right <= 1'b1;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        falling: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b1;
            digging <= 1'b0;
        end
        digging_state: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b1;
        end
        default: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
    endcase
end

// Fix: Added a comment to explain the purpose of the reset signal
// The reset signal is used to reset the state machine to the initial state (walking left)

endmodule