module TopModule (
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

// Define states for the FSM
parameter WALK_LEFT = 3'b000;
parameter WALK_RIGHT = 3'b001;
parameter FALL_LEFT = 3'b010;
parameter FALL_RIGHT = 3'b011;
parameter DIG_LEFT = 3'b100;
parameter DIG_RIGHT = 3'b101;

// Declare state registers
reg [2:0] state, next_state;

// Step 1: Asynchronous Reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT; // Reset to WALK_LEFT
    end else begin
        state <= next_state; // Update state at clock edge
    end
end

// Step 2: State Transition Logic
always @(*) begin
    // Default to current state
    next_state = state;
    case (state)
        WALK_LEFT: begin
            if (!ground) begin
                next_state = FALL_LEFT; // Transition to FALL_LEFT
            end else if (dig) begin
                next_state = DIG_LEFT; // Transition to DIG_LEFT
            end else if (bump_left) begin
                next_state = WALK_RIGHT; // Transition to WALK_RIGHT
            end
        end
        WALK_RIGHT: begin
            if (!ground) begin
                next_state = FALL_RIGHT; // Transition to FALL_RIGHT
            end else if (dig) begin
                next_state = DIG_RIGHT; // Transition to DIG_RIGHT
            end else if (bump_right) begin
                next_state = WALK_LEFT; // Transition to WALK_LEFT
            end
        end
        FALL_LEFT: begin
            if (ground) begin
                next_state = WALK_LEFT; // Resume walking left
            end
        end
        FALL_RIGHT: begin
            if (ground) begin
                next_state = WALK_RIGHT; // Resume walking right
            end
        end
        DIG_LEFT: begin
            if (!ground) begin
                next_state = FALL_LEFT; // Transition to FALL_LEFT
            end
        end
        DIG_RIGHT: begin
            if (!ground) begin
                next_state = FALL_RIGHT; // Transition to FALL_RIGHT
            end
        end
    endcase
end

// Step 3: Output Logic
always @(*) begin
    // Default outputs
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    case (state)
        WALK_LEFT: walk_left = 1; // Set walk_left
        WALK_RIGHT: walk_right = 1; // Set walk_right
        FALL_LEFT, FALL_RIGHT: aaah = 1; // Set aaah
        DIG_LEFT, DIG_RIGHT: digging = 1; // Set digging
    endcase
end

endmodule