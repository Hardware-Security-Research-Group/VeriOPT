module TopModule(
    input clk,
    input aresetn,
    input x,
    output reg z
);

// Step 1: Define the states of the Mealy-type finite state machine
parameter S0 = 2'b00; // Initial state, no sequence detected
parameter S1 = 2'b01; // Sequence "1" detected
parameter S2 = 2'b10; // Sequence "10" detected

reg [1:0] state; // current state
reg [1:0] nextState; // next state

// Step 2: Determine the state transitions
always @(*) begin
    // Fix 1: Implement the state transitions correctly
    case (state)
        S0: begin
            if (x) begin
                // Transition to S1 if x = 1
                nextState = S1; 
            end else begin
                // Stay in S0 if x = 0
                nextState = S0; 
            end
        end
        S1: begin
            if (!x) begin
                // Transition to S2 if x = 0
                nextState = S2; 
            end else begin
                // Stay in S1 if x = 1
                nextState = S1; 
            end
        end
        S2: begin
            if (x) begin
                // Transition to S1 if x = 1
                nextState = S1; 
            end else begin
                // Transition to S0 if x = 0
                nextState = S0; 
            end
        end
    endcase
end

always @(posedge clk or negedge aresetn) begin
    // Step 4: Implement the asynchronous reset
    if (!aresetn) begin
        // Fix 2: Reset the state to S0 and the output signal z to 0 when the reset signal is low
        state <= S0; // reset to initial state
        z <= 0; // reset output to 0
    end else begin
        // Fix 3: Update the state based on the next state
        state <= nextState;
        // Fix 4: Assert output to 1 when sequence "101" is detected
        if ((state == S2 && x) || (state == S1 && !x && nextState == S2)) begin
            z <= 1; 
        end else begin
            // Fix 5: Deassert output to 0 when sequence "101" is not detected
            z <= 0; 
        end
    end
end

// Step 3: Define the output logic
// No additional code needed, the output logic is handled in the state transitions
// Fix 6: No additional code needed, the above code implements the required functionality

endmodule