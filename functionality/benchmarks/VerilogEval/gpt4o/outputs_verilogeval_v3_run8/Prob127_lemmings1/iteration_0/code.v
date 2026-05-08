module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

    // Step 2: Define the states
    parameter LEFT = 1'b0;
    parameter RIGHT = 1'b1;

    // Step 3: Declare registers for the state machine
    reg state;

    // Step 4: Implement the asynchronous reset logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset to initial state: walk left
            state <= LEFT;
        end else begin
            // Step 5: Implement the state transition logic
            case (state)
                LEFT: begin
                    if (bump_left) begin
                        // Bumped on the left, change to RIGHT
                        state <= RIGHT;
                    end
                end
                RIGHT: begin
                    if (bump_right) begin
                        // Bumped on the right, change to LEFT
                        state <= LEFT;
                    end
                end
            endcase
        end
    end

    // Step 6: Implement the output logic
    always @(*) begin
        case (state)
            LEFT: begin
                walk_left = 1;
                walk_right = 0;
            end
            RIGHT: begin
                walk_left = 0;
                walk_right = 1;
            end
        endcase
    end

endmodule