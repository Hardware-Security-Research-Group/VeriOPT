// Step 1: Define the states of the FSM
parameter S0 = 5'b00000;
parameter S1 = 5'b00001;
parameter S2 = 5'b00010;
parameter S3 = 5'b00100;
parameter S4 = 5'b01000;
parameter S5 = 5'b10000;

module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 2: Define the current state and next state
reg [4:0] current_state;
reg [4:0] next_state;

// Step 4: State transitions
always @(posedge CLK or posedge RST) begin
    // Step 5: Reset logic
    if (RST) begin
        current_state <= S0; // Reset all states to S0 when RST is active
    end else begin
        // Step 6: Determine the next state based on the current state and input signal
        case (current_state)
            S0: begin
                if (IN == 1'b1) begin
                    next_state = S1; // Transition to S1 when input is 1
                end else begin
                    next_state = S0; // Stay in S0 when input is 0
                end
            end
            S1: begin
                if (IN == 1'b0) begin
                    next_state = S2; // Transition to S2 when input is 0
                end else begin
                    next_state = S1; // Stay in S1 when input is 1
                end
            end
            S2: begin
                if (IN == 1'b0) begin
                    next_state = S3; // Transition to S3 when input is 0
                end else begin
                    next_state = S2; // Stay in S2 when input is 1
                end
            end
            S3: begin
                if (IN == 1'b1) begin
                    next_state = S4; // Transition to S4 when input is 1
                end else begin
                    next_state = S3; // Stay in S3 when input is 0
                end
            end
            S4: begin
                if (IN == 1'b1) begin
                    next_state = S5; // Transition to S5 when input is 1
                end else begin
                    next_state = S4; // Stay in S4 when input is 0
                end
            end
            S5: begin
                if (IN == 1'b0) begin
                    next_state = S0; // Transition to S0 when input is 0 (loop detection)
                end else begin
                    next_state = S5; // Stay in S5 when input is 1
                end
            end
        endcase
        current_state <= next_state; // Update the current state
    end
end

// Step 7: Output logic
always @(posedge CLK) begin
    // Step 8: Determine the output signal based on the current state
    // Fix: Added an else if condition to check for the current state being S0
    if (current_state == S5) begin
        MATCH <= 1'b1; // Output 1 when current state is S5
    end else if (current_state == S0) begin
        MATCH <= 1'b0; // Output 0 when current state is S0
    end else begin
        MATCH <= 1'b0; // Output 0 for other states
    end
    // Fix: Ensured that the output is correct for all states
end

endmodule