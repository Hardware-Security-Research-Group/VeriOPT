`timescale 1ns/1ns

module pulse_detect (
    input clk,            // Clock signal
    input rst_n,          // Reset signal (active low)
    input data_in,        // One-bit input signal
    output reg data_out   // Output signal indicating the presence of pulses
);

    // State Parameters
    parameter s0 = 2'b00; // Initial state, expecting the first '0'
    parameter s1 = 2'b01; // Detected the first '0', expecting '1'
    parameter s2 = 2'b10; // Detected '01', expecting '0' to complete the pulse
    parameter s3 = 2'b11; // Detected '010', indicating a complete pulse

    // State Register
    reg [1:0] state;      // Register to keep track of the current state

    // Pulse Detection Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Fix 1: Reset Condition
            state <= s0;          // Set state to initial state s0
            data_out <= 1'b0;     // Set data_out to 0, indicating no pulse
        end else begin
            // State Transitions
            case (state)
                s0: begin
                    // Expecting the first '0'
                    if (data_in == 1'b0)
                        state <= s1; // Transition to state s1
                end
                s1: begin
                    // Detected the first '0', expecting '1'
                    if (data_in == 1'b1)
                        state <= s2; // Transition to state s2
                end
                s2: begin
                    // Detected '01', expecting '0' to complete the pulse
                    if (data_in == 1'b0) begin
                        state <= s3; // Fix 2: Transition to state s3
                        data_out <= 1'b1; // Fix 3: Set data_out to 1
                    end else
                        state <= s0; // Go back to state s0 if pattern breaks
                end
                s3: begin
                    // Fix 4: Hold data_out high for one full cycle
                    data_out <= 1'b0; // Reset data_out to 0
                    state <= s0;      // Return to state s0
                end
                default: begin
                    state <= s0; // Default to initial state
                end
            endcase
        end
    end

endmodule