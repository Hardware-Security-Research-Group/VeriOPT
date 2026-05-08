// Linear Feedback Shift Register (LFSR) for Stream Cipher Primitives
// Module: lfsr_stream_cipher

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
    // Fix: Ensure correct initialization of state with seed value on reset
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= seed; // Initialize state with seed on reset
        end else if (enable) begin
            // Step 4: LFSR Operation
            // Shift the state register to the right and compute the new bit using XOR logic
            state <= {feedback_bit(state), state[N-1:1]}; // Correctly insert feedback bit at MSB
        end
    end

    // Function to compute the feedback bit based on the feedback polynomial
    // Fix: Correctly compute feedback using XOR logic with polynomial taps
    function feedback_bit;
        input [N-1:0] current_state;
        integer i;
        reg feedback;
        begin
            feedback = current_state[N-1]; // Initialize feedback with the MSB of state
            for (i = N-2; i >= 0; i = i - 1) begin
                if (LFSR_POLY[i]) begin
                    feedback = feedback ^ current_state[i]; // XOR with taps defined in LFSR_POLY
                end
            end
            feedback_bit = feedback; // Output the computed feedback bit
        end
    endfunction

    // Step 5: Output Generation
    // Fix: Ensure lfsr_out is updated with the LSB of the new state
    always @(posedge clk) begin
        lfsr_out <= state[0]; // Set output to LSB of state
    end

endmodule