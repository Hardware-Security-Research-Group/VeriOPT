module TopModule (
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

    // Step 2: State Encoding
    parameter OFF = 1'b0;
    parameter ON = 1'b1;

    // Step 3: State Register
    reg state, next_state;

    // Step 4: Asynchronous Reset Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, set the state to OFF
            state <= OFF;
        end else begin
            // Otherwise, transition to the next state
            state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        case (state)
            OFF: begin
                // In OFF state, check input j
                if (j)
                    next_state = ON; // Transition to ON if j is 1
                else
                    next_state = OFF; // Stay in OFF if j is 0
            end
            ON: begin
                // In ON state, check input k
                if (k)
                    next_state = OFF; // Transition to OFF if k is 1
                else
                    next_state = ON; // Stay in ON if k is 0
            end
        endcase
    end

    // Step 7: Output Logic
    always @(*) begin
        case (state)
            OFF: out = 1'b0; // Output is 0 in OFF state
            ON: out = 1'b1; // Output is 1 in ON state
        endcase
    end

endmodule