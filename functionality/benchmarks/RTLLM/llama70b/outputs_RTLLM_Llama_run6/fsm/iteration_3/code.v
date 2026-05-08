// Step 1: Define the FSM states
// Define the possible states of the FSM
// S0: Initial state
// S1: After input 1
// S2: After input 0 (from S1)
// S3: After input 0 (from S2)
// S4: After input 1 (from S3)
// S5: After input 1 (from S4)

module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 2: Declare the module and ports
// Declare the width of the ports
// IN is a 1-bit signal
// CLK is a 1-bit signal
// RST is a 1-bit signal
// MATCH is a 1-bit signal
reg [4:0] state; // 5-bit state register

// Step 3: Implement the state transition logic
// Use an always block to describe the state transition logic
always @(posedge CLK or posedge RST) begin
    // Step 4: Implement the reset logic
    // If RST is active, reset the state to S0 and MATCH to 0
    if (RST) begin
        // Reset state to S0
        state <= 5'b00000; 
        MATCH <= 0;
    end else begin
        // Use a case statement to handle each state and its corresponding next state
        case (state)
            5'b00000: begin // S0
                // If input is 1, transition to S1
                if (IN) begin
                    // Step 5: Implement the output logic
                    // Reset MATCH to 0
                    MATCH <= 0;
                    state <= 5'b00001; // Transition to S1
                    // Fix: Reset MATCH to 0 in state S1
                end else begin
                    // If input is 0, stay in S0
                    state <= 5'b00000; // Stay in S0
                end
            end
            5'b00001: begin // S1
                // If input is 0, transition to S2
                if (!IN) begin
                    // Step 5: Implement the output logic
                    // Reset MATCH to 0
                    MATCH <= 0;
                    state <= 5'b00010; // Transition to S2
                    // Fix: Reset MATCH to 0 in state S2
                end else begin
                    // If input is 1, transition to S0
                    state <= 5'b00000; // Transition to S0
                    // Fix: Reset state to S0 when input is 1 in state S1
                end
            end
            5'b00010: begin // S2
                // If input is 0, transition to S3
                if (!IN) begin
                    // Step 5: Implement the output logic
                    // Reset MATCH to 0
                    MATCH <= 0;
                    state <= 5'b00100; // Transition to S3
                    // Fix: Reset MATCH to 0 in state S3
                end else begin
                    // If input is 1, transition to S0
                    state <= 5'b00000; // Transition to S0
                    // Fix: Reset state to S0 when input is 1 in state S2
                end
            end
            5'b00100: begin // S3
                // If input is 1, transition to S4
                if (IN) begin
                    // Step 5: Implement the output logic
                    // Reset MATCH to 0
                    MATCH <= 0;
                    state <= 5'b01000; // Transition to S4
                    // Fix: Reset MATCH to 0 in state S4
                end else begin
                    // If input is 0, transition to S0
                    state <= 5'b00000; // Transition to S0
                    // Fix: Reset state to S0 when input is 0 in state S3
                end
            end
            5'b01000: begin // S4
                // If input is 1, transition to S5 and set MATCH to 1
                if (IN) begin
                    // Step 5: Implement the output logic
                    // Set MATCH to 1
                    MATCH <= 1;
                    state <= 5'b10000; // Transition to S5
                    // Fix: Set MATCH to 1 in state S5
                end else begin
                    // If input is 0, transition to S0
                    state <= 5'b00000; // Transition to S0
                    // Fix: Reset state to S0 when input is 0 in state S4
                end
            end
            5'b10000: begin // S5
                // If input is 1, stay in S5 and set MATCH to 1
                if (IN) begin
                    // Step 5: Implement the output logic
                    // Set MATCH to 1
                    MATCH <= 1;
                    state <= 5'b10000; // Stay in S5
                    // Fix: Stay in S5 when input is 1
                end else begin
                    // If input is 0, transition to S0 and reset MATCH to 0
                    state <= 5'b00000; // Transition to S0
                    MATCH <= 0;
                    // Fix: Reset state to S0 and MATCH to 0 when input is 0 in state S5
                end
            end
            default: begin
                state <= 5'b00000; // Transition to S0
                MATCH <= 0;
            end
        endcase
    end
end

endmodule