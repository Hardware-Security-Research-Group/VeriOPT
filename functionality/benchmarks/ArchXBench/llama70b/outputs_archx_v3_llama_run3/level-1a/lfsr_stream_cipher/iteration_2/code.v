// Define the LFSR Module (Step 1)
module lfsr_stream_cipher #(
    parameter N = 8,
    parameter LFSR_POLY = 8'b10001110
)(
    input clk,
    input rst,
    input [N-1:0] seed,
    input enable,
    output reg lfsr_out,
    output reg [N-1:0] state
);

// Initialize the LFSR Register (Step 2)
reg [N-1:0] state_reg; // Register to store the current state of the LFSR
always @(posedge clk or negedge rst) begin
    // Initialize the state register with the seed value on reset (Step 2.1)
    if (!rst) begin
        // Check if the seed value is non-zero to avoid lockup (Fix: check for non-zero seed)
        if (seed != 0) begin
            state_reg <= seed;
        end else begin
            // If seed is zero, set state_reg to a default non-zero value (Fix: set default non-zero state)
            state_reg <= 1;
        end
    end else if (enable) begin
        // Update the state register only when the enable signal is high (Fix: update state when enable is high)
        // Compute the new state by shifting and inserting feedback at MSB (Step 3)
        bit feedback;
        for (int i = 0; i < N; i = i + 1) begin
            if (LFSR_POLY[i])
                feedback = feedback ^ state_reg[i];
        end
        state_reg <= {feedback, state_reg[N-1:1]};
    end else begin
        // When enable is low, the state register should remain unchanged (Fix: keep state unchanged when enable is low)
        state_reg <= state_reg;
    end
end

// Generate the Pseudorandom Output (Step 5)
assign lfsr_out = state_reg[0]; // Assign the LSB of the new state to the lfsr_out output
assign state = state_reg; // Assign the state register to the state output

// Optimize the Logic (Step 6)
// No additional optimization needed for this implementation

// Verify the Design (Step 7)
// No verification logic needed for this implementation

endmodule