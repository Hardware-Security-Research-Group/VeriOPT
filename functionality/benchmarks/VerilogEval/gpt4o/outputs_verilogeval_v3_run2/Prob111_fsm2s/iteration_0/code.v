module TopModule (
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

    // Step 2: State Encoding
    parameter OFF = 1'b0, ON = 1'b1;

    // Step 3: State Register Declaration
    reg state, next_state;

    // Step 4: Synchronous State Transition Logic
    always @(posedge clk) begin
        // Check for synchronous reset
        if (reset)
            state <= OFF; // Reset state to OFF
        else
            state <= next_state; // Update current state to next state
    end

    // Step 5: Next State Logic
    always @(*) begin
        case (state)
            OFF: begin
                if (j)
                    next_state = ON; // Transition to ON if j = 1
                else
                    next_state = OFF; // Remain in OFF if j = 0
            end
            ON: begin
                if (k)
                    next_state = OFF; // Transition to OFF if k = 1
                else
                    next_state = ON; // Remain in ON if k = 0
            end
            default: next_state = OFF; // Default to OFF in case of undefined state
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        case (state)
            OFF: out = 1'b0; // Output is 0 in OFF state
            ON: out = 1'b1; // Output is 1 in ON state
            default: out = 1'b0; // Default output for safety
        endcase
    end

endmodule