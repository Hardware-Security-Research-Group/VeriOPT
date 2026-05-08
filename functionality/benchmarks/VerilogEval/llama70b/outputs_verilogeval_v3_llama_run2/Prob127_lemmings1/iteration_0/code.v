// Step 1: Define the module and its interface
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 2: Determine the state machine
// Define the two states of the Lemming
parameter STATE_WALK_LEFT = 2'b00;
parameter STATE_WALK_RIGHT = 2'b01;

// Define the current state register
reg [1:0] current_state;

// Step 3: Implement the state machine
// Implement the state transition logic
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the asynchronous reset
    if (areset) begin
        // Reset the state machine to STATE_WALK_LEFT
        current_state <= STATE_WALK_LEFT;
        // Explicitly reset the walk_left and walk_right outputs
        walk_left <= 1'b1;
        walk_right <= 1'b0;
    end else begin
        // Determine the next state based on the current state and inputs
        case (current_state)
            STATE_WALK_LEFT: begin
                if (bump_left && bump_right) begin
                    // Switch to walking right
                    current_state <= STATE_WALK_RIGHT;
                end else if (bump_left) begin
                    // Switch to walking right
                    current_state <= STATE_WALK_RIGHT;
                end else begin
                    // Stay walking left
                    current_state <= STATE_WALK_LEFT;
                end
            end
            STATE_WALK_RIGHT: begin
                if (bump_left && bump_right) begin
                    // Switch to walking left
                    current_state <= STATE_WALK_LEFT;
                end else if (bump_right) begin
                    // Switch to walking left
                    current_state <= STATE_WALK_LEFT;
                end else begin
                    // Stay walking right
                    current_state <= STATE_WALK_RIGHT;
                end
            end
            default: begin
                // Stay in the current state
                current_state <= current_state;
            end
        endcase
    end
end

// Step 5: Implement the output logic
// Assign the output values based on the current state
always @(*) begin
    // Step 6: Handle the default case explicitly in the output logic
    case (current_state)
        STATE_WALK_LEFT: begin
            // Output walk_left = 1, walk_right = 0
            walk_left = 1'b1;
            walk_right = 1'b0;
        end
        STATE_WALK_RIGHT: begin
            // Output walk_left = 0, walk_right = 1
            walk_left = 1'b0;
            walk_right = 1'b1;
        end
        default: begin
            // Output walk_left = 0, walk_right = 0
            walk_left = 1'b0;
            walk_right = 1'b0;
        end
    endcase
end

// Step 7: Input validation
// Validate the inputs bump_left and bump_right
always @(*) begin
    if (bump_left !== 1'b0 && bump_left !== 1'b1) begin
        // Handle invalid input for bump_left
        $display("Error: Invalid input for bump_left");
    end
    if (bump_right !== 1'b0 && bump_right !== 1'b1) begin
        // Handle invalid input for bump_right
        $display("Error: Invalid input for bump_right");
    end
end

endmodule