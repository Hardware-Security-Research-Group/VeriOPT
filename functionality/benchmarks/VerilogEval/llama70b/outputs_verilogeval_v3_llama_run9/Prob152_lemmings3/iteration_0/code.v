// Step 1: Define the states of the finite state machine
`define WALK_LEFT 2'd0
`define WALK_RIGHT 2'd1
`define FALLING 2'd2
`define DIGGING 2'd3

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

// Step 2: Define the state transitions
reg [1:0] current_state;
reg [1:0] next_state;
reg direction; // 0 for left, 1 for right

// Step 3: Define the output signals
always @(*) begin
    // walk_left: 1 if the Lemming is walking left, 0 otherwise.
    walk_left = (current_state == `WALK_LEFT) ? 1'b1 : 1'b0;
    // walk_right: 1 if the Lemming is walking right, 0 otherwise.
    walk_right = (current_state == `WALK_RIGHT) ? 1'b1 : 1'b0;
    // aaah: 1 if the Lemming is falling, 0 otherwise.
    aaah = (current_state == `FALLING) ? 1'b1 : 1'b0;
    // digging: 1 if the Lemming is digging, 0 otherwise.
    digging = (current_state == `DIGGING) ? 1'b1 : 1'b0;
end

// Step 4: Implement the state machine
always @(*) begin
    // Initialize next_state to current_state
    next_state = current_state;

    // State transitions
    case (current_state)
        `WALK_LEFT: begin
            // If bump_left is 1, switch to walking right
            if (bump_left) next_state = `WALK_RIGHT;
            // If ground is 0, switch to falling
            else if (!ground) next_state = `FALLING;
            // If dig is 1, switch to digging
            else if (dig) next_state = `DIGGING;
        end
        `WALK_RIGHT: begin
            // If bump_right is 1, switch to walking left
            if (bump_right) next_state = `WALK_LEFT;
            // If ground is 0, switch to falling
            else if (!ground) next_state = `FALLING;
            // If dig is 1, switch to digging
            else if (dig) next_state = `DIGGING;
        end
        `FALLING: begin
            // If ground is 1, switch to walking in the same direction as before the fall
            if (ground) next_state = (direction == 1'b0) ? `WALK_LEFT : `WALK_RIGHT;
        end
        `DIGGING: begin
            // If ground is 0, switch to falling
            if (!ground) next_state = `FALLING;
        end
    endcase
end

// Step 5: Handle the asynchronous reset
always @(posedge areset or posedge clk) begin
    if (areset) begin
        // Reset the state machine to WALK_LEFT
        current_state <= `WALK_LEFT;
        direction <= 1'b0; // Initialize direction to left
    end else begin
        // Update the current_state and direction
        current_state <= next_state;
        // Update direction based on current_state
        case (next_state)
            `WALK_LEFT: direction <= 1'b0;
            `WALK_RIGHT: direction <= 1'b1;
            default: direction <= direction;
        endcase
    end
end

endmodule