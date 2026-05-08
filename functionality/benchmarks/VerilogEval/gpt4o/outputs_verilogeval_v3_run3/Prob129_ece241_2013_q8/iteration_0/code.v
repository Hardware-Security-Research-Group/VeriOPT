module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

    // Step 2: State Definitions
    localparam S0 = 2'b00; // Initial state
    localparam S1 = 2'b01; // State after detecting '1'
    localparam S2 = 2'b10; // State after detecting '10'

    // Step 3: State Register Declaration
    reg [1:0] current_state, next_state;

    // Step 4: Asynchronous Reset Logic
    always @(negedge aresetn or posedge clk) begin
        if (!aresetn)
            current_state <= S0; // Reset to initial state
        else
            current_state <= next_state; // Update current state
    end

    // Step 5: State Transition Logic
    always @(*) begin
        case (current_state)
            S0: begin
                if (x)
                    next_state = S1; // Transition from S0 to S1 on '1'
                else
                    next_state = S0; // Stay in S0
            end
            S1: begin
                if (!x)
                    next_state = S2; // Transition from S1 to S2 on '0'
                else
                    next_state = S1; // Stay in S1
            end
            S2: begin
                if (x)
                    next_state = S1; // Transition from S2 to S1 on '1'
                else
                    next_state = S0; // Go back to S0
            end
            default: next_state = S0; // Default to initial state
        endcase
    end

    // Step 7: Output Logic
    always @(*) begin
        if (current_state == S2 && x)
            z = 1'b1; // Assert z when "101" sequence is detected
        else
            z = 1'b0; // Deassert z otherwise
    end

endmodule