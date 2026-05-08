// Define the states of the finite state machine
parameter WALK_LEFT = 4'd0;
parameter WALK_RIGHT = 4'd1;
parameter FALLING = 4'd2;
parameter DIGGING = 4'd3;
parameter SPLATTERED = 4'd4;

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

reg [3:0] state;
reg [5:0] fall_count;
reg prev_bump_left;
reg prev_bump_right;

// Step 3: Implement the state machine logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the state machine to the initial state (WALK_LEFT)
        state <= WALK_LEFT;
        fall_count <= 0;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        digging <= 1'b0;
        prev_bump_left <= 1'b0;
        prev_bump_right <= 1'b0;
    end else begin
        case (state)
            WALK_LEFT: begin
                // Transition to WALK_RIGHT if bump_left is 1
                if (bump_left && !prev_bump_left) begin
                    state <= WALK_RIGHT;
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                end else if (bump_right && !prev_bump_right) begin
                    // No change, stay in WALK_LEFT state
                end else if (!ground) begin
                    // Transition to FALLING if ground is 0
                    state <= FALLING;
                    aaah <= 1'b1;
                    fall_count <= 1;
                end else if (dig && ground && state != FALLING && state != DIGGING) begin
                    // Transition to DIGGING if dig is 1, ground is 1, not in FALLING state, and not in DIGGING state
                    // Fix: Ignore dig signal if no ground
                    state <= DIGGING;
                    digging <= 1'b1;
                end else if (dig && !ground) begin
                    // Ignore dig signal if no ground
                    // Fix: Do nothing
                end
                prev_bump_left <= bump_left;
                prev_bump_right <= bump_right;
            end
            WALK_RIGHT: begin
                // Transition to WALK_LEFT if bump_right is 1
                if (bump_right && !prev_bump_right) begin
                    state <= WALK_LEFT;
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                end else if (bump_left && !prev_bump_left) begin
                    // No change, stay in WALK_RIGHT state
                end else if (!ground) begin
                    // Transition to FALLING if ground is 0
                    state <= FALLING;
                    aaah <= 1'b1;
                    fall_count <= 1;
                end else if (dig && ground && state != FALLING && state != DIGGING) begin
                    // Transition to DIGGING if dig is 1, ground is 1, not in FALLING state, and not in DIGGING state
                    // Fix: Ignore dig signal if no ground
                    state <= DIGGING;
                    digging <= 1'b1;
                end else if (dig && !ground) begin
                    // Ignore dig signal if no ground
                    // Fix: Do nothing
                end
                prev_bump_left <= bump_left;
                prev_bump_right <= bump_right;
            end
            FALLING: begin
                // Increment fall_count
                fall_count <= fall_count + 1;
                if (ground) begin
                    // Transition to WALK_LEFT or WALK_RIGHT if ground is 1
                    if (fall_count > 20) begin
                        // Splatter if fall_count is greater than 20
                        state <= SPLATTERED;
                        walk_left <= 1'b0;
                        walk_right <= 1'b0;
                        aaah <= 1'b0;
                        digging <= 1'b0;
                    end else if (state == WALK_LEFT) begin
                        state <= WALK_LEFT;
                        walk_left <= 1'b1;
                        walk_right <= 1'b0;
                    end else begin
                        state <= WALK_RIGHT;
                        walk_left <= 1'b0;
                        walk_right <= 1'b1;
                    end
                end
                // Ignore bump signals while falling
                prev_bump_left <= 1'b0;
                prev_bump_right <= 1'b0;
            end
            DIGGING: begin
                if (bump_left || bump_right) begin
                    // Ignore bump signals while digging
                end else if (!ground) begin
                    // Transition to FALLING if ground is 0
                    state <= FALLING;
                    aaah <= 1'b1;
                    fall_count <= 1;
                    digging <= 1'b0;
                end
                // Ignore dig signal while digging
                if (dig) begin
                    // Ignore dig signal
                end
                prev_bump_left <= 1'b0;
                prev_bump_right <= 1'b0;
            end
            SPLATTERED: begin
                // Stay in SPLATTERED state
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
        endcase
    end
end

// Step 4: Implement the output logic
// Output logic is handled in the state machine logic above

// Step 5: Implement the splattering logic
// Splattering logic is handled in the state machine logic above

// Step 6: Implement the reset logic
// Reset logic is handled in the state machine logic above

// Step 7: Instantiate the state machine
// The state machine is instantiated above

endmodule