// Step 1: Define the LFSR Parameters and Signals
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

// Step 2: Implement the LFSR Register
reg [N-1:0] lfsr_reg; // Register to store the LFSR state
always @(posedge clk or negedge rst) begin
    // Step 3: Initialize the register with the provided seed value on reset
    if (!rst) begin
        lfsr_reg <= seed;
    end 
    // Step 4: Shift the register contents and compute the new bit on each clock cycle (when enabled)
    else if (enable) begin
        // Step 5: Compute the new bit using XOR logic based on the feedback polynomial
        lfsr_reg <= {lfsr_reg[N-2:0], lfsr_reg[N-1] ^ (lfsr_reg[N-2] & LFSR_POLY[0]) ^ (lfsr_reg[N-3] & LFSR_POLY[1]) ^ (lfsr_reg[N-4] & LFSR_POLY[2]) ^ (lfsr_reg[N-5] & LFSR_POLY[3]) ^ (lfsr_reg[N-6] & LFSR_POLY[4]) ^ (lfsr_reg[N-7] & LFSR_POLY[5])};
    end
end

// Step 6: Implement the Output Signals
assign lfsr_out = lfsr_reg[N-1]; // Assign the current output bit to lfsr_out
assign state = lfsr_reg; // Assign the current state of the register to state

// Step 7: Optimize the Logic (already implemented in the above code)
// No additional code needed for optimization

// Step 8: Parameterize the Design (already implemented in the module definition)
// No additional code needed for parameterization

endmodule