module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

// Step 2: State Encoding
parameter S0 = 2'b00; // Initial state, waiting for "1"
parameter S1 = 2'b01; // State after detecting "1", waiting for "0"
parameter S2 = 2'b10; // State after detecting "10", waiting for "1"

// Step 3: State Register
reg [1:0] current_state, next_state;

// Step 4: State Transition Logic
always @(posedge clk or negedge aresetn) begin
    if (!aresetn)
        current_state <= S0; // Reset condition: go to initial state
    else
        current_state <= next_state; // Update current state to next state
end

// Step 5: Next State Logic
always @(*) begin
    case (current_state)
        S0: begin
            if (x)
                next_state = S1; // Transition to S1 if x is 1
            else
                next_state = S0; // Remain in S0
        end
        S1: begin
            if (x)
                next_state = S1; // Remain in S1 if x is 1
            else
                next_state = S2; // Transition to S2 if x is 0
        end
        S2: begin
            if (x)
                next_state = S1; // Transition to S1 if x is 1
            else
                next_state = S0; // Transition to S0 if x is 0
        end
        default: next_state = S0; // Default to S0 for safety
    endcase
end

// Step 6: Output Logic
always @(*) begin
    if (current_state == S2 && x)
        z = 1; // Assert z when "101" is detected
    else
        z = 0; // Otherwise, z is 0
end

endmodule