`timescale 1ns/1ns

// Step 1: Declare the module pulse_detect with the specified input and output ports
module pulse_detect (
    input clk,           // Clock signal
    input rst_n,         // Reset signal (active low)
    input data_in,       // One-bit input signal
    output reg data_out  // Output signal indicating the presence of pulses
);

// Step 2: Declare parameters for state encoding
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // State after detecting first '0'
parameter s2 = 2'b10; // State after detecting '0' to '1' transition
parameter s3 = 2'b11; // State after detecting '1' to '0' transition

// Step 2: Declare registers for state management
reg [1:0] state, next_state;

// Step 3: Create an always block for sequential logic, sensitive to clock and reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3a: On reset, set state to initial state and reset data_out
        state <= s0;
        data_out <= 1'b0; // Fix: Reset data_out on reset
    end else begin
        // Step 5: Update state to the next state
        state <= next_state;
        // Ensure data_out is only asserted at the correct time
        if (state == s3) 
            data_out <= 1'b1; // Assert data_out at the end of a pulse
        else
            data_out <= 1'b0; // Reset data_out otherwise
    end
end

// Step 4: Implement the state transition logic
always @(*) begin
    // Default next state
    next_state = state;

    case (state)
        s0: begin
            // Step 4b: Transition from s0 to s1 if data_in is 0
            if (data_in == 1'b0)
                next_state = s1;
        end

        s1: begin
            // Step 4c: Transition from s1 to s2 if data_in is 1
            if (data_in == 1'b1)
                next_state = s2;
            else
                next_state = s1; // Fix: Remain in s1 if data_in remains 0
        end

        s2: begin
            // Step 4d: Transition from s2 to s3 if data_in is 0
            if (data_in == 1'b0)
                next_state = s3;
            else
                next_state = s2; // Fix: Remain in s2 if data_in remains 1
        end

        s3: begin
            // Step 4e: Transition from s3 to s0
            next_state = s0;
        end
    endcase
end

endmodule