// Step 1: Define the states of the finite state machine
parameter WALK_LEFT = 2'd0;
parameter WALK_RIGHT = 2'd1;
parameter FALLING = 2'd2;
parameter DIGGING = 2'd3;

// Step 6: Define the input and output ports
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

// Step 2: Determine the state transition logic
reg [1:0] state;
reg [1:0] next_state;
reg [1:0] prev_state; // Added to keep track of previous state

// Initialize next_state to avoid undefined value
initial next_state = WALK_LEFT;

// Step 3: Implement the output logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the state machine to walk left
        state <= WALK_LEFT;
        prev_state <= WALK_LEFT;
        // Reset the outputs
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        digging <= 1'b0;
    end else begin
        // Update the state register based on the current state and input signals
        state <= next_state;
        prev_state <= state;
        
        // Update output signals based on next state
        if (next_state == WALK_LEFT) begin
            // Fix: Set walk_left to 1 and walk_right to 0 when in WALK_LEFT state
            walk_left <= 1'b1;
            walk_right <= 1'b0;
        end else if (next_state == WALK_RIGHT) begin
            // Fix: Set walk_left to 0 and walk_right to 1 when in WALK_RIGHT state
            walk_left <= 1'b0;
            walk_right <= 1'b1;
        end else begin
            // Fix: Set walk_left and walk_right to 0 when not in WALK_LEFT or WALK_RIGHT state
            walk_left <= 1'b0;
            walk_right <= 1'b0;
        end
        
        // Fix: Set aaah to 1 when in FALLING state
        if (next_state == FALLING) begin
            aaah <= 1'b1;
        end else begin
            // Fix: Set aaah to 0 when not in FALLING state
            aaah <= 1'b0;
        end
        
        // Fix: Set digging to 1 when in DIGGING state
        if (next_state == DIGGING) begin
            digging <= 1'b1;
        end else begin
            // Fix: Set digging to 0 when not in DIGGING state
            digging <= 1'b0;
        end
    end
end

// Step 5: Implement the sequential logic
always @(*) begin
    // Default next state value
    next_state = state;

    // State transition logic
    case (state)
        WALK_LEFT: begin
            // Fix: Switch direction if bumped from either side
            if (bump_left || bump_right) next_state = WALK_RIGHT;
            // Fix: Fall if no ground
            else if (!ground) next_state = FALLING;
            // Fix: Start digging if dig signal is high
            else if (dig) next_state = DIGGING;
        end
        WALK_RIGHT: begin
            // Fix: Switch direction if bumped from either side
            if (bump_left || bump_right) next_state = WALK_LEFT;
            // Fix: Fall if no ground
            else if (!ground) next_state = FALLING;
            // Fix: Start digging if dig signal is high
            else if (dig) next_state = DIGGING;
        end
        FALLING: begin
            // Fix: Resume previous state if ground is available
            if (ground) next_state = prev_state;
        end
        DIGGING: begin
            // Fix: Fall if no ground
            if (!ground) next_state = FALLING;
            // Fix: Resume previous state if dig signal is low
            else if (!dig) next_state = prev_state;
        end
    endcase
end

endmodule