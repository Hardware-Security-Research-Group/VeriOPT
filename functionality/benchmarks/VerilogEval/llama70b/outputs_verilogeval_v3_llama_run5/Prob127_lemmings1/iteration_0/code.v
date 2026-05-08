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
always @(*) begin
    case (current_state)
        0: begin  // walk_left
            if (bump_left == 1) begin
                next_state = 1;  // walk_right
            end else if (bump_right == 1) begin
                next_state = 1;  // walk_right
            end else begin
                next_state = 0;  // walk_left
            end
        end
        1: begin  // walk_right
            if (bump_left == 1) begin
                next_state = 0;  // walk_left
            end else if (bump_right == 1) begin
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
always @(posedge clk or posedge areset) begin
    if (areset == 1) begin
        current_state <= 0;  // Reset to walk_left
    end else begin
        current_state <= next_state;  // Update current state
    end
end

// Step 5: Implement the output logic
// Use the current state to determine the output values of walk_left and walk_right
// Set walk_left to 1 if the current state is walk_left, otherwise set it to 0
// Set walk_right to 1 if the current state is walk_right, otherwise set it to 0
always @(*) begin
    case (current_state)
        0: begin  // walk_left
            walk_left = 1;
            walk_right = 0;
        end
        1: begin  // walk_right
            walk_left = 0;
            walk_right = 1;
        end
    endcase
end

// Step 6: Implement the reset logic
// Use an asynchronous reset to reset the state machine to walk_left when areset is 1
// This is already implemented in the state transition logic

// Step 7: Implement the clock edge detection
// Use a positive edge triggered clock to update the state and output values
// This is already implemented in the state transition logic

endmodule