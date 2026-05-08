module fsm(
    input CLK,       // Clock signal
    input RST,       // Reset signal
    input IN,        // Input signal
    output reg MATCH // Output signal indicating the match condition
);

    // Step 1: Define States
    typedef enum reg [2:0] {
        S0 = 3'b000, // Initial state, waiting for '1'
        S1 = 3'b001, // Detected '1', waiting for '0'
        S2 = 3'b010, // Detected '10', waiting for another '0'
        S3 = 3'b011, // Detected '100', waiting for '1'
        S4 = 3'b100, // Detected '1001', waiting for '1'
        S5 = 3'b101  // Detected '10011', MATCH condition
    } state_t;

    // Step 2: Declare Registers
    reg [2:0] current_state, next_state;

    // Step 3: State Transition Logic
    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            current_state <= S0; // Reset Logic
            MATCH <= 1'b0;       // Reset MATCH to 0
        end else begin
            current_state <= next_state; // Update current state
            if (current_state == S4 && IN) begin
                MATCH <= 1'b1;   // Assert MATCH when transition from S4 to S5
            end else begin
                MATCH <= 1'b0;   // Otherwise, reset MATCH
            end
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        // Default state is to remain in the current state
        next_state = current_state;

        case (current_state)
            S0: begin
                if (IN) next_state = S1; // Transition from S0 to S1 on '1'
            end
            S1: begin
                if (!IN) next_state = S2; // Transition from S1 to S2 on '0'
            end
            S2: begin
                if (!IN) next_state = S3; // Transition from S2 to S3 on '0'
                else next_state = S1;     // Reset to S1 if '1'
            end
            S3: begin
                if (IN) next_state = S4; // Transition from S3 to S4 on '1'
                else next_state = S0;    // Reset to S0 if '0'
            end
            S4: begin
                if (IN) next_state = S5; // Transition from S4 to S5 on '1'
                else next_state = S2;    // Return to S2 for overlapping detection
            end
            S5: begin
                next_state = S0;         // Reset to S0 after MATCH is asserted
            end
            default: next_state = S0;   // Default case to reset to initial state
        endcase
    end

endmodule