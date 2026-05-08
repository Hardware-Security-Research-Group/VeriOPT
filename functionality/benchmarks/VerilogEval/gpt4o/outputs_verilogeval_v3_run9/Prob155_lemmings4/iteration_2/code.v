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

// State encoding
parameter WALK_LEFT = 3'b000;
parameter WALK_RIGHT = 3'b001;
parameter FALL_LEFT = 3'b010;
parameter FALL_RIGHT = 3'b011;
parameter DIG_LEFT = 3'b100;
parameter DIG_RIGHT = 3'b101;
parameter SPLATTERED = 3'b110;

// Registers to hold the state and fall counter
reg [2:0] state;
reg [4:0] fall_counter;

// State transition logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Properly initialize state and outputs on reset
        state <= WALK_LEFT;
        fall_counter <= 0;
        walk_left <= 1;
        walk_right <= 0;
        aaah <= 0;
        digging <= 0;
    end else begin
        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    // Fix: Transition to FALL_LEFT when ground disappears
                    state <= FALL_LEFT;
                end else if (dig) begin
                    // Transition to DIG_LEFT when dig signal is active
                    state <= DIG_LEFT;
                end else if (bump_left) begin
                    // Transition to WALK_RIGHT when bump_left is active
                    state <= WALK_RIGHT;
                end
            end

            WALK_RIGHT: begin
                if (!ground) begin
                    // Fix: Transition to FALL_RIGHT when ground disappears
                    state <= FALL_RIGHT;
                end else if (dig) begin
                    // Transition to DIG_RIGHT when dig signal is active
                    state <= DIG_RIGHT;
                end else if (bump_right) begin
                    // Transition to WALK_LEFT when bump_right is active
                    state <= WALK_LEFT;
                end
            end

            FALL_LEFT: begin
                if (ground) begin
                    if (fall_counter > 20) begin
                        // Transition to SPLATTERED if fall_counter exceeds 20
                        state <= SPLATTERED;
                    end else begin
                        // Transition back to WALK_LEFT when ground reappears
                        state <= WALK_LEFT;
                    end
                    fall_counter <= 0; // Fix: Reset fall_counter when hitting the ground
                end else begin
                    // Increment fall_counter while falling
                    fall_counter <= fall_counter + 1;
                end
            end

            FALL_RIGHT: begin
                if (ground) begin
                    if (fall_counter > 20) begin
                        // Transition to SPLATTERED if fall_counter exceeds 20
                        state <= SPLATTERED;
                    end else begin
                        // Transition back to WALK_RIGHT when ground reappears
                        state <= WALK_RIGHT;
                    end
                    fall_counter <= 0; // Fix: Reset fall_counter when hitting the ground
                end else begin
                    // Increment fall_counter while falling
                    fall_counter <= fall_counter + 1;
                end
            end

            DIG_LEFT: begin
                if (!ground) begin
                    // Transition to FALL_LEFT when ground disappears during digging
                    state <= FALL_LEFT;
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
                    // Transition to FALL_RIGHT when ground disappears during digging
                    state <= FALL_RIGHT;
                end
            end

            SPLATTERED: begin
                // Remain in SPLATTERED state indefinitely
            end
        endcase
    end
end

// Output logic based on current state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Initialize outputs on reset
        walk_left <= 1;
        walk_right <= 0;
        aaah <= 0;
        digging <= 0;
    end else begin
        // Fix: Ensure outputs are correctly set based on the current state
        walk_left <= (state == WALK_LEFT);
        walk_right <= (state == WALK_RIGHT);
        aaah <= (state == FALL_LEFT) || (state == FALL_RIGHT);
        digging <= (state == DIG_LEFT) || (state == DIG_RIGHT);
    end
end

endmodule