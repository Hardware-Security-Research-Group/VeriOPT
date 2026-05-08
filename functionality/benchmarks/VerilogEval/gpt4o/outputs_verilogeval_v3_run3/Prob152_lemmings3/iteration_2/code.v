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

    // Step 2: Define the State Encoding
    typedef enum reg [2:0] {
        WALK_LEFT = 3'b000,
        WALK_RIGHT = 3'b001,
        FALL_LEFT = 3'b010,
        FALL_RIGHT = 3'b011,
        DIG_LEFT = 3'b100,
        DIG_RIGHT = 3'b101
    } state_t;
    
    // Step 3: Declare the State Registers
    state_t current_state, next_state;

    // Step 3: State Register Logic
    // Update current_state on posedge clk or areset
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            current_state <= WALK_LEFT; // Reset to WALK_LEFT state
        end else begin
            current_state <= next_state; // Transition to next state
        end
    end

    // Step 4: Next State Logic with Fixes
    // Determine next_state based on current_state and inputs
    always @(*) begin
        case (current_state)
            WALK_LEFT: begin
                if (!ground)
                    next_state = FALL_LEFT; // Start falling
                else if (dig && ground)
                    next_state = DIG_LEFT; // Start digging
                else if (bump_left || bump_right) // Simultaneous bump handling
                    next_state = WALK_RIGHT; // Change direction if any bump
                else
                    next_state = WALK_LEFT; // Continue walking left
            end
            WALK_RIGHT: begin
                if (!ground)
                    next_state = FALL_RIGHT; // Start falling
                else if (dig && ground)
                    next_state = DIG_RIGHT; // Start digging
                else if (bump_right || bump_left) // Simultaneous bump handling
                    next_state = WALK_LEFT; // Change direction if any bump
                else
                    next_state = WALK_RIGHT; // Continue walking right
            end
            FALL_LEFT: begin
                if (ground)
                    next_state = WALK_LEFT; // Resume walking left
                else
                    next_state = FALL_LEFT; // Continue falling
            end
            FALL_RIGHT: begin
                if (ground)
                    next_state = WALK_RIGHT; // Resume walking right
                else
                    next_state = FALL_RIGHT; // Continue falling
            end
            DIG_LEFT: begin
                if (!ground)
                    next_state = FALL_LEFT; // Start falling
                else
                    next_state = DIG_LEFT; // Continue digging
            end
            DIG_RIGHT: begin
                if (!ground)
                    next_state = FALL_RIGHT; // Start falling
                else
                    next_state = DIG_RIGHT; // Continue digging
            end
            default: next_state = WALK_LEFT; // Default state
        endcase
    end

    // Step 5: Output Logic
    // Determine outputs based on current_state
    always @(*) begin
        // Default outputs
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;
        
        case (current_state)
            WALK_LEFT: walk_left = 1;
            WALK_RIGHT: walk_right = 1;
            FALL_LEFT, FALL_RIGHT: aaah = 1;
            DIG_LEFT: begin
                walk_left = 1;
                digging = 1;
            end
            DIG_RIGHT: begin
                walk_right = 1;
                digging = 1;
            end
        endcase
    end

endmodule