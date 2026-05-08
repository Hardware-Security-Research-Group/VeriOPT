module TopModule(
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Step 1: Define the states of the finite-state machine
parameter S0 = 4'b0000; // Initial state, waiting for the first 1 in the sequence
parameter S1 = 4'b0001; // First 1 detected, waiting for the second 1
parameter S2 = 4'b0010; // Second 1 detected, waiting for the 0
parameter S3 = 4'b0011; // 0 detected, waiting for the final 1
parameter S4 = 4'b0100; // Final 1 detected, sequence 1101 found, set start_shifting to 1

// Step 2: Determine the state transitions
reg [3:0] current_state; // Register to store the current state

// Step 3: Implement the state machine logic
always @(posedge clk) begin
    // Fix 1: Check the reset signal at the positive edge of the clock signal
    if (reset) begin
        // Step 4: Handle the reset condition
        current_state <= S0; // Reset the state machine to its initial state
        start_shifting <= 0; // Reset the start_shifting output
    end else begin
        case (current_state)
            S0: begin
                // Step 3: Implement the state machine logic for S0
                if (data == 1'b1) begin
                    current_state <= S1; // Transition to S1 if input bit is 1
                end else begin
                    current_state <= S0; // Stay in S0 if input bit is 0
                end
            end
            S1: begin
                // Step 3: Implement the state machine logic for S1
                if (data == 1'b1) begin
                    current_state <= S2; // Transition to S2 if input bit is 1
                end else begin
                    // Fix 2: Transition to S0 if input bit is 0 in S1
                    current_state <= S0; // Transition to S0 if input bit is 0
                end
            end
            S2: begin
                // Step 3: Implement the state machine logic for S2
                if (data == 1'b0) begin
                    current_state <= S3; // Transition to S3 if input bit is 0
                end else begin
                    // Fix 3: Transition to S0 if input bit is 1 in S2
                    current_state <= S0; // Transition to S0 if input bit is 1
                end
            end
            S3: begin
                // Step 3: Implement the state machine logic for S3
                if (data == 1'b1) begin
                    current_state <= S4; // Transition to S4 if input bit is 1
                end else begin
                    // Fix 4: Transition to S0 if input bit is 0 in S3
                    current_state <= S0; // Transition to S0 if input bit is 0
                end
            end
            S4: begin
                // Step 5: Set the start_shifting output
                start_shifting <= 1'b1; // Set start_shifting to 1 when sequence 1101 is found
            end
            default: begin
                // Fix 5: Default to S0 if current state is unknown
                current_state <= S0; // Default to S0 if current state is unknown
            end
        endcase
    end
end

endmodule