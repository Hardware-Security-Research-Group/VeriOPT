module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Implementation Step 2: State Machine and Logic Initialization
// Define states for the Moore state machine
localparam STATE_NORMAL = 1'b0;
localparam STATE_COMPLEMENT = 1'b1;

// Registers for state and complement carry
reg state;
reg complement;

// Implementation Step 3: Reset Logic
// Asynchronous reset for state and complement
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= STATE_NORMAL;
        complement <= 1'b0;
    end else begin
        // Implementation Step 4: State Machine Implementation
        // State Transition Logic
        case (state)
            STATE_NORMAL: begin
                // If in normal state, check if transition to complement is needed
                if (x == 1'b0) begin
                    state <= STATE_COMPLEMENT;
                    complement <= 1'b1;  // Initialize carry bit for complementing
                end
            end
            STATE_COMPLEMENT: begin
                // Stay in complement state if reset is not asserted
                if (x == 1'b1) begin
                    state <= STATE_NORMAL;  // Transition back to normal if no more complement needed
                    complement <= 1'b0;  // Reset carry bit
                end
            end
        endcase
    end
end

// Implementation Step 5: Output Assignment
// Output logic based on state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        z <= 1'b0;
    end else begin
        case (state)
            STATE_NORMAL: begin
                z <= x;  // Output the input x in normal state
            end
            STATE_COMPLEMENT: begin
                z <= ~x + complement;  // Output the 2's complement of x
                complement <= 1'b0;  // Update complement for next cycle
            end
        endcase
    end
end

endmodule