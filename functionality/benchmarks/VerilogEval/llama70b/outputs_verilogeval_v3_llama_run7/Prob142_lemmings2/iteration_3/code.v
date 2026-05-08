`timescale 1ns/1ns

// Define the states of the finite state machine (Step 1)
parameter idle = 2'd0;
parameter walk_left = 2'd1;
parameter walk_right = 2'd2;
parameter falling = 2'd3;

module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output reg walk_left_out, // Renamed port to match testbench (Fix: changed from walk_left to walk_left_out)
    output reg walk_right_out, // Renamed port to match testbench (Fix: changed from walk_right to walk_right_out)
    output reg aaah
);

// Define the state register (Step 2)
reg [1:0] state;
reg [1:0] next_state;
reg [1:0] previous_state; // Added to keep track of the previous state (Fix: added to handle ground reappearing while falling)

// Implement the state machine logic (Step 3)
always @(posedge clk or posedge areset) begin
    // Asynchronous reset (Step 5)
    if (areset) begin
        state <= walk_left; // Reset state to walk_left
        previous_state <= walk_left; // Reset previous state to walk_left (Fix: added to handle ground reappearing while falling)
    end else begin
        // Determine the next state based on the current state and inputs
        case (state)
            walk_left: begin
                // If bump_left is 1, transition to walk_right
                if (bump_left && !bump_right) begin // Check if bump_left is 1 and bump_right is 0 (Fix: added to handle bumping on both sides)
                    next_state <= walk_right;
                end else if (bump_left && bump_right) begin // Check if both bump_left and bump_right are 1 (Fix: added to handle bumping on both sides)
                    next_state <= walk_right; // Transition to walk_right if both bump_left and bump_right are 1
                end else if (!ground) begin
                    // If ground is 0, transition to falling
                    next_state <= falling;
                    previous_state <= walk_left; // Update previous state to walk_left (Fix: added to handle ground reappearing while falling)
                end else begin
                    next_state <= walk_left;
                end
            end
            walk_right: begin
                // If bump_right is 1, transition to walk_left
                if (bump_right && !bump_left) begin // Check if bump_right is 1 and bump_left is 0 (Fix: added to handle bumping on both sides)
                    next_state <= walk_left;
                end else if (bump_left && bump_right) begin // Check if both bump_left and bump_right are 1 (Fix: added to handle bumping on both sides)
                    next_state <= walk_left; // Transition to walk_left if both bump_left and bump_right are 1
                end else if (!ground) begin
                    // If ground is 0, transition to falling
                    next_state <= falling;
                    previous_state <= walk_right; // Update previous state to walk_right (Fix: added to handle ground reappearing while falling)
                end else begin
                    next_state <= walk_right;
                end
            end
            falling: begin
                // If ground is 1, transition back to the previous walking state
                if (ground) begin
                    if (bump_left && bump_right) begin // Check if both bump_left and bump_right are 1 (Fix: added to handle bumping on both sides)
                        next_state <= previous_state; // Transition to the previous state if both bump_left and bump_right are 1
                    end else if (bump_left) begin
                        next_state <= walk_right;
                    end else if (bump_right) begin
                        next_state <= walk_left;
                    end else begin
                        next_state <= previous_state; // Transition to the previous state (Fix: added to handle ground reappearing while falling)
                    end
                end else begin
                    next_state <= falling;
                end
            end
            default: begin
                next_state <= walk_left;
            end
        endcase
        state <= next_state;
    end
end

// Implement the output logic (Step 4)
always @(*) begin
    // Set the output values based on the current state
    case (state)
        walk_left: begin
            walk_left_out <= 1'b1; // Output logic for walk_left_out (Fix: using walk_left_out instead of walk_left)
            walk_right_out <= 1'b0; // Output logic for walk_right_out (Fix: using walk_right_out instead of walk_right)
            aaah <= 1'b0;
        end
        walk_right: begin
            walk_left_out <= 1'b0;
            walk_right_out <= 1'b1;
            aaah <= 1'b0;
        end
        falling: begin
            walk_left_out <= 1'b0;
            walk_right_out <= 1'b0;
            aaah <= 1'b1;
        end
        default: begin
            walk_left_out <= 1'b0;
            walk_right_out <= 1'b0;
            aaah <= 1'b0;
        end
    endcase
end

endmodule