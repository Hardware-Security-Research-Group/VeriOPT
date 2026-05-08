`timescale 1ns/1ps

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

// State Declaration and Encoding
parameter WALK_LEFT  = 3'b000;
parameter WALK_RIGHT = 3'b001;
parameter DIGGING    = 3'b010;
parameter FALLING    = 3'b011;
parameter SPLATTERED = 3'b100;

reg [2:0] state, next_state;
reg [4:0] fall_counter;

// State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT;  // Ensure initial state is WALK_LEFT on reset
        fall_counter <= 5'b00000;
    end else begin
        state <= next_state;
    end
end

// Next State Logic
always @(*) begin
    // Default: remain in current state
    next_state = state;

    case(state)
        WALK_LEFT: begin
            if (!ground) begin
                next_state = FALLING;  // Prioritize falling over other actions
            end else if (dig) begin
                next_state = DIGGING;  // Transition to DIGGING if ground is present
            end else if (bump_left) begin
                next_state = WALK_RIGHT;  // Transition to WALK_RIGHT on bump_left
            end
        end

        WALK_RIGHT: begin
            if (!ground) begin
                next_state = FALLING;  // Prioritize falling over other actions
            end else if (dig) begin
                next_state = DIGGING;  // Transition to DIGGING if ground is present
            end else if (bump_right) begin
                next_state = WALK_LEFT;  // Transition to WALK_LEFT on bump_right
            end
        end
        
        DIGGING: begin
            if (!ground) begin
                next_state = FALLING;  // Transition to FALLING when ground is lost
            end
        end
        
        FALLING: begin
            // Transition to SPLATTERED if fall duration exceeds limit and ground is regained
            if (fall_counter >= 5'd20 && ground) begin
                next_state = SPLATTERED;
            end else if (ground) begin
                // Return to the correct walking state after falling
                next_state = (state == WALK_LEFT || state == DIGGING) ? WALK_LEFT : WALK_RIGHT;
            end
        end
        
        SPLATTERED: begin
            // Remain in SPLATTERED
        end
    endcase
end

// Output Logic
always @(*) begin
    // Default: all outputs are 0
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;

    case(state)
        WALK_LEFT: walk_left = 1;
        WALK_RIGHT: walk_right = 1;
        FALLING: aaah = 1;
        DIGGING: digging = 1;
        SPLATTERED: begin
            // All outputs remain 0
        end
    endcase
end

// Fall Counter Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        fall_counter <= 5'b00000;
    end else if (state == FALLING) begin
        fall_counter <= fall_counter + 1;
    end else begin
        // Reset fall_counter when not in FALLING state
        fall_counter <= 5'b00000;
    end
end

endmodule