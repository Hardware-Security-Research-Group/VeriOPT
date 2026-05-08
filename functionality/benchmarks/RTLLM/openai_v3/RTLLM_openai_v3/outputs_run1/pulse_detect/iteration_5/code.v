// Verilog module for pulse detection
// Module name: pulse_detect

module pulse_detect (
    input clk,        // Clock signal
    input rst_n,      // Reset signal (active low)
    input data_in,    // One-bit input signal
    output reg data_out // Output signal indicating the presence of pulses
);

    // Step 1: Define state parameters for state machine
    parameter s0 = 2'b00; // Initial state, waiting for '0'
    parameter s1 = 2'b01; // Detected initial '0'
    parameter s2 = 2'b10; // Detected transition to '1' after '0'
    parameter s3 = 2'b11; // Detected transition back to '0' after '1' (pulse complete)

    // Step 2: Declare state registers to keep track of the current and next state
    reg [1:0] state;
    reg [1:0] next_state; // New register for next state logic

    // Step 3: State transition logic in an always block
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= s0;          // Reset state to initial state
            data_out <= 0;        // Reset output to 0
        end else begin
            state <= next_state;  // Update state to next state
        end
    end

    // Step 4: Next state and output logic
    always @(*) begin
        // Default assignments
        next_state = state;
        data_out = 0;  // Default output is 0

        case (state)
            s0: begin
                if (data_in == 0)
                    next_state = s1; // Transition to s1 on detecting '0'
                else
                    next_state = s0; // Remain in s0
            end

            s1: begin
                if (data_in == 1)
                    next_state = s2; // Transition to s2 on detecting '1'
                else
                    next_state = s1; // Remain in s1
            end

            s2: begin
                if (data_in == 0)
                    next_state = s3; // Transition to s3 on detecting '0'
                else
                    next_state = s0; // Reset to s0 if `data_in` wasn't 0
            end

            s3: begin
                next_state = s0;     // Reset to s0 after pulse detection
                data_out = 1;        // Set output to 1 during this transition
            end

            default: begin
                next_state = s0;     // Default state reset
            end
        endcase
    end

endmodule