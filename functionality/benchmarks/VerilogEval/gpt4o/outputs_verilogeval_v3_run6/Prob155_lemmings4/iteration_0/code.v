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

// State definitions using parameters
parameter IDLE = 3'b000;
parameter WALK_LEFT = 3'b001;
parameter WALK_RIGHT = 3'b010;
parameter FALLING = 3'b011;
parameter DIGGING = 3'b100;
parameter SPLATTER = 3'b101;

// Registers for state and counters
reg [2:0] state, next_state;
reg [4:0] fall_counter; // 5-bit counter to track fall duration

// Step 2: Initialize State and Counters
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT; // Reset to initial state
        fall_counter <= 5'd0; // Initialize fall counter
    end else begin
        state <= next_state; // Update state
        if (state == FALLING)
            fall_counter <= fall_counter + 1'b1; // Increment fall counter in FALLING state
        else
            fall_counter <= 5'd0; // Reset counter in other states
    end
end

// Step 3: State Transition Logic
always @(*) begin
    case (state)
        WALK_LEFT: begin
            if (!ground)
                next_state = FALLING; // Transition to FALLING if ground is 0
            else if (dig)
                next_state = DIGGING; // Transition to DIGGING if dig is 1
            else if (bump_left)
                next_state = WALK_RIGHT; // Transition to WALK_RIGHT if bumped
            else
                next_state = WALK_LEFT; // Remain in WALK_LEFT
        end
        WALK_RIGHT: begin
            if (!ground)
                next_state = FALLING; // Transition to FALLING if ground is 0
            else if (dig)
                next_state = DIGGING; // Transition to DIGGING if dig is 1
            else if (bump_right)
                next_state = WALK_LEFT; // Transition to WALK_LEFT if bumped
            else
                next_state = WALK_RIGHT; // Remain in WALK_RIGHT
        end
        DIGGING: begin
            if (!ground)
                next_state = FALLING; // Transition to FALLING if ground is 0
            else
                next_state = DIGGING; // Remain in DIGGING
        end
        FALLING: begin
            if (ground) begin
                if (fall_counter > 5'd20)
                    next_state = SPLATTER; // Transition to SPLATTER if fall too long
                else if (state == WALK_LEFT)
                    next_state = WALK_LEFT; // Resume WALK_LEFT if ground is 1
                else
                    next_state = WALK_RIGHT; // Resume WALK_RIGHT if ground is 1
            end else
                next_state = FALLING; // Remain in FALLING
        end
        SPLATTER: begin
            next_state = SPLATTER; // Remain in SPLATTER
        end
        default: begin
            next_state = WALK_LEFT; // Default to WALK_LEFT
        end
    endcase
end

// Step 4: Output Logic
always @(*) begin
    walk_left = (state == WALK_LEFT);
    walk_right = (state == WALK_RIGHT);
    aaah = (state == FALLING);
    digging = (state == DIGGING);
end

endmodule