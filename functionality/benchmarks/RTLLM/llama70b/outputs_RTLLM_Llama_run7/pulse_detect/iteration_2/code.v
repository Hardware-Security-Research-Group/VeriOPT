`timescale 1ns/1ns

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

// Declare a register state to keep track of the current state
reg [1:0] state; // Current state
reg [1:0] next_state; // Next state

// Implement the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0
    if (!rst_n) begin
        state <= s0; // Set the state to the initial state
        data_out <= 0; // Set the data_out output to 0
    end else begin
        // Continue the detection process for the remaining states
        case (state)
            s0: begin
                // Continue the detection process for the remaining states
                if (data_in == 1'b0) begin
                    next_state <= s0; // Stay in state s0 // Fix: Changed to stay in s0 when data_in is 0
                    data_out <= 1'b0; // Set data_out to 0
                end else if (data_in == 1'b1) begin
                    next_state <= s1; // Transition to state s1 // Fix: Transition to s1 when data_in is 1
                    data_out <= 1'b0; // Set data_out to 0
                end 
            end
            s1: begin
                // Continue the detection process for the remaining states
                if (data_in == 1'b0) begin
                    next_state <= s2; // Transition to state s2 // Fix: Transition to s2 when data_in is 0
                    data_out <= 1'b0; // Set data_out to 0
                end else if (data_in == 1'b1) begin
                    next_state <= s1; // Stay in state s1 // Fix: Stay in s1 when data_in is 1
                    data_out <= 1'b0; // Set data_out to 0
                end 
            end
            s2: begin
                // Continue the detection process for the remaining states
                if (data_in == 1'b0) begin
                    next_state <= s3; // Transition to state s3 // Fix: Transition to s3 when data_in is 0
                    data_out <= 1'b1; // Set data_out to 1 (end of a pulse) // Fix: Set data_out to 1 when transitioning to s3
                end else if (data_in == 1'b1) begin
                    next_state <= s1; // Transition to state s1 // Fix: Transition to s1 when data_in is 1
                    data_out <= 1'b0; // Set data_out to 0
                end 
            end
            s3: begin
                // Continue the detection process for the remaining states
                if (data_in == 1'b0) begin
                    next_state <= s0; // Transition to state s0 // Fix: Transition to s0 when data_in is 0
                    data_out <= 1'b0; // Set data_out to 0
                end else if (data_in == 1'b1) begin
                    next_state <= s1; // Transition to state s1 // Fix: Transition to s1 when data_in is 1
                    data_out <= 1'b0; // Set data_out to 0
                end 
            end
        endcase
        // Update the state // Fix: Added this line to update the state
        state <= next_state;
    end
end

endmodule