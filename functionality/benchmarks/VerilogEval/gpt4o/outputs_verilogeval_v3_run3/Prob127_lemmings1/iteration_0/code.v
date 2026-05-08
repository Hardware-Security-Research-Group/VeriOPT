module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

    // Step 2: State Encoding
    parameter WALK_LEFT = 1'b0;
    parameter WALK_RIGHT = 1'b1;

    // Step 3: State Register Declaration
    reg state;

    // Step 4: State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset Logic: If the asynchronous reset is asserted, set the state to WALK_LEFT
            state <= WALK_LEFT;
        end else begin
            // State Transition
            case (state)
                WALK_LEFT: begin
                    // If in WALK_LEFT state and bump_left is asserted, transition to WALK_RIGHT
                    if (bump_left || (bump_left && bump_right)) begin
                        state <= WALK_RIGHT;
                    end
                end
                WALK_RIGHT: begin
                    // If in WALK_RIGHT state and bump_right is asserted, transition to WALK_LEFT
                    if (bump_right || (bump_left && bump_right)) begin
                        state <= WALK_LEFT;
                    end
                end
            endcase
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        // Determine outputs based on current state
        case (state)
            WALK_LEFT: begin
                walk_left = 1;
                walk_right = 0;
            end
            WALK_RIGHT: begin
                walk_left = 0;
                walk_right = 1;
            end
        endcase
    end

endmodule