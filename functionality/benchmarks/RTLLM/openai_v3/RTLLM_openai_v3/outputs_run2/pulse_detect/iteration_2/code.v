`timescale 1ns/1ns

// Module declaration: pulse_detect
module pulse_detect (
    input clk,           // Clock signal
    input rst_n,         // Active low reset signal
    input data_in,       // One-bit input signal
    output reg data_out  // Output signal indicating the presence of pulses
);

    // State parameters for state machine
    parameter s0 = 2'b00; // Initial state, waiting for rising edge
    parameter s1 = 2'b01; // State when rising edge (0->1) is detected
    parameter s2 = 2'b10; // State when falling edge (1->0) is detected, pulse complete

    // State register to track current state
    reg [1:0] state;

    // State transition and output logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Fix: Reset condition - set state to initial and data_out to 0
            state <= s0;
            data_out <= 0;
        end else begin
            case (state)
                s0: begin
                    // State s0: Waiting for rising edge (0->1)
                    data_out <= 0;  // Fix: Ensure data_out is reset in s0
                    if (data_in == 1)
                        state <= s1; // Transition to next state on rising edge
                end
                s1: begin
                    // State s1: Rising edge detected, wait for falling edge (1->0)
                    data_out <= 0;  // Fix: Ensure data_out is reset in s1
                    if (data_in == 0)
                        state <= s2; // Transition to next state on falling edge
                end
                s2: begin
                    // State s2: Falling edge detected, pulse complete
                    data_out <= 1; // Fix: Set data_out to 1 to indicate pulse
                    state <= s0;   // Fix: Return to initial state for next detection cycle
                end
                default: begin
                    // Default case to handle unexpected states
                    state <= s0;
                    data_out <= 0;
                end
            endcase
        end
    end

endmodule