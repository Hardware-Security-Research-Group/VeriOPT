// Step 1: Module Declaration
module lfsr_stream_cipher #(
    parameter N = 8, // Width of the LFSR
    parameter LFSR_POLY = 8'b10001110 // Feedback polynomial
)(
    input clk, // Clock signal
    input rst, // Reset signal
    input [N-1:0] seed, // Seed value for initialization
    input enable, // Enable signal
    output reg lfsr_out, // Current output bit
    output reg [N-1:0] state // Current state of the LFSR
);

    // Step 2: Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 2b: On reset, initialize the state with the seed value
            state <= seed;
            // Step 2c: Initialize lfsr_out with a known state, e.g., LSB of seed
            lfsr_out <= seed[0];
        end else if (enable) begin
            // Step 3: LFSR Operation
            // Step 3a: Compute the feedback bit using XOR based on LFSR_POLY
            reg feedback_bit;
            feedback_bit = ^(state & LFSR_POLY);

            // Step 3b: Shift the state left by one bit
            state <= {state[N-2:0], feedback_bit};

            // Step 4: Output Logic
            // Step 4a: Assign lfsr_out to be the MSB of the state
            lfsr_out <= state[N-1];
        end
    end

    // Step 4b: Ensure the updated state is available for debugging or further processing
    // The state is already updated in the always block above
endmodule