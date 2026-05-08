module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

// Step 1: Define the states of the finite state machine
parameter WALK_LEFT = 2'b00;
parameter WALK_RIGHT = 2'b01;
parameter FALLING = 2'b10;

// Step 2: Declare the current state and next state registers
reg [1:0] current_state;
reg [1:0] next_state;
reg [1:0] previous_state; // Added previous_state register to keep track of the previous state

// Step 3: Initialize the current state to WALK_LEFT on reset
always @(posedge areset or posedge clk) begin
    // Step 3a: Reset the current state to WALK_LEFT on positive edge of areset
    if (areset) begin
        current_state <= WALK_LEFT;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        previous_state <= WALK_LEFT; // Initialize previous_state to WALK_LEFT
    end
    // Step 3b: Update the current state on positive edge of clk
    else begin
        current_state <= next_state;
        // Step 3c: Update the output signals based on the current state
        case (current_state)
            WALK_LEFT: begin
                walk_left <= 1'b1;
                walk_right <= 1'b0;
                aaah <= 1'b0;
            end
            WALK_RIGHT: begin
                walk_left <= 1'b0;
                walk_right <= 1'b1;
                aaah <= 1'b0;
            end
            FALLING: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b1;
            end
        endcase
        previous_state <= current_state; // Update previous_state
    end
end

// Fix 1: Make the reset asynchronous by moving the reset logic outside the always @(posedge clk) block
always @(posedge areset) begin
    // Reset the current state to WALK_LEFT on positive edge of areset
    current_state <= WALK_LEFT;
    walk_left <= 1'b1;
    walk_right <= 1'b0;
    aaah <= 1'b0;
    previous_state <= WALK_LEFT; // Initialize previous_state to WALK_LEFT
end

// Step 4: Determine the next state based on the current state and inputs
always @(*) begin
    // Step 4a: Default next state is the current state
    next_state = current_state;
    // Step 4b: Check for bump_left and bump_right
    if (bump_left && bump_right) begin
        // Step 4c: If both bump_left and bump_right are high, switch direction
        case (current_state)
            WALK_LEFT: next_state = WALK_RIGHT;
            WALK_RIGHT: next_state = WALK_LEFT;
            FALLING: next_state = current_state; // Do not change direction if falling
        endcase
    end
    else if (bump_left) begin
        // Step 4d: If bump_left is high, switch to WALK_RIGHT
        next_state = WALK_RIGHT;
    end
    else if (bump_right) begin
        // Step 4e: If bump_right is high, switch to WALK_LEFT
        next_state = WALK_LEFT;
    end
    // Step 4f: Check for ground
    if (!ground) begin
        // Step 4g: If ground is low, go to FALLING state
        next_state = FALLING;
    end
    else if (ground && current_state == FALLING) begin
        // Step 4h: If ground is high and current state is FALLING, restore previous direction
        case (previous_state)
            WALK_LEFT: next_state = WALK_LEFT;
            WALK_RIGHT: next_state = WALK_RIGHT;
        endcase
    end
    // Fix 2: Add additional logic to handle cases where bump_left and bump_right are both high at the same time as ground disappears or reappears
    if (bump_left && bump_right && !ground) begin
        // Do not change direction if both bump_left and bump_right are high and ground is low
        next_state = current_state;
    end
    if (bump_left && bump_right && ground) begin
        // Do not change direction if both bump_left and bump_right are high and ground is high
        next_state = current_state;
    end
end

endmodule