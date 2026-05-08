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

    // Step 2: Declare state register to keep track of the current state
    reg [1:0] state;
    reg pulse_detected; // New register to ensure data_out is stable for one cycle

    // Step 3: State machine logic in an always block
    always @(posedge clk or negedge rst_n) begin
        // Step 5: Reset logic
        if (!rst_n) begin
            state <= s0;          // Reset state to initial state
            data_out <= 0;        // Reset output to 0
            pulse_detected <= 0;  // Reset pulse detection flag
        end else begin
            // Step 6: State transitions and output logic
            case (state)
                s0: begin
                    if (data_in == 0)
                        state <= s1; // Transition to s1 on detecting '0'
                    else
                        state <= s0; // Remain in s0
                    pulse_detected <= 0; // Reset pulse detection flag
                end

                s1: begin
                    if (data_in == 1)
                        state <= s2; // Transition to s2 on detecting '1'
                    else
                        state <= s1; // Remain in s1
                    pulse_detected <= 0; // Reset pulse detection flag
                end

                s2: begin
                    if (data_in == 0)
                        state <= s3; // Transition to s3 on detecting '0'
                    else
                        state <= s0; // Reset to s0 if `data_in` wasn't 0
                    pulse_detected <= 0; // Reset pulse detection flag
                end

                s3: begin
                    state <= s0;     // Fix: Reset to s0 after pulse detection
                    pulse_detected <= 1; // Set flag for pulse detection
                end

                default: begin
                    state <= s0;     // Default state reset
                    pulse_detected <= 0; // Reset pulse detection flag
                end
            endcase

            // Output logic: Set data_out based on pulse detection flag
            data_out <= pulse_detected;
        end
    end

endmodule