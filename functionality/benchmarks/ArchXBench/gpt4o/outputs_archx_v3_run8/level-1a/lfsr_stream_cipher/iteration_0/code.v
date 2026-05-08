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

    // Implementation step 4: Feedback Bit Calculation
    // Calculate the feedback bit using the XOR of selected taps
    assign feedback_bit = ^(state & LFSR_POLY);

    // Implementation step 5: Reset logic
    // On reset, initialize the LFSR with the seed value
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Ensure non-zero seed to prevent lockup
            state <= seed;
        end
        else if (enable) begin
            // Implementation step 6: LFSR Shift Logic
            // Perform the shift operation when enabled
            state <= {state[N-2:0], feedback_bit}; // Shift and insert feedback bit
        end
    end

    // Implementation step 7: Output Assignments
    // Assign the least significant bit of state to lfsr_out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            lfsr_out <= 1'b0;
        end
        else if (enable) begin
            lfsr_out <= state[0]; // Output the current bit
        end
    end

endmodule