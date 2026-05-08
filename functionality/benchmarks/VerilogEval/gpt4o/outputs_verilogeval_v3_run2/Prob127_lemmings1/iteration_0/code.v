module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

    // Step 2: Define State Encoding
    localparam LEFT = 1'b0;  // Representing walk left state
    localparam RIGHT = 1'b1; // Representing walk right state

    // Step 3: State Register
    reg state;

    // Step 4: Asynchronous Reset and State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Asynchronous reset sets the state to LEFT
            state <= LEFT;
        end else begin
            // State Transition Logic
            case (state)
                LEFT: begin
                    // If bumped on left, switch to RIGHT
                    if (bump_left) state <= RIGHT;
                end
                RIGHT: begin
                    // If bumped on right, switch to LEFT
                    if (bump_right) state <= LEFT;
                end
            endcase
        end
    end

    // Step 6: Output Logic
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