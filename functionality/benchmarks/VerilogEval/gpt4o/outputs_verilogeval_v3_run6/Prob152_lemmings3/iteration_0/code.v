`timescale 1ns/1ps

module TopModule (
    input wire clk,
    input wire areset,
    input wire bump_left,
    input wire bump_right,
    input wire ground,
    input wire dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

// State Definitions
parameter WALK_LEFT = 3'd0;
parameter WALK_RIGHT = 3'd1;
parameter FALL_LEFT = 3'd2;
parameter FALL_RIGHT = 3'd3;
parameter DIG_LEFT = 3'd4;
parameter DIG_RIGHT = 3'd5;

// State Register
reg [2:0] state, next_state;

// State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 3: Asynchronous reset to WALK_LEFT
        state <= WALK_LEFT;
    end else begin
        // Step 3: Update the state to the next state
        state <= next_state;
    end
end

// Next State Logic
always @(*) begin
    case (state)
        WALK_LEFT: begin
            if (!ground) begin
                // Step 3: Transition to FALL_LEFT when ground is absent
                next_state = FALL_LEFT;
            end else if (dig) begin
                // Step 3: Transition to DIG_LEFT when digging
                next_state = DIG_LEFT;
            end else if (bump_left) begin
                // Step 3: Transition to WALK_RIGHT when bumped left
                next_state = WALK_RIGHT;
            end else begin
                next_state = WALK_LEFT;
            end
        end
        WALK_RIGHT: begin
            if (!ground) begin
                // Step 3: Transition to FALL_RIGHT when ground is absent
                next_state = FALL_RIGHT;
            end else if (dig) begin
                // Step 3: Transition to DIG_RIGHT when digging
                next_state = DIG_RIGHT;
            end else if (bump_right) begin
                // Step 3: Transition to WALK_LEFT when bumped right
                next_state = WALK_LEFT;
            end else begin
                next_state = WALK_RIGHT;
            end
        end
        FALL_LEFT: begin
            if (ground) begin
                // Step 3: Transition back to WALK_LEFT when ground reappears
                next_state = WALK_LEFT;
            end else begin
                next_state = FALL_LEFT;
            end
        end
        FALL_RIGHT: begin
            if (ground) begin
                // Step 3: Transition back to WALK_RIGHT when ground reappears
                next_state = WALK_RIGHT;
            end else begin
                next_state = FALL_RIGHT;
            end
        end
        DIG_LEFT: begin
            if (!ground) begin
                // Step 3: Transition to FALL_LEFT when ground disappears while digging
                next_state = FALL_LEFT;
            end else begin
                next_state = DIG_LEFT;
            end
        end
        DIG_RIGHT: begin
            if (!ground) begin
                // Step 3: Transition to FALL_RIGHT when ground disappears while digging
                next_state = FALL_RIGHT;
            end else begin
                next_state = DIG_RIGHT;
            end
        end
        default: begin
            next_state = WALK_LEFT;
        end
    endcase
end

// Output Logic
always @(*) begin
    // Step 4: Set output signals based on current state
    walk_left = (state == WALK_LEFT);
    walk_right = (state == WALK_RIGHT);
    aaah = (state == FALL_LEFT) || (state == FALL_RIGHT);
    digging = (state == DIG_LEFT) || (state == DIG_RIGHT);
end

endmodule