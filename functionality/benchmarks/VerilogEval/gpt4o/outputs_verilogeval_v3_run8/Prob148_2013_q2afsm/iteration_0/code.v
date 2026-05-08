module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // Step 2: State Encoding
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Registers for current and next state
    reg [1:0] current_state, next_state;

    // Step 3: State Register (Flip-Flops)
    // This always block updates the current state on the positive edge of the clock
    // or when the resetn is asserted.
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            current_state <= STATE_A; // Reset to state A
        else
            current_state <= next_state; // Update to next state
    end

    // Step 4: Next State Logic (State Table)
    // This always block determines the next state based on current_state and inputs r
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (r[0])
                    next_state = STATE_B; // Transition to state B
                else if (r[1])
                    next_state = STATE_C; // Transition to state C
                else if (r[2])
                    next_state = STATE_D; // Transition to state D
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
            default: next_state = STATE_A; // Default to state A
        endcase
    end

    // Step 5: Output Logic
    // This logic sets the outputs g[2:0] based on the current_state
    always @(*) begin
        g = 3'b000; // Default all outputs to 0
        case (current_state)
            STATE_B: g[0] = 1; // Set g0 in state B
            STATE_C: g[1] = 1; // Set g1 in state C
            // In STATE_A and STATE_D, all g outputs are 0
        endcase
    end

endmodule