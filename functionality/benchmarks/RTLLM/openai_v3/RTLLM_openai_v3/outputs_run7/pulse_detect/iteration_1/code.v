`timescale 1ns/1ns

// Module declaration for pulse_detect
module pulse_detect (
    input clk,          // Clock signal
    input rst_n,        // Reset signal (active low)
    input data_in,      // One-bit input signal
    output reg data_out // Output signal indicating the presence of pulses
);

// Parameter definitions for state machine states
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // Detected first 0
parameter s2 = 2'b10; // Detected 0-to-1 transition
parameter s3 = 2'b11; // Detected a complete pulse

// Declare a state register to track the current state
reg [1:0] state;

// Implement state transition logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Fix: Reset condition - set state to s0 and data_out to 0
        state <= s0;
        data_out <= 0;
    end else begin
        // State transitions based on current state and data_in
        case (state)
            s0: begin
                if (data_in == 0) begin
                    state <= s1; // Transition to s1 on detecting first 0
                end
                data_out <= 0; // Ensure data_out is 0 in s0
            end

            s1: begin
                if (data_in == 1) begin
                    state <= s2; // Transition to s2 on detecting 0-to-1
                end
                data_out <= 0; // Ensure data_out is 0 in s1
            end

            s2: begin
                if (data_in == 0) begin
                    state <= s3; // Transition to s3 on detecting 1-to-0
                end else begin
                    state <= s0; // Return to s0 if pulse sequence is broken
                end
                data_out <= 0; // Ensure data_out is 0 in s2
            end

            s3: begin
                // Fix: Keep data_out high for a full cycle when a pulse is detected
                data_out <= 1;  // Set data_out to 1 at the end of pulse
                state <= s0;    // Return to s0 after pulse detection in the next cycle
            end
        endcase
    end
end

endmodule