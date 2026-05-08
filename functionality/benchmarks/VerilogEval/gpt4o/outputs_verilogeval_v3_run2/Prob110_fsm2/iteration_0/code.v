module TopModule (
    input clk,
    input areset,
    input j,
    input k,
    output reg out
);

    // Step 2: State Declaration
    parameter OFF = 1'b0;
    parameter ON = 1'b1;

    // Step 3: State Register
    reg state;
    reg next_state;

    // Step 4: State Transition Logic
    always @(posedge clk or posedge areset) begin
        // Sub-step a: Asynchronous reset to state OFF
        if (areset) begin
            state <= OFF;
        end else begin
            // Sub-step b: Update state to next_state on clock edge
            state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        case(state)
            // Sub-step a: Current state is OFF
            OFF: begin
                if (j == 1'b0) 
                    next_state = OFF; // Stay in OFF
                else
                    next_state = ON;  // Transition to ON
            end
            // Sub-step b: Current state is ON
            ON: begin
                if (k == 1'b0)
                    next_state = ON;  // Stay in ON
                else
                    next_state = OFF; // Transition to OFF
            end
            default: next_state = OFF; // Default case to handle unexpected states
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        case(state)
            OFF: out = 1'b0; // Sub-step a: Output 0 in OFF state
            ON:  out = 1'b1; // Sub-step b: Output 1 in ON state
            default: out = 1'b0; // Default case for safety
        endcase
    end

endmodule