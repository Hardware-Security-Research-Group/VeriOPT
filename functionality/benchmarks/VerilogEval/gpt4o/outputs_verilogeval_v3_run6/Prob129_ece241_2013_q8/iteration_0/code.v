module TopModule (
    input wire clk,
    input wire aresetn,
    input wire x,
    output reg z
);

    // Step 2: State Declaration
    parameter S0 = 2'b00; // Initial state
    parameter S1 = 2'b01; // State after detecting the first '1'
    parameter S2 = 2'b10; // State after detecting '10'

    // Step 3: State Register
    reg [1:0] state, next_state;

    // Step 4: Asynchronous Reset
    always @(negedge aresetn or posedge clk) begin
        if (!aresetn)
            state <= S0; // Reset state to S0
        else
            state <= next_state; // Update state to next_state on clock edge
    end

    // Step 6: Next State Logic
    always @(*) begin
        case (state)
            S0: begin
                if (x)
                    next_state = S1; // Move to S1 if '1' is detected
                else
                    next_state = S0; // Remain in S0 if '0' is detected
            end
            S1: begin
                if (!x)
                    next_state = S2; // Move to S2 if '0' is detected after '1'
                else
                    next_state = S1; // Remain in S1 if another '1' is detected
            end
            S2: begin
                if (x)
                    next_state = S1; // Assert z and move to S1 if '1' is detected after '10'
                else
                    next_state = S0; // Move to S0 if another '0' is detected
            end
            default: next_state = S0; // Default state
        endcase
    end

    // Step 7: Output Logic
    always @(*) begin
        z = (state == S2 && x); // Assert z when in state S2 and x is '1'
    end

endmodule