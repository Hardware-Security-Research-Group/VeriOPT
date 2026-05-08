`timescale 1ns/1ps

// Module Declaration
module lfsr_stream_cipher #(
    parameter N = 8,                   // Parameter for the width of the LFSR
    parameter LFSR_POLY = 8'b10001110  // Parameter for the feedback polynomial
)(
    input clk,                         // Clock signal
    input rst,                         // Reset signal
    input [N-1:0] seed,                // Seed input for initializing the LFSR
    input enable,                      // Enable signal for LFSR operation
    output reg lfsr_out,               // Output bit of the LFSR
    output reg [N-1:0] state           // Current state of the LFSR
);

    // Wire for feedback bit computation
    wire feedback_bit;

    // **Fix**: Correct Feedback Computation using XOR of specified taps
    assign feedback_bit = ^(state & LFSR_POLY);

    // Reset Logic: Initialize the state with the seed value
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // **Fix**: Ensure state is set to seed on reset
            state <= seed;
        end else if (enable) begin
            // **Fix**: Correct Shift and Update Logic
            state <= {state[N-2:0], feedback_bit}; // Shift left and insert feedback bit
        end
    end

    // Output Logic: Assign the correct bit of the state to lfsr_out
    always @(*) begin
        // **Fix**: Output the least significant bit (LSB)
        lfsr_out = state[0];
    end

endmodule