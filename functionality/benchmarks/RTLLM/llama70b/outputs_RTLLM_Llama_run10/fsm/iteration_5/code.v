// Define the module fsm
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 1: Define the states of the FSM
// The FSM has 6 states: S0 (initial state), S1, S2, S3, S4, and S5 (final state)
parameter S0 = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter S4 = 3'b100;
parameter S5 = 3'b101;

// Step 2: Determine the state transitions
// The state transitions are based on the input signal (IN) and the current state
reg [2:0] state; // 3-bit register to store the current state
reg [2:0] next_state; // 3-bit register to store the next state

// Step 3: Determine the output signal (MATCH)
// The output signal (MATCH) is 1 when the FSM is in the final state (S5)
// The output signal (MATCH) is 0 in all other states

// Step 4: Implement the FSM using a case statement
// Use a case statement to implement the state transitions and output signal (MATCH)
always @(*) begin
    // Step 4: Implement the state transitions
    case (state)
        S0: begin
            // If IN is 1, transition to S1
            if (IN == 1) next_state = S1;
            // Otherwise, stay in S0
            else next_state = S0;
        end
        S1: begin
            // If IN is 0, transition to S2
            if (IN == 0) next_state = S2;
            // Otherwise, stay in S1
            else next_state = S1;
        end
        S2: begin
            // If IN is 0, transition to S3
            if (IN == 0) next_state = S3;
            // Otherwise, stay in S2
            else next_state = S2;
        end
        S3: begin
            // Fix: Changed the state transition to handle the sequence 10011
            if (IN == 1) next_state = S4;
            else next_state = S0; // Changed to S0
        end
        S4: begin
            // Fix: Changed the state transition to handle the sequence 10011
            if (IN == 1) next_state = S5;
            else next_state = S0; // Changed to S0
        end
        S5: begin
            // If IN is 0, transition to S0
            if (IN == 0) next_state = S0;
            // Otherwise, stay in S5
            else next_state = S5;
        end
        // Fix: Added a default case to handle any unexpected states
        default: next_state = S0;
    endcase
end

// Step 5: Add reset logic
// The FSM should reset to the initial state (S0) when the reset signal (RST) is active
// The output signal (MATCH) should be set to 0 when the reset signal (RST) is active
always @(posedge CLK or posedge RST) begin
    if (RST) begin
        // Reset the state to S0
        state <= S0;
        // Reset the output signal (MATCH) to 0
        MATCH <= 0;
    end
    else begin
        // Update the state
        state <= next_state;
        // Fix: Updated the output logic to set MATCH to 1 only when the current state is S5 and IN is 1, or when the next state is S5 and IN is 1
        if (state == S5 && IN == 1) MATCH <= 1;
        else if (next_state == S5 && IN == 1) MATCH <= 1;
        else MATCH <= 0;
    end
end

endmodule