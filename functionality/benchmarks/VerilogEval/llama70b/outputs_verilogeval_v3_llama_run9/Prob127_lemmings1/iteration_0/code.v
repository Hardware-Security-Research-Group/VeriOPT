// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output walk_left,
    output walk_right
);

// Step 2: Define the states and state transitions
parameter STATE_LEFT = 2'b00; // Initial state: walking left
parameter STATE_RIGHT = 2'b01; // State: walking right

// Step 3: Implement the state machine
reg [1:0] current_state; // Register to store the current state
reg [1:0] next_state; // Register to store the next state

// Step 4: Implement the output logic
always @(current_state) begin
    // Step 4: Implement the output logic
    // Set walk_left to 1 if the current state is STATE_LEFT, otherwise set it to 0
    // Set walk_right to 1 if the current state is STATE_RIGHT, otherwise set it to 0
    case (current_state)
        STATE_LEFT: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
        end
        STATE_RIGHT: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
        end
        default: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
        end
    endcase
end

// Step 5: Handle the asynchronous reset
// Step 6: Combine the state machine and output logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 5: Handle the asynchronous reset
        // Reset the current state to STATE_LEFT
        current_state <= STATE_LEFT;
    end else begin
        // Step 3: Implement the state machine
        // Update the current state on the positive edge of the clock
        current_state <= next_state;
    end
end

// Step 3: Implement the state machine
always @(*) begin
    // Step 2: Define the states and state transitions
    case (current_state)
        STATE_LEFT: begin
            // If the current state is STATE_LEFT and bump_right is 1, transition to STATE_RIGHT
            // If the current state is STATE_LEFT and bump_left is 1, transition to STATE_RIGHT
            if (bump_right || bump_left) begin
                next_state = STATE_RIGHT;
            end else begin
                next_state = STATE_LEFT;
            end
        end
        STATE_RIGHT: begin
            // If the current state is STATE_RIGHT and bump_left is 1, transition to STATE_LEFT
            // If the current state is STATE_RIGHT and bump_right is 1, transition to STATE_LEFT
            if (bump_left || bump_right) begin
                next_state = STATE_LEFT;
            end else begin
                next_state = STATE_RIGHT;
            end
        end
        default: begin
            next_state = STATE_LEFT;
        end
    endcase
end

endmodule