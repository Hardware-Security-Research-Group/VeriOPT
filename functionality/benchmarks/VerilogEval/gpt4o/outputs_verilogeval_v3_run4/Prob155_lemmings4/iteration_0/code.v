`timescale 1ns/1ns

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

// Step 2: Define parameters for each state
parameter WALK_LEFT = 3'b000,
          WALK_RIGHT = 3'b001,
          DIG_LEFT = 3'b010,
          DIG_RIGHT = 3'b011,
          FALL_LEFT = 3'b100,
          FALL_RIGHT = 3'b101,
          SPLATTER = 3'b110;

// Step 3: Declare registers for state tracking and fall counter
reg [2:0] current_state, next_state;
reg [4:0] fall_counter;

// Step 4: Implement state transition logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On reset, initialize to WALK_LEFT
        current_state <= WALK_LEFT;
        fall_counter <= 0;
    end else begin
        current_state <= next_state;
        // Step 6: Update fall counter based on state
        if (current_state == FALL_LEFT || current_state == FALL_RIGHT)
            fall_counter <= fall_counter + 1;
        else
            fall_counter <= 0;
    end
end

// Step 4: Determine the next state
always @(*) begin
    case (current_state)
        WALK_LEFT: begin
            if (!ground) 
                next_state = FALL_LEFT;
            else if (dig && ground)
                next_state = DIG_LEFT;
            else if (bump_left || bump_right)
                next_state = WALK_RIGHT;
            else
                next_state = WALK_LEFT;
        end

        WALK_RIGHT: begin
            if (!ground) 
                next_state = FALL_RIGHT;
            else if (dig && ground)
                next_state = DIG_RIGHT;
            else if (bump_left || bump_right)
                next_state = WALK_LEFT;
            else
                next_state = WALK_RIGHT;
        end

        DIG_LEFT: begin
            if (!ground)
                next_state = FALL_LEFT;
            else
                next_state = DIG_LEFT;
        end

        DIG_RIGHT: begin
            if (!ground)
                next_state = FALL_RIGHT;
            else
                next_state = DIG_RIGHT;
        end

        FALL_LEFT, FALL_RIGHT: begin
            if (fall_counter >= 20 && ground)
                next_state = SPLATTER;
            else if (ground)
                next_state = (current_state == FALL_LEFT) ? WALK_LEFT : WALK_RIGHT;
            else
                next_state = current_state;
        end

        SPLATTER: begin
            next_state = SPLATTER;  // Remain in SPLATTER state indefinitely
        end

        default: next_state = WALK_LEFT;  // Default to WALK_LEFT
    endcase
end

// Step 5: Define output logic
always @(*) begin
    walk_left = (current_state == WALK_LEFT);
    walk_right = (current_state == WALK_RIGHT);
    digging = (current_state == DIG_LEFT || current_state == DIG_RIGHT);
    aaah = (current_state == FALL_LEFT || current_state == FALL_RIGHT);
end

endmodule