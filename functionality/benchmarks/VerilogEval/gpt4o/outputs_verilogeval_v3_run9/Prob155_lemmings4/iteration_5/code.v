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
        // Initialize state and outputs on reset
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
                    // Prioritize falling over other actions
                    state <= FALL_LEFT;
                end else if (dig) begin
                    state <= DIG_LEFT;
                end else if (bump_left) begin
                    state <= WALK_RIGHT;
                end
            end

            WALK_RIGHT: begin
                if (!ground) begin
                    state <= FALL_RIGHT;
                end else if (dig) begin
                    state <= DIG_RIGHT;
                end else if (bump_right) begin
                    state <= WALK_LEFT;
                end
            end

            FALL_LEFT: begin
                if (ground) begin
                    if (fall_counter > 20) begin
                        state <= SPLATTERED;
                    end else begin
                        state <= WALK_LEFT;
                    end
                    fall_counter <= 0; // Reset fall_counter when hitting the ground
                end else begin
                    fall_counter <= fall_counter + 1; // Increment fall_counter while falling
                end
            end

            FALL_RIGHT: begin
                if (ground) begin
                    if (fall_counter > 20) begin
                        state <= SPLATTERED;
                    end else begin
                        state <= WALK_RIGHT;
                    end
                    fall_counter <= 0; // Reset fall_counter when hitting the ground
                end else begin
                    fall_counter <= fall_counter + 1; // Increment fall_counter while falling
                end
            end

            DIG_LEFT: begin
                if (!ground) begin
                    state <= FALL_LEFT;
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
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
        // Update outputs based on the current state
        case (state)
            WALK_LEFT: begin
                walk_left <= 1;
                walk_right <= 0;
                aaah <= 0;
                digging <= 0;
            end

            WALK_RIGHT: begin
                walk_left <= 0;
                walk_right <= 1;
                aaah <= 0;
                digging <= 0;
            end

            FALL_LEFT, FALL_RIGHT: begin
                walk_left <= 0;
                walk_right <= 0;
                aaah <= 1;
                digging <= 0;
            end

            DIG_LEFT, DIG_RIGHT: begin
                walk_left <= 0;
                walk_right <= 0;
                aaah <= 0;
                digging <= 1;
            end

            SPLATTERED: begin
                walk_left <= 0;
                walk_right <= 0;
                aaah <= 0;
                digging <= 0;
            end
        endcase
    end
end

endmodule