module lfsr_stream_cipher #(
    parameter N = 8,
    parameter LFSR_POLY = 8'b10001110  // Example feedback polynomial
)(
    input clk,
    input rst,
    input [N-1:0] seed,
    input enable,
    output reg lfsr_out,
    output reg [N-1:0] state
);

    // Internal wire for feedback calculation
    wire feedback_bit;

    // Step 2: Initialize the State
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Ensure state is loaded with seed on reset
            state <= seed;
        end else if (enable) begin
            // Fix: Correct LFSR Operation: Shift state and insert feedback at MSB
            state <= {feedback_bit, state[N-1:1]};
        end
    end

    // Step 3: Feedback Calculation using XOR logic
    // Fix: Ensure the feedback_bit is calculated using the correct polynomial and state bits
    assign feedback_bit = ^(state & LFSR_POLY);

    // Step 6: Output Assignments
    always @(posedge clk) begin
        if (enable) begin
            // Fix: Correctly assign lfsr_out to reflect the LSB of the state
            lfsr_out <= state[0];
        end
    end

endmodule