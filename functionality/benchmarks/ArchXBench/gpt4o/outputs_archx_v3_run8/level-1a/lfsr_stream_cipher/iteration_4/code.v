// Linear Feedback Shift Register (LFSR) for Stream Cipher Primitives

// Module declaration for the LFSR
module lfsr_stream_cipher #(
    parameter N = 8, // Width of the LFSR
    parameter LFSR_POLY = 8'b10001110 // Primitive feedback polynomial
)(
    input clk, // Clock signal
    input rst, // Reset signal
    input [N-1:0] seed, // Seed value for initialization
    input enable, // Enable signal for LFSR operation
    output reg lfsr_out, // Current output bit of the LFSR
    output reg [N-1:0] state // Current state of the LFSR
);

    // Wire to calculate the feedback bit
    wire feedback_bit;

    // Fix: Correct Feedback Bit Calculation
    // Calculate the feedback bit using the XOR of selected taps
    assign feedback_bit = ^(state & LFSR_POLY);

    // Fix: Ensure Seed Initialization and Output Assignment
    // On reset, initialize the LFSR with the seed value
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= seed; // Initialize state with seed on reset
            lfsr_out <= seed[0]; // Initialize output with LSB of seed
        end
        else if (enable) begin
            // Fix: Shift and Feedback Integration
            // Perform the shift and integrate feedback bit when enabled
            state <= {feedback_bit, state[N-1:1]}; // Shift and insert feedback bit

            // Fix: Update Output after State Transition
            // Assign output based on the new state after shift
            lfsr_out <= {feedback_bit, state[N-1:1]}[0]; // Output the LSB of new state
        end
    end

endmodule