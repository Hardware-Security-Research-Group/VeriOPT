// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 2: Define the states and transitions
parameter WALK_LEFT = 1'b0;
parameter WALK_RIGHT = 1'b1;
reg current_state;

// Step 3: Implement the state machine
always @(posedge clk or posedge areset) begin
    // Step 4: Handle the asynchronous reset
    if (areset) begin
        current_state <= WALK_LEFT; // Reset to WALK_LEFT state
    end else begin
        // Step 3: Implement the state machine transitions
        case (current_state)
            WALK_LEFT: begin
                if (bump_left) begin
                    current_state <= WALK_RIGHT; // Transition to WALK_RIGHT state
                end else if (bump_right) begin
                    // No need to transition, already in WALK_LEFT state
                end else begin
                    // No change in state
                end
            end
            WALK_RIGHT: begin
                if (bump_right) begin
                    current_state <= WALK_LEFT; // Transition to WALK_LEFT state
                end else if (bump_left) begin
                    // No need to transition, already in WALK_RIGHT state
                end else begin
                    // No change in state
                end
            end
            default: begin
                current_state <= WALK_LEFT; // Default to WALK_LEFT state
            end
        endcase
    end
end

// Step 5: Generate the output signals
always @(*) begin
    case (current_state)
        WALK_LEFT: begin
            walk_left <= 1'b1; // Set walk_left to 1
            walk_right <= 1'b0; // Set walk_right to 0
        end
        WALK_RIGHT: begin
            walk_left <= 1'b0; // Set walk_left to 0
            walk_right <= 1'b1; // Set walk_right to 1
        end
        default: begin
            walk_left <= 1'b0; // Default walk_left to 0
            walk_right <= 1'b0; // Default walk_right to 0
        end
    endcase
end

// Step 6: Implement the sequential logic (already implemented in Step 3)

endmodule