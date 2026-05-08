module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Registers for current and next state
    reg [1:0] current_state, next_state;

    // Fix: State Register (Flip-Flops) with Synchronous Reset
    always @(posedge clk) begin
        if (!resetn)
            current_state <= STATE_A; // Reset to state A
        else
            current_state <= next_state; // Update to next state
    end

    // Fix: Next State Logic (State Table) with Correct Priority Handling
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (r[0])
                    next_state = STATE_B; // Highest priority, transition to state B
                else if (r[1])
                    next_state = STATE_C; // Medium priority, transition to state C
                else if (r[2])
                    next_state = STATE_D; // Lowest priority, transition to state D
                else
                    next_state = STATE_A; // Remain in state A
            end
            STATE_B: begin
                if (r[0])
                    next_state = STATE_B; // Remain in state B
                else
                    next_state = STATE_A; // Transition to state A
            end
            STATE_C: begin
                if (r[1])
                    next_state = STATE_C; // Remain in state C
                else
                    next_state = STATE_A; // Transition to state A
            end
            STATE_D: begin
                if (r[2])
                    next_state = STATE_D; // Remain in state D
                else
                    next_state = STATE_A; // Transition to state A
            end
            default: next_state = STATE_A; // Default to state A
        endcase
    end

    // Fix: Output Logic to Correctly Set g Based on State
    always @(*) begin
        g = 3'b000; // Default all outputs to 0
        case (current_state)
            STATE_B: g[0] = 1; // Set g0 in state B
            STATE_C: g[1] = 1; // Set g1 in state C
            STATE_D: g[2] = 1; // Set g2 in state D
            // In STATE_A, all g outputs are 0
        endcase
    end

endmodule