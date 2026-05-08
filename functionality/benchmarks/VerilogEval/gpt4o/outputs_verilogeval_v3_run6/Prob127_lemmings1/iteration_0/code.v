module TopModule (
    input clk,          // Clock signal
    input areset,       // Asynchronous reset signal
    input bump_left,    // Input signal indicating left bump
    input bump_right,   // Input signal indicating right bump
    output reg walk_left,   // Output signal indicating walking left
    output reg walk_right   // Output signal indicating walking right
);

    // Step 1: Parameters for state representation
    parameter STATE_LEFT = 1'b0;  // State for walking left
    parameter STATE_RIGHT = 1'b1; // State for walking right

    // Step 2: Register to hold the current state
    reg state;

    // Step 3: Asynchronous Reset Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset to walk left state
            state <= STATE_LEFT;
        end else begin
            // Step 4: State Transition Logic
            case (state)
                STATE_LEFT: begin
                    if (bump_left) begin
                        state <= STATE_RIGHT; // Switch to walking right
                    end else begin
                        state <= STATE_LEFT; // Remain walking left
                    end
                end
                STATE_RIGHT: begin
                    if (bump_right) begin
                        state <= STATE_LEFT; // Switch to walking left
                    end else begin
                        state <= STATE_RIGHT; // Remain walking right
                    end
                end
            endcase
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        case (state)
            STATE_LEFT: begin
                walk_left = 1;
                walk_right = 0;
            end
            STATE_RIGHT: begin
                walk_left = 0;
                walk_right = 1;
            end
        endcase
    end

endmodule