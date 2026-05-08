module lfsr_stream_cipher #(
    parameter N = 8,              // Width of the LFSR
    parameter LFSR_POLY = 8'b10001110 // Feedback polynomial for the LFSR
)(
    input clk,                    // Clock signal for synchronous operation
    input rst,                    // Reset signal to initialize the LFSR
    input [N-1:0] seed,           // Seed value to initialize the register
    input enable,                 // Control signal to start or pause the LFSR operation
    output reg lfsr_out,          // Output bit representing the pseudorandom stream
    output reg [N-1:0] state      // Current state of the register for debugging or further processing
);

    // Declare feedback_bit and loop variable j outside the always block
    reg feedback_bit;
    integer j;

    // Step 2: State Initialization
    // On reset, initialize the state with the seed value
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Ensure the seed is non-zero to avoid lockup
            if (seed != 0)
                state <= seed;
            else
                state <= {N{1'b1}}; // Default non-zero value if seed is zero
            lfsr_out <= seed[0]; // Initialize lfsr_out with LSB of seed
        end
        else if (enable) begin
            // Feedback Bit Calculation
            // Calculate feedback bit by iterating over each bit of state and LFSR_POLY
            feedback_bit = 0;
            for (j = 0; j < N; j = j + 1) begin
                if (LFSR_POLY[j])
                    feedback_bit = feedback_bit ^ state[j];
            end
            
            // LFSR Operation
            // Shift the state right, insert feedback bit at MSB
            state <= {feedback_bit, state[N-1:1]};
            
            // Fix: Ensure lfsr_out is updated with the LSB of the new state
            lfsr_out <= {feedback_bit, state[N-1:1]}[0];
        end
    end

endmodule