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

// State definitions
parameter WALK_LEFT     = 3'b000;
parameter WALK_RIGHT    = 3'b001;
parameter FALLING_LEFT  = 3'b010;
parameter FALLING_RIGHT = 3'b011;
parameter DIGGING_LEFT  = 3'b100;
parameter DIGGING_RIGHT = 3'b101;
parameter SPLATTERED    = 3'b110;

// Registers for current and next state
reg [2:0] state, next_state;
reg [4:0] fall_counter; // 5-bit counter for falling duration

// Fix: Reset logic for state and fall counter
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT; // Ensure reset sets the correct initial state
        fall_counter <= 5'd0; // Reset fall counter
    end else begin
        state <= next_state; // Update state
        if (aaah) begin
            fall_counter <= fall_counter + 1; // Increment fall counter if falling
        end else begin
            fall_counter <= 5'd0; // Reset fall counter if not falling
        end
    end
end

// Fix: State transition logic with correct priority handling
always @(*) begin
    case (state)
        WALK_LEFT: begin
            if (!ground) begin
                next_state = FALLING_LEFT; // Prioritize falling
            end else if (dig && ground) begin
                next_state = DIGGING_LEFT; // Then digging
            end else if (bump_left) begin
                next_state = WALK_RIGHT; // Then switching directions
            end else begin
                next_state = WALK_LEFT; // Continue walking left
            end
        end
        WALK_RIGHT: begin
            if (!ground) begin
                next_state = FALLING_RIGHT; // Prioritize falling
            end else if (dig && ground) begin
                next_state = DIGGING_RIGHT; // Then digging
            end else if (bump_right) begin
                next_state = WALK_LEFT; // Then switching directions
            end else begin
                next_state = WALK_RIGHT; // Continue walking right
            end
        end
        FALLING_LEFT, FALLING_RIGHT: begin
            if (ground) begin
                if (fall_counter > 20) begin
                    next_state = SPLATTERED; // Transition to splattered after falling too long
                end else begin
                    next_state = (state == FALLING_LEFT) ? WALK_LEFT : WALK_RIGHT; // Resume walking
                end
            end else begin
                next_state = state; // Continue falling
            end
        end
        DIGGING_LEFT, DIGGING_RIGHT: begin
            if (!ground) begin
                next_state = (state == DIGGING_LEFT) ? FALLING_LEFT : FALLING_RIGHT; // Transition to falling
            end else begin
                next_state = state; // Continue digging
            end
        end
        SPLATTERED: begin
            next_state = SPLATTERED; // Remain splattered
        end
        default: begin
            next_state = WALK_LEFT; // Default state
        end
    endcase
end

// Fix: Output logic to ensure correct output assignments
always @(*) begin
    walk_left = (state == WALK_LEFT);
    walk_right = (state == WALK_RIGHT);
    aaah = (state == FALLING_LEFT) || (state == FALLING_RIGHT);
    digging = (state == DIGGING_LEFT) || (state == DIGGING_RIGHT);
end

endmodule