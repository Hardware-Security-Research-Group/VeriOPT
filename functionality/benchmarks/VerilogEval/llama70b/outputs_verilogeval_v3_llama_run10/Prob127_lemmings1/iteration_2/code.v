// Step 1: Define the Module Interface
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 2: Define the States and State Machine
parameter WALK_LEFT = 1'b0;
parameter WALK_RIGHT = 1'b1;
reg current_state;

// Step 3: Implement the State Machine Logic
// Fix: Update the current_state variable only on the positive edge of the clock
always @(posedge clk) begin
    // Step 5: Implement the Asynchronous Reset
    // Note: Asynchronous reset is not possible with only posedge clk sensitivity
    // We will use synchronous reset instead
    if (!areset) begin
        // Reset the state machine to the initial state (WALK_LEFT)
        current_state <= WALK_LEFT;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
    end else begin
        // Determine the next state based on the current state and inputs
        case ({bump_left, bump_right})
            2'b00: begin
                // No bump, stay in the same state
                current_state <= current_state;
            end
            2'b01: begin
                // Bump on the left, transition to WALK_RIGHT state
                current_state <= WALK_RIGHT;
            end
            2'b10: begin
                // Bump on the right, transition to WALK_LEFT state
                current_state <= WALK_LEFT;
            end
            2'b11: begin
                // Bump on both sides, transition to the opposite state
                current_state <= ~current_state;
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
// Fix: Use combinational logic to determine the output values based on the current state
always @(*) begin
    // Determine the output values based on the current state
    case (current_state)
        WALK_LEFT: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
        end
        WALK_RIGHT: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
        end
    endcase
end

endmodule