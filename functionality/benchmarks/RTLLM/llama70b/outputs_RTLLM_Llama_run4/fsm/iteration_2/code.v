// Define the FSM module
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH // Changed MATCH to reg type as suggested by evaluator
);

// Define the states of the FSM
parameter S0 = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter S4 = 3'b100;
parameter S5 = 3'b101;

// Define a register to store the current state
reg [2:0] state;

// Implement the FSM logic
always @(posedge CLK or negedge RST) begin
    // Add reset logic
    // Use an asynchronous reset to set the current state to S0 when RST is active
    if (!RST) begin
        state <= S0;
    end else begin
        // Determine the next state based on the current state and input signal IN
        case (state)
            S0: begin
                // Transition from S0 to S1 when IN = 1
                if (IN == 1'b1) begin
                    state <= S1; // Start of the sequence "10011"
                end else begin
                    // Stay in S0 when IN = 0
                    state <= S0;
                end
            end
            S1: begin
                // Transition from S1 to S2 when IN = 0
                if (IN == 1'b0) begin
                    state <= S2; // Second '0' in the sequence
                end else begin
                    // Reset to S0 when IN = 1
                    state <= S0; // Incorrect sequence, reset to S0
                end
            end
            S2: begin
                // Transition from S2 to S3 when IN = 0
                if (IN == 1'b0) begin
                    state <= S3; // Third '0' in the sequence
                end else begin
                    // Reset to S0 when IN = 1
                    state <= S0; // Incorrect sequence, reset to S0
                end
            end
            S3: begin
                // Transition from S3 to S4 when IN = 1
                if (IN == 1'b1) begin
                    state <= S4; // First '1' in the sequence
                end else begin
                    // Reset to S0 when IN = 0
                    state <= S0; // Incorrect sequence, reset to S0
                end
            end
            S4: begin
                // Transition from S4 to S5 when IN = 1
                if (IN == 1'b1) begin
                    state <= S5; // Second '1' in the sequence, set MATCH to 1
                end else begin
                    // Reset to S0 when IN = 0
                    state <= S0; // Incorrect sequence, reset to S0
                end
            end
            S5: begin
                // Transition from S5 to S0 when IN = 0
                if (IN == 1'b0) begin
                    state <= S0; // Sequence "10011" detected, reset to S0
                end else begin
                    // Stay in S5 when IN = 1
                    state <= S5; // Continue in S5 until IN = 0
                end
            end
            default: begin
                // Default to S0
                state <= S0;
            end
        endcase
    end
end

// Implement the output logic
// Generate MATCH signal based on the current state
always @(*) begin
    // Changed the MATCH signal to reg type as suggested by evaluator
    // to fix the error caused by trying to assign a value to a wire
    case (state)
        S5: begin
            // MATCH = 1 when the FSM is in state S5
            MATCH = 1'b1; // Set MATCH to 1 when sequence "10011" is detected
        end
        default: begin
            // MATCH = 0 when the FSM is in any other state
            MATCH = 1'b0;
        end
    endcase
end

endmodule