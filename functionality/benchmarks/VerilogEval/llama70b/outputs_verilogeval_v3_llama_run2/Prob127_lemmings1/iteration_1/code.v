module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

// Define the states
localparam WALK_LEFT = 1'b0;
localparam WALK_RIGHT = 1'b1;

// Define the current state
reg current_state;

// Step 1: Define the states and inputs of the finite state machine
// Step 2: Determine the state transition logic
always @(posedge clk or negedge areset) begin
    // Step 4: Implement the asynchronous reset
    // Fix: Changed to use negedge areset for asynchronous reset
    if (!areset) begin
        // Reset the state to walk_left
        current_state <= WALK_LEFT;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
    end else begin
        // Step 5: Implement the sequential logic
        // Fix: Simplified the state transition logic
        if (bump_left &&!bump_right) begin
            // If the current state is walk_left, transition to walk_right
            current_state <= WALK_RIGHT;
            walk_left <= 1'b0;
            walk_right <= 1'b1;
        end else if (!bump_left && bump_right) begin
            // If the current state is walk_right, transition to walk_left
            current_state <= WALK_LEFT;
            walk_left <= 1'b1;
            walk_right <= 1'b0;
        end else if (bump_left && bump_right) begin
            // If both bump_left and bump_right are 1, transition to the opposite state
            current_state <=!current_state;
            if (current_state) begin
                walk_left <= 1'b0;
                walk_right <= 1'b1;
            end else begin
                walk_left <= 1'b1;
                walk_right <= 1'b0;
            end
        end else begin
            // If neither bump_left nor bump_right is 1, stay in the current state
            walk_left <=!current_state;
            walk_right <= current_state;
        end
    end
end

endmodule