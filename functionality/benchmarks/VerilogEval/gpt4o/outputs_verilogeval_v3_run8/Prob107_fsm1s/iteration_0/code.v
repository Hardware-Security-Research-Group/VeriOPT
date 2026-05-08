module TopModule (
    input clk,       // Clock input
    input reset,     // Synchronous active-high reset
    input in,        // Input signal
    output reg out   // Output signal
);

    // Step 1: Define parameters for the states
    parameter STATE_B = 1'b0;  // State B
    parameter STATE_A = 1'b1;  // State A

    // Step 2: Declare state and next_state registers
    reg state;       // Current state
    reg next_state;  // Next state

    // Step 3: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            state <= STATE_B;  // Reset state to STATE_B
        end else begin
            state <= next_state;  // Update state to next_state
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (state)
            STATE_B: begin
                if (in == 0)
                    next_state = STATE_A;  // Transition from B to A
                else
                    next_state = STATE_B;  // Remain in B
            end
            STATE_A: begin
                if (in == 0)
                    next_state = STATE_B;  // Transition from A to B
                else
                    next_state = STATE_A;  // Remain in A
            end
            default: begin
                next_state = STATE_B;  // Default to STATE_B
            end
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        case (state)
            STATE_B: out = 1'b1;  // Output is 1 in STATE_B
            STATE_A: out = 1'b0;  // Output is 0 in STATE_A
            default: out = 1'b1;  // Default output
        endcase
    end

endmodule