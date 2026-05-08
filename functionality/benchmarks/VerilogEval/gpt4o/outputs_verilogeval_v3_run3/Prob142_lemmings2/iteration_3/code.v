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

// State Declaration
parameter LEFT = 2'b00;
parameter RIGHT = 2'b01;
parameter FALLING_LEFT = 2'b10;
parameter FALLING_RIGHT = 2'b11;

reg [1:0] state, next_state;

// State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Ensure reset initializes state to LEFT
        state <= LEFT;
    end else begin
        // Update state to the next state
        state <= next_state;
    end
end

// Determine the next state based on current state and inputs
always @(*) begin
    case (state)
        LEFT: begin
            if (!ground) begin
                // Fix: Transition to FALLING_LEFT if ground is 0
                next_state = FALLING_LEFT;
            end else if (bump_left || bump_right) begin
                // Fix: Transition to RIGHT if either bump is active
                next_state = RIGHT;
            end else begin
                // Remain in LEFT state
                next_state = LEFT;
            end
        end

        RIGHT: begin
            if (!ground) begin
                // Fix: Transition to FALLING_RIGHT if ground is 0
                next_state = FALLING_RIGHT;
            end else if (bump_left || bump_right) begin
                // Fix: Transition to LEFT if either bump is active
                next_state = LEFT;
            end else begin
                // Remain in RIGHT state
                next_state = RIGHT;
            end
        end

        FALLING_LEFT: begin
            if (ground) begin
                // Fix: Transition to LEFT if ground is 1
                next_state = LEFT;
            end else begin
                // Remain in FALLING_LEFT state
                next_state = FALLING_LEFT;
            end
        end

        FALLING_RIGHT: begin
            if (ground) begin
                // Fix: Transition to RIGHT if ground is 1
                next_state = RIGHT;
            end else begin
                // Remain in FALLING_RIGHT state
                next_state = FALLING_RIGHT;
            end
        end

        default: begin
            // Default state
            next_state = LEFT;
        end
    endcase
end

// Output Logic
always @(*) begin
    case (state)
        LEFT: begin
            walk_left = 1;
            walk_right = 0;
            aaah = 0;
        end
        RIGHT: begin
            walk_left = 0;
            walk_right = 1;
            aaah = 0;
        end
        FALLING_LEFT, FALLING_RIGHT: begin
            walk_left = 0;
            walk_right = 0;
            aaah = 1;
        end
        default: begin
            walk_left = 0;
            walk_right = 0;
            aaah = 0;
        end
    endcase
end

endmodule