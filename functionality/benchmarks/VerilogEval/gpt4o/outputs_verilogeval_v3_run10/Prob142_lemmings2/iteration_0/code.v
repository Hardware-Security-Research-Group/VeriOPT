module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

// Define state parameters
parameter LEFT = 2'b00;
parameter RIGHT = 2'b01;
parameter FALL_LEFT = 2'b10;
parameter FALL_RIGHT = 2'b11;

// Declare registers for current state and next state
reg [1:0] state, next_state;

// State Transition Logic
always @(*) begin
    case (state)
        LEFT: begin
            if (!ground) begin
                next_state = FALL_LEFT; // Transition to FALL_LEFT if ground is 0
            end else if (bump_left) begin
                next_state = RIGHT; // Transition to RIGHT if bump_left is 1
            end else begin
                next_state = LEFT; // Remain in LEFT otherwise
            end
        end
        RIGHT: begin
            if (!ground) begin
                next_state = FALL_RIGHT; // Transition to FALL_RIGHT if ground is 0
            end else if (bump_right) begin
                next_state = LEFT; // Transition to LEFT if bump_right is 1
            end else begin
                next_state = RIGHT; // Remain in RIGHT otherwise
            end
        end
        FALL_LEFT: begin
            if (ground) begin
                next_state = LEFT; // Transition to LEFT if ground is 1
            end else begin
                next_state = FALL_LEFT; // Remain in FALL_LEFT otherwise
            end
        end
        FALL_RIGHT: begin
            if (ground) begin
                next_state = RIGHT; // Transition to RIGHT if ground is 1
            end else begin
                next_state = FALL_RIGHT; // Remain in FALL_RIGHT otherwise
            end
        end
        default: begin
            next_state = LEFT; // Default to LEFT
        end
    endcase
end

// State Update Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= LEFT; // Reset to LEFT state on areset
    end else begin
        state <= next_state; // Update state with next_state
    end
end

// Output Logic
always @(*) begin
    // Default all outputs to 0
    walk_left = 0;
    walk_right = 0;
    aaah = 0;

    case (state)
        LEFT: begin
            walk_left = 1; // Set walk_left to 1 in LEFT state
        end
        RIGHT: begin
            walk_right = 1; // Set walk_right to 1 in RIGHT state
        end
        FALL_LEFT, FALL_RIGHT: begin
            aaah = 1; // Set aaah to 1 in FALL_LEFT or FALL_RIGHT state
        end
    endcase
end

endmodule