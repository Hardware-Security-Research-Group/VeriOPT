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

    // Step 2: State Initialization
    // On reset, initialize the state with the seed value
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Ensure the seed is non-zero to avoid lockup
            if (seed != 0)
                state <= seed;
            else
                state <= {N{1'b1}}; // Default non-zero value if seed is zero
        end
        else if (enable) begin
            // Step 3: Feedback Bit Calculation
            // Calculate feedback bit based on the feedback polynomial
            reg feedback_bit;
            feedback_bit = ^(state & LFSR_POLY);
            
            // Step 4: LFSR Operation
            // Shift the state left, insert feedback bit at LSB
            state <= {state[N-2:0], feedback_bit};
            
            // Update lfsr_out with the MSB of the current state
            lfsr_out <= state[N-1];
        end
    end

    // Step 5: Output Assignment
    // State is already assigned to the output state through the always block

endmodule