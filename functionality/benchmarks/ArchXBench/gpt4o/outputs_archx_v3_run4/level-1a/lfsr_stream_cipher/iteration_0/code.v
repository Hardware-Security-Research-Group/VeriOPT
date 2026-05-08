// Linear Feedback Shift Register (LFSR) for Stream Cipher Primitives
// Module: lfsr_stream_cipher

// Top-level module for LFSR
module lfsr_stream_cipher #(
    parameter N = 8, // Width of the LFSR
    parameter LFSR_POLY = 8'b10001110 // Feedback polynomial
)(
    input clk, // Clock signal
    input rst, // Reset signal
    input [N-1:0] seed, // Seed value for initialization
    input enable, // Enable signal for LFSR operation
    output reg lfsr_out, // Output bit of the LFSR
    output reg [N-1:0] state // Current state of the LFSR
);

    // Step 3: Register Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // On reset, initialize state with seed value
            state <= seed;
        end else if (enable) begin
            // Step 4: LFSR Operation
            // Shift the state register to the right
            // Compute the new bit using XOR logic with feedback polynomial
            state <= {state[N-2:0], feedback_bit()};
        end
    end

    // Function to compute the feedback bit based on the feedback polynomial
    function feedback_bit;
        integer i;
        reg feedback;
        begin
            feedback = state[N-1]; // Initialize feedback with the MSB of state
            for (i = N-2; i >= 0; i = i - 1) begin
                if (LFSR_POLY[i]) begin
                    feedback = feedback ^ state[i]; // XOR with taps defined in LFSR_POLY
                end
            end
            feedback_bit = feedback;
        end
    endfunction

    // Step 5: Output Generation
    // Update lfsr_out with the value of the least significant bit of the state
    always @(posedge clk) begin
        lfsr_out <= state[0];
    end

endmodule