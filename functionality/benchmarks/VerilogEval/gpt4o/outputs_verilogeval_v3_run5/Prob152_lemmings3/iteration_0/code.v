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

    // Step 2: Define State Encoding
    parameter WALK_LEFT = 2'b00;
    parameter WALK_RIGHT = 2'b01;
    parameter AAAH = 2'b10;
    parameter DIGGING = 2'b11;

    // Step 3: Declare Registers for State Management
    reg [1:0] current_state, next_state;

    // Step 4: Implement the State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset logic: Initial state is WALK_LEFT
            current_state <= WALK_LEFT;
        end else begin
            // State transition based on the next state logic
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            WALK_LEFT: begin
                if (!ground) begin
                    // Transition to falling if no ground
                    next_state = AAAH;
                end else if (dig) begin
                    // Transition to digging if dig is asserted and on ground
                    next_state = DIGGING;
                end else if (bump_left) begin
                    // Transition to walking right if bumped left
                    next_state = WALK_RIGHT;
                end else begin
                    // Remain walking left
                    next_state = WALK_LEFT;
                end
            end
            WALK_RIGHT: begin
                if (!ground) begin
                    // Transition to falling if no ground
                    next_state = AAAH;
                end else if (dig) begin
                    // Transition to digging if dig is asserted and on ground
                    next_state = DIGGING;
                end else if (bump_right) begin
                    // Transition to walking left if bumped right
                    next_state = WALK_LEFT;
                end else begin
                    // Remain walking right
                    next_state = WALK_RIGHT;
                end
            end
            AAAH: begin
                if (ground) begin
                    // Resume walking in original direction if ground reappears
                    next_state = (current_state == WALK_LEFT) ? WALK_LEFT : WALK_RIGHT;
                end else begin
                    // Remain falling
                    next_state = AAAH;
                end
            end
            DIGGING: begin
                if (!ground) begin
                    // Transition to falling if no ground
                    next_state = AAAH;
                end else begin
                    // Remain digging
                    next_state = DIGGING;
                end
            end
            default: next_state = WALK_LEFT; // Default case
        endcase
    end

    // Step 5: Implement the Output Logic
    always @(*) begin
        // Default all outputs to 0
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;
        
        case (current_state)
            WALK_LEFT: walk_left = 1;
            WALK_RIGHT: walk_right = 1;
            AAAH: aaah = 1;
            DIGGING: digging = 1;
        endcase
    end

endmodule