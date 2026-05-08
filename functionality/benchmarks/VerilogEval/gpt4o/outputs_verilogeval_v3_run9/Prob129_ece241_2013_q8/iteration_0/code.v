module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

    // Step 2: State Encoding
    parameter S0 = 2'b00; // Initial state or reset state
    parameter S1 = 2'b01; // State after detecting '1'
    parameter S2 = 2'b10; // State after detecting '10'

    // Step 2: Declare registers for state and next state
    reg [1:0] state, next_state;

    // Step 3: State Transition Logic
    always @(posedge clk or negedge aresetn) begin
        if (!aresetn) begin
            state <= S0; // Reset state to S0
        end else begin
            state <= next_state; // Update state to next state
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (state)
            S0: begin
                if (x)
                    next_state = S1; // Move to S1 if x is 1
                else
                    next_state = S0; // Stay in S0 if x is 0
            end
            S1: begin
                if (!x)
                    next_state = S2; // Move to S2 if x is 0
                else
                    next_state = S1; // Stay in S1 if x is 1
            end
            S2: begin
                if (x)
                    next_state = S1; // Move to S1 if x is 1
                else
                    next_state = S0; // Move to S0 if x is 0
            end
            default: next_state = S0; // Default to S0
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        if (state == S2 && x) begin
            z = 1; // z is asserted when '101' sequence is detected
        end else begin
            z = 0; // z is deasserted in other cases
        end
    end

endmodule