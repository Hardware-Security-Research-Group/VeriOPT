`timescale 1ns/1ns

// Step 1: Determine the parameters for the states
// Define the states as parameters
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // State after detecting a 0
parameter s2 = 2'b10; // State after detecting a 1
parameter s3 = 2'b11; // State after detecting a 0 after a 1 (end of a pulse)

module pulse_detect(
    input clk, // Clock signal
    input rst_n, // Reset signal (active low)
    input data_in, // One-bit input signal
    output reg data_out // Output signal indicating the presence of pulses
);

// Step 2: Declare the module pulse_detect with input and output ports
// Done above

// Step 3: Declare a register state to keep track of the current state
reg [1:0] state; // Current state
reg [1:0] next_state; // Next state

// Step 4: Define the states
// Done above

// Step 5: Implement the logic for pulse detection and output generation
// Implement the logic using an always block
always @(posedge clk or negedge rst_n) begin
    // Step 6: In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0
    if (!rst_n) begin
        state <= s0; // Set the state to the initial state
        data_out <= 0; // Set the data_out output to 0
    end else begin
        // Step 7: Continue the detection process for the remaining states
        state <= next_state; // Update the state
        // Step 8 and 9: If the current state satisfies the last state of a "pulse", set data_out to 1, otherwise set data_out to 0
        case (state)
            s0: begin
                // Step 7: Continue the detection process for the remaining states
                if (data_in == 0) begin
                    next_state <= s1; // Transition to state s1
                    data_out <= 0; // Set data_out to 0
                end else begin
                    next_state <= s2; // Transition to state s2
                    data_out <= 0; // Set data_out to 0
                end
            end
            s1: begin
                // Step 7: Continue the detection process for the remaining states
                if (data_in == 0) begin
                    next_state <= s1; // Stay in state s1
                    data_out <= 0; // Set data_out to 0
                end else begin
                    next_state <= s2; // Transition to state s2
                    data_out <= 0; // Set data_out to 0
                end
            end
            s2: begin
                // Step 7: Continue the detection process for the remaining states
                if (data_in == 0) begin
                    next_state <= s3; // Transition to state s3
                    data_out <= 1; // Set data_out to 1 (end of a pulse)
                end else begin
                    next_state <= s2; // Stay in state s2
                    data_out <= 0; // Set data_out to 0
                end
            end
            s3: begin
                // Step 7: Continue the detection process for the remaining states
                if (data_in == 0) begin
                    next_state <= s1; // Transition to state s1
                    data_out <= 0; // Set data_out to 0
                end else begin
                    next_state <= s2; // Transition to state s2
                    data_out <= 0; // Set data_out to 0
                end
            end
        endcase
    end
end

endmodule