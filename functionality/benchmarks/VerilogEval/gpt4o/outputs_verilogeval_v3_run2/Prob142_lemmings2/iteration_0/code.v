module TopModule (
    input  wire clk,
    input  wire areset,
    input  wire bump_left,
    input  wire bump_right,
    input  wire ground,
    output reg  walk_left,
    output reg  walk_right,
    output reg  aaah
);

// State encoding
parameter WALK_LEFT  = 2'b00;
parameter WALK_RIGHT = 2'b01;
parameter FALL_LEFT  = 2'b10;
parameter FALL_RIGHT = 2'b11;

// State registers
reg [1:0] state, next_state;

// Step 4: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset state to WALK_LEFT
        state <= WALK_LEFT;
    end else begin
        // Update state to next_state on clock edge
        state <= next_state;
    end
end

// Step 5: State Transition Logic
always @(*) begin
    // Default next state is the current state
    next_state = state;
    case (state)
        WALK_LEFT: begin
            // Transition logic for WALK_LEFT state
            if (!ground) begin
                next_state = FALL_LEFT;    // Go to FALL_LEFT if ground is lost
            end else if (bump_left) begin
                next_state = WALK_RIGHT;   // Switch to WALK_RIGHT if bumped left
            end
        end
        WALK_RIGHT: begin
            // Transition logic for WALK_RIGHT state
            if (!ground) begin
                next_state = FALL_RIGHT;   // Go to FALL_RIGHT if ground is lost
            end else if (bump_right) begin
                next_state = WALK_LEFT;    // Switch to WALK_LEFT if bumped right
            end
        end
        FALL_LEFT: begin
            // Transition logic for FALL_LEFT state
            if (ground) begin
                next_state = WALK_LEFT;    // Resume WALK_LEFT if ground reappears
            end
        end
        FALL_RIGHT: begin
            // Transition logic for FALL_RIGHT state
            if (ground) begin
                next_state = WALK_RIGHT;   // Resume WALK_RIGHT if ground reappears
            end
        end
        default: begin
            next_state = WALK_LEFT;        // Default to WALK_LEFT
        end
    endcase
end

// Step 6 and 7: Output Logic
always @(*) begin
    // Default outputs
    walk_left  = 0;
    walk_right = 0;
    aaah       = 0;
    case (state)
        WALK_LEFT: begin
            walk_left = 1;                 // Active when walking left
        end
        WALK_RIGHT: begin
            walk_right = 1;                // Active when walking right
        end
        FALL_LEFT, FALL_RIGHT: begin
            aaah = 1;                      // Active when falling
        end
    endcase
end

endmodule