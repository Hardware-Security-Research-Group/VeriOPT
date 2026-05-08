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

    // Feedback bit calculation
    wire feedback_bit;

    // Fix: Correctly calculate the feedback bit using the feedback polynomial
    assign feedback_bit = ^(state & LFSR_POLY); // XOR the bits specified by LFSR_POLY

    // Reset Logic and LFSR Operation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Load the seed into the state on reset
            state <= seed;
            // Fix: Initialize lfsr_out with the LSB of the seed
            lfsr_out <= seed[0];
        end else if (enable) begin
            // Fix: Shift the state right and insert the feedback bit at the MSB
            state <= {feedback_bit, state[N-1:1]};
            // Fix: Update lfsr_out with the correct bit of the shifted state
            lfsr_out <= state[N-1]; // Adjusted to use the MSB if required by design
        end
    end

endmodule