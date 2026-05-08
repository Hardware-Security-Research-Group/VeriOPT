module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

    // Step 2: State Encoding
    parameter STATE_LEFT = 1'b0;
    parameter STATE_RIGHT = 1'b1;

    // Step 3: State Register
    reg current_state;

    // Step 4: Asynchronous Reset Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset to STATE_LEFT
            current_state <= STATE_LEFT;
        end else begin
            // Step 5: State Transition Logic
            case (current_state)
                STATE_LEFT: begin
                    if (bump_left) begin
                        // Transition from STATE_LEFT to STATE_RIGHT if bump_left is asserted
                        current_state <= STATE_RIGHT;
                    end
                end
                STATE_RIGHT: begin
                    if (bump_right) begin
                        // Transition from STATE_RIGHT to STATE_LEFT if bump_right is asserted
                        current_state <= STATE_LEFT;
                    end
                end
            endcase
        end
    end

    // Step 6: Output Logic
    always @(*) begin
        case (current_state)
            STATE_LEFT: begin
                // In STATE_LEFT, walk_left is 1, walk_right is 0
                walk_left = 1'b1;
                walk_right = 1'b0;
            end
            STATE_RIGHT: begin
                // In STATE_RIGHT, walk_left is 0, walk_right is 1
                walk_left = 1'b0;
                walk_right = 1'b1;
            end
        endcase
    end

endmodule