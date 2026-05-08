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

// State encoding using local parameters
localparam WALK_LEFT  = 3'b000,
           WALK_RIGHT = 3'b001,
           FALL_LEFT  = 3'b010,
           FALL_RIGHT = 3'b011,
           DIG_LEFT   = 3'b100,
           DIG_RIGHT  = 3'b101,
           SPLATTER   = 3'b110;

// State and counter declarations
reg [2:0] state, next_state;
reg [5:0] fall_counter; // Increased counter size to 6 bits for longer falls

// State transition logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset state to WALK_LEFT
        state <= WALK_LEFT;
        fall_counter <= 0;
    end else begin
        state <= next_state;
        // Increment fall counter if in a falling state
        if (state == FALL_LEFT || state == FALL_RIGHT) begin
            fall_counter <= fall_counter + 1; // Correctly increment fall counter
        end else begin
            fall_counter <= 0; // Reset fall counter when not falling
        end
    end
end

// Next state logic
always @* begin
    case (state)
        WALK_LEFT: begin
            if (!ground) begin
                next_state = FALL_LEFT; // Transition to falling state if no ground
            end else if (dig) begin
                next_state = DIG_LEFT; // Transition to digging state if dig signal
            end else if (bump_left) begin
                next_state = WALK_RIGHT; // Change direction if bumped left
            end else begin
                next_state = WALK_LEFT; // Continue walking left
            end
        end
        WALK_RIGHT: begin
            if (!ground) begin
                next_state = FALL_RIGHT; // Transition to falling state if no ground
            end else if (dig) begin
                next_state = DIG_RIGHT; // Transition to digging state if dig signal
            end else if (bump_right) begin
                next_state = WALK_LEFT; // Change direction if bumped right
            end else begin
                next_state = WALK_RIGHT; // Continue walking right
            end
        end
        FALL_LEFT, FALL_RIGHT: begin
            if (ground) begin
                if (fall_counter > 20) begin
                    next_state = SPLATTER; // Transition to SPLATTER if fall too long
                end else if (state == FALL_LEFT) begin
                    next_state = WALK_LEFT; // Resume walking left if ground
                end else begin
                    next_state = WALK_RIGHT; // Resume walking right if ground
                end
            end else begin
                next_state = state; // Continue falling
            end
        end
        DIG_LEFT: begin
            if (!ground) begin
                next_state = FALL_LEFT; // Transition to falling state if no ground
            end else begin
                next_state = DIG_LEFT; // Continue digging
            end
        end
        DIG_RIGHT: begin
            if (!ground) begin
                next_state = FALL_RIGHT; // Transition to falling state if no ground
            end else begin
                next_state = DIG_RIGHT; // Continue digging
            end
        end
        SPLATTER: begin
            next_state = SPLATTER; // Remain in SPLATTER state
        end
        default: begin
            next_state = WALK_LEFT; // Default state
        end
    endcase
end

// Output logic
always @* begin
    // Default all outputs to 0
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    case (state)
        WALK_LEFT: begin
            walk_left = 1; // Set walk_left output
        end
        WALK_RIGHT: begin
            walk_right = 1; // Set walk_right output
        end
        FALL_LEFT, FALL_RIGHT: begin
            aaah = 1; // Set aaah output during falling
        end
        DIG_LEFT, DIG_RIGHT: begin
            digging = 1; // Set digging output during digging
        end
        SPLATTER: begin
            // All outputs remain 0
        end
    endcase
end

endmodule