`timescale 1ns/1ns

module pulse_detect (
    input clk,          // Clock signal
    input rst_n,        // Reset signal (active low)
    input data_in,      // One-bit input signal
    output reg data_out // Output signal indicating the presence of pulses
);

// Declare state parameters
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // State when data_in is 0
parameter s2 = 2'b10; // State when data_in transitions from 0 to 1
parameter s3 = 2'b11; // State when data_in transitions from 1 to 0 (pulse detected)

// Declare state register
reg [1:0] state; // Register to keep track of the current state

// State transition logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Condition
    if (!rst_n) begin
        state <= s0;   // Set state to initial state s0
        data_out <= 0; // Set data_out to 0, indicating no pulse
    end else begin
        // Step 5: State Transition and Output Logic
        case (state)
            s0: begin
                data_out <= 0; // No pulse detected
                if (data_in == 0)
                    state <= s1; // Transition to state s1
                else
                    state <= s0; // Remain in state s0
            end
            s1: begin
                data_out <= 0; // No pulse detected
                if (data_in == 1)
                    state <= s2; // Transition to state s2
                else
                    state <= s1; // Remain in state s1
            end
            s2: begin
                if (data_in == 0) begin
                    data_out <= 1;  // Fix: Pulse detected, set data_out to 1
                    state <= s0;    // Transition back to state s0
                end else begin
                    data_out <= 0;  // No pulse detected
                    state <= s2;    // Remain in state s2
                end
            end
            s3: begin
                data_out <= 0; // No pulse detected
                state <= s0;   // Transition back to state s0
            end
        endcase
    end
end

endmodule