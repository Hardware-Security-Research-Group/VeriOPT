`timescale 1ns/1ns

module pulse_detect (
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Define State Parameters
// s0: Initial state or waiting for the start of a pulse
// s1: Detected the first '0'
// s2: Detected '01'
// s3: Detected '010' (complete pulse)
parameter s0 = 2'b00;
parameter s1 = 2'b01;
parameter s2 = 2'b10;
parameter s3 = 2'b11;

// Step 3: Declare State Register
// Register to keep track of the current state
reg [1:0] state;

// Step 4: State Transition Logic
// Always block sensitive to the positive edge of clk and negative edge of rst_n
// Implements the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Reset Condition
    // If rst_n is 0, set state to s0 and data_out to 0
    if (!rst_n) begin
        state <= s0;
        data_out <= 0;
    end else begin
        // Step 4b: State Transitions
        case (state)
            s0: begin
                // From s0, transition to s1 if data_in is 0
                if (data_in == 0)
                    state <= s1;
                // Step 5: Output Logic
                // Set data_out to 0
                data_out <= 0;
            end
            s1: begin
                // From s1, transition to s2 if data_in is 1
                if (data_in == 1)
                    state <= s2;
                else
                    // Stay in s1 if still '0'
                    state <= s1;
                // Set data_out to 0
                data_out <= 0;
            end
            s2: begin
                // From s2, transition to s3 if data_in is 0
                if (data_in == 0)
                    state <= s3;
                else
                    // Reset to s0 if pattern breaks
                    state <= s0;
                // Set data_out to 0
                data_out <= 0;
            end
            s3: begin
                // Step 5: Output Logic
                // In state s3, set data_out to 1 to indicate the end of a pulse
                state <= s0;
                data_out <= 1;
            end
            default: begin
                // Default case, reset to initial state
                state <= s0;
                data_out <= 0;
            end
        endcase
    end
end

endmodule