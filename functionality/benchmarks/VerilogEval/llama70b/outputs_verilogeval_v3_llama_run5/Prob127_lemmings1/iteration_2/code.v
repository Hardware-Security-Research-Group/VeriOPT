// Step 1: Define the states of the finite state machine
// Define two states: walking left (walk_left) and walking right (walk_right)
// Assign a binary value to each state (e.g. walk_left = 0, walk_right = 1)
module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 2: Define the inputs and outputs of the finite state machine
// Define two inputs: bump_left and bump_right
// Define two outputs: walk_left and walk_right
reg [0:0] current_state;  // Current state of the finite state machine
reg [0:0] next_state;    // Next state of the finite state machine

// Step 3: Determine the state transition logic
// If the current state is walk_left and bump_left is 1, transition to walk_right
// If the current state is walk_left and bump_right is 1, transition to walk_right
// If the current state is walk_right and bump_left is 1, transition to walk_left
// If the current state is walk_right and bump_right is 1, transition to walk_left
// If both bump_left and bump_right are 1, transition to the opposite state
// Fix: Handle the case where both bump_left and bump_right are 1
always @(*) begin
    case (current_state)
        0: begin  // walk_left
            // Fix: Transition to walk_right if either bump_left or bump_right is 1
            if (bump_left == 1 || bump_right == 1) begin
                next_state = 1;  // walk_right
            end else begin
                next_state = 0;  // walk_left
            end
        end
        1: begin  // walk_right
            // Fix: Transition to walk_left if either bump_left or bump_right is 1
            if (bump_left == 1 || bump_right == 1) begin
                next_state = 0;  // walk_left
            end else begin
                next_state = 1;  // walk_right
            end
        end
    endcase
end

// Step 4: Implement the state transition logic using a Moore state machine
// Use a case statement to determine the next state based on the current state and inputs
// Use a variable to store the current state and update it based on the next state
// Fix: Treat areset as active low and update walk_left and walk_right in the same clock cycle as the state transition
always @(posedge clk or areset) begin
    // Fix: Reset to walk_left when areset is 0 (active low)
    if (!areset) begin
        current_state <= 0;  // Reset to walk_left
        walk_left <= 1;      // Reset walk_left to 1
        walk_right <= 0;    // Reset walk_right to 0
    end else if (areset && (current_state != next_state)) begin
        // Fix: Update current_state and walk_left/walk_right in the same clock cycle
        current_state <= next_state;  // Update current state
        // Fix: Update walk_left and walk_right based on next_state
        case (next_state)
            0: begin  // walk_left
                walk_left <= 1;
                walk_right <= 0;
            end
            1: begin  // walk_right
                walk_left <= 0;
                walk_right <= 1;
            end
        endcase
    end else if (areset) begin
        // Fix: Update walk_left and walk_right based on current_state
        case (current_state)
            0: begin  // walk_left
                walk_left <= 1;
                walk_right <= 0;
            end
            1: begin  // walk_right
                walk_left <= 0;
                walk_right <= 1;
            end
        endcase
    end
end

endmodule