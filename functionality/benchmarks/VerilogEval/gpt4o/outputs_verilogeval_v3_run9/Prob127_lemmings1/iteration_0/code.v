module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

// Parameters for state representation
parameter LEFT = 1'b0;
parameter RIGHT = 1'b1;

// Register to hold the current state of the Lemming
reg state;

// Asynchronous reset logic and state transition logic
always @(posedge clk or posedge areset) begin
    // Step 3: Asynchronous reset logic
    if (areset) begin
        state <= LEFT; // Reset to walk left
    end else begin
        // Step 4: State transition logic
        case (state)
            LEFT: begin
                if (bump_left) begin
                    state <= RIGHT; // Switch to walking right
                end
            end
            RIGHT: begin
                if (bump_right) begin
                    state <= LEFT; // Switch to walking left
                end
            end
        endcase
    end
end

// Step 5: Output logic derived from state
always @(*) begin
    case (state)
        LEFT: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
        end
        RIGHT: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
        end
    endcase
end

endmodule