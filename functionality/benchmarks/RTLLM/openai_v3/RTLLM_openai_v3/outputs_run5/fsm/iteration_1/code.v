module fsm (
    input wire CLK,    // Clock signal for synchronous operations
    input wire RST,    // Reset signal to initialize the FSM
    input wire IN,     // Input signal to the FSM
    output reg MATCH   // Output signal indicating a match condition
);

    // Step 2: State declarations
    parameter S0 = 3'b000, // Initial state
              S1 = 3'b001, // State after receiving '1'
              S2 = 3'b010, // State after receiving '10'
              S3 = 3'b011, // State after receiving '100'
              S4 = 3'b100, // State after receiving '1001'
              S5 = 3'b101; // Final state after receiving '10011'

    // Step 3: State registers
    reg [2:0] state, next_state; // Registers to hold current and next state

    // Step 4: State transition logic
    always @(posedge CLK or posedge RST) begin
        if (RST)
            // Reset condition: go to initial state
            state <= S0;
        else
            // Update the current state to the next state
            state <= next_state;
    end

    // Step 4 continued: Next state logic
    always @(*) begin
        case (state)
            S0: next_state = (IN) ? S1 : S0; // If IN=1, go to S1
            S1: next_state = (IN) ? S1 : S2; // If IN=0, go to S2
            S2: next_state = (IN) ? S1 : S3; // If IN=0, go to S3
            S3: next_state = (IN) ? S4 : S0; // If IN=1, go to S4
            S4: next_state = (IN) ? S5 : S0; // If IN=1, go to S5
            S5: next_state = (IN) ? S1 : S2; // Support loop detection, go to S1 or S2
            default: next_state = S0;        // Default state is S0
        endcase
    end

    // Step 5: Output logic
    always @(*) begin
        // Fix: Adjust output logic to assert MATCH immediately after reaching S5
        MATCH = (state == S4 && IN) ? 1'b1 : 1'b0; // MATCH asserted after '10011'
    end

endmodule