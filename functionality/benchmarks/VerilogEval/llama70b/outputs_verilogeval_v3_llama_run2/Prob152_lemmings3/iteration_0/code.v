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

// Step 3: Implement the output logic
always @(*) begin
    // Default output values
    walk_left = 1'b0;
    walk_right = 1'b0;
    aaah = 1'b0;
    digging = 1'b0;

    // Output logic for each state
    case (state)
        WALK_LEFT: begin
            walk_left = 1'b1;
            if (dig && ground) digging = 1'b1;
        end
        WALK_RIGHT: begin
            walk_right = 1'b1;
            if (dig && ground) digging = 1'b1;
        end
        FALLING: begin
            aaah = 1'b1;
        end
        DIGGING: begin
            digging = 1'b1;
        end
    endcase
end

// Step 4: Handle asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the state machine to walk left
        state <= WALK_LEFT;
    end else begin
        // Update the state register based on the current state and input signals
        state <= next_state;
    end
end

// Step 5: Implement the sequential logic
always @(*) begin
    // Default next state value
    next_state = state;

    // State transition logic
    case (state)
        WALK_LEFT: begin
            if (bump_left) next_state = WALK_RIGHT;
            else if (bump_right) next_state = WALK_RIGHT;
            else if (!ground) next_state = FALLING;
            else if (dig) next_state = DIGGING;
        end
        WALK_RIGHT: begin
            if (bump_right) next_state = WALK_LEFT;
            else if (bump_left) next_state = WALK_LEFT;
            else if (!ground) next_state = FALLING;
            else if (dig) next_state = DIGGING;
        end
        FALLING: begin
            if (ground) next_state = WALK_LEFT;
        end
        DIGGING: begin
            if (!ground) next_state = FALLING;
        end
    endcase
end

endmodule