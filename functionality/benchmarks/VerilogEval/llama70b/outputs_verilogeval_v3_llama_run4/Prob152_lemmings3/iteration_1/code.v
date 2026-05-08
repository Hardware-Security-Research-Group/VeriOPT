// Define the possible states of the Lemming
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

parameter WALK_LEFT = 2'd0;
parameter WALK_RIGHT = 2'd1;
parameter FALLING = 2'd2;
parameter DIGGING = 2'd3;

// Define the state register
reg [1:0] state; // current state of the Lemming
reg [1:0] next_state; // next state of the Lemming
reg prev_state; // previous state of the Lemming

// Step 3: Implement the State Machine
always @(posedge clk or posedge areset) begin
    // Step 5: Handle Asynchronous Reset
    if (areset) begin
        state <= WALK_LEFT; // reset to walk left state
        prev_state <= WALK_LEFT; // reset previous state to walk left
    end else begin
        // Update the state based on the current state and input conditions
        state <= next_state;
        prev_state <= state; // update previous state
    end
end

// Step 4: Implement the Output Logic
always @(*) begin
    // Initialize output signals to 0
    walk_left = 1'b0;
    walk_right = 1'b0;
    aaah = 1'b0;
    digging = 1'b0;

    // Generate output signals based on the current state
    case (state)
        WALK_LEFT: begin
            walk_left = 1'b1;
            if (dig && ground) begin
                // Fix: Added a check to ensure digging only happens when ground is present
                next_state = DIGGING;
            end else if (!ground) begin
                // Fix: Added a condition to handle falling when ground is not present
                next_state = FALLING;
            end else if (bump_left) begin
                // Fix: Added a check to handle bump_left when walking left
                next_state = WALK_RIGHT;
            end else if (bump_right) begin
                // Fix: Added a check to handle bump_right when walking left
                next_state = WALK_LEFT;
            end else begin
                next_state = WALK_LEFT;
            end
        end
        WALK_RIGHT: begin
            walk_right = 1'b1;
            if (dig && ground) begin
                // Fix: Added a check to ensure digging only happens when ground is present
                next_state = DIGGING;
            end else if (!ground) begin
                // Fix: Added a condition to handle falling when ground is not present
                next_state = FALLING;
            end else if (bump_right) begin
                // Fix: Added a check to handle bump_right when walking right
                next_state = WALK_LEFT;
            end else if (bump_left) begin
                // Fix: Added a check to handle bump_left when walking right
                next_state = WALK_RIGHT;
            end else begin
                next_state = WALK_RIGHT;
            end
        end
        FALLING: begin
            aaah = 1'b1;
            if (ground) begin
                // Fix: Added a condition to handle falling when ground is present
                if (prev_state == WALK_LEFT) begin
                    next_state = WALK_LEFT;
                end else if (prev_state == WALK_RIGHT) begin
                    next_state = WALK_RIGHT;
                end else begin
                    next_state = WALK_LEFT;
                end
            end else begin
                next_state = FALLING;
            end
        end
        DIGGING: begin
            digging = 1'b1;
            if (!ground) begin
                // Fix: Added a condition to handle digging when ground is not present
                next_state = FALLING;
            end else begin
                next_state = DIGGING;
            end
        end
        default: begin
            // Fix: Added a default case to handle unexpected states
            next_state = WALK_LEFT;
        end
    endcase
end

// Step 6: Implement the Digging Logic
// No separate reg is needed, as the digging state is already handled in the state machine

// Step 7: Combine the Code
// The code is already combined above

endmodule