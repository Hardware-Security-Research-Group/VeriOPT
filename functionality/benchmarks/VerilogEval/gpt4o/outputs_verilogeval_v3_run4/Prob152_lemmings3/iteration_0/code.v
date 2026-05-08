`timescale 1ns/1ns

module TopModule (
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

    // Step 2: State Declaration
    localparam WALK_LEFT = 3'b000;
    localparam WALK_RIGHT = 3'b001;
    localparam FALL_LEFT = 3'b010;
    localparam FALL_RIGHT = 3'b011;
    localparam DIG_LEFT = 3'b100;
    localparam DIG_RIGHT = 3'b101;

    // Registers to hold current and next state
    reg [2:0] state, next_state;

    // Step 3: State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= WALK_LEFT; // On reset, set state to WALK_LEFT
        else
            state <= next_state; // Update state to next_state
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (state)
            WALK_LEFT: begin
                if (!ground)
                    next_state = FALL_LEFT; // Transition to FALL_LEFT if ground is 0
                else if (dig && ground)
                    next_state = DIG_LEFT; // Transition to DIG_LEFT if dig is 1 and on ground
                else if (bump_left)
                    next_state = WALK_RIGHT; // Transition to WALK_RIGHT if bumped left
                else
                    next_state = WALK_LEFT; // Remain in WALK_LEFT
            end

            WALK_RIGHT: begin
                if (!ground)
                    next_state = FALL_RIGHT; // Transition to FALL_RIGHT if ground is 0
                else if (dig && ground)
                    next_state = DIG_RIGHT; // Transition to DIG_RIGHT if dig is 1 and on ground
                else if (bump_right)
                    next_state = WALK_LEFT; // Transition to WALK_LEFT if bumped right
                else
                    next_state = WALK_RIGHT; // Remain in WALK_RIGHT
            end

            FALL_LEFT: begin
                if (ground)
                    next_state = WALK_LEFT; // Transition to WALK_LEFT if ground is 1
                else
                    next_state = FALL_LEFT; // Remain in FALL_LEFT
            end

            FALL_RIGHT: begin
                if (ground)
                    next_state = WALK_RIGHT; // Transition to WALK_RIGHT if ground is 1
                else
                    next_state = FALL_RIGHT; // Remain in FALL_RIGHT
            end

            DIG_LEFT: begin
                if (!ground)
                    next_state = FALL_LEFT; // Transition to FALL_LEFT if ground is 0
                else
                    next_state = DIG_LEFT; // Remain in DIG_LEFT
            end

            DIG_RIGHT: begin
                if (!ground)
                    next_state = FALL_RIGHT; // Transition to FALL_RIGHT if ground is 0
                else
                    next_state = DIG_RIGHT; // Remain in DIG_RIGHT
            end

            default: next_state = WALK_LEFT; // Default state
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;
        case (state)
            WALK_LEFT: walk_left = 1;
            WALK_RIGHT: walk_right = 1;
            FALL_LEFT, FALL_RIGHT: aaah = 1;
            DIG_LEFT, DIG_RIGHT: digging = 1;
        endcase
    end

endmodule