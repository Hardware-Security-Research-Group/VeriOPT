module lfsr_stream_cipher #(
    parameter N = 8,                                 // Parameter for LFSR width
    parameter LFSR_POLY = 8'b10001110                // Parameter for feedback polynomial
)(
    input clk,                                       // Clock signal
    input rst,                                       // Reset signal (active high)
    input [N-1:0] seed,                              // Seed value for initialization
    input enable,                                    // Enable signal for LFSR operation
    output reg lfsr_out,                             // Output bit of the LFSR
    output reg [N-1:0] state                         // Current state of the LFSR
);

    wire feedback_bit;                               // Wire for the feedback bit

    // Fix: Feedback Bit Calculation
    // Calculate feedback bit using XOR of state bits as specified by LFSR_POLY
    assign feedback_bit = ^(state & LFSR_POLY);

    // Fix: Reset Logic and LFSR Update Logic
    always @(posedge clk) begin
        if (rst) begin
            state <= seed;                           // Initialize state with seed on reset
        end else if (enable) begin
            state <= {feedback_bit, state[N-1:1]};   // Shift state and insert feedback bit at MSB
        end
    end

    // Fix: Assign Output
    // Output the LSB of the state as the LFSR output
    always @(*) begin
        lfsr_out = state[0];
    end

endmodule