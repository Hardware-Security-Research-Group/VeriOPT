// Step 1: Define the module and its interface
module TopModule(
    input  clk,
    input  reset,
    output [31:0] q
);

// Step 2: Initialize the output q
reg [31:0] q_reg; // Internal register to hold the output q
assign q = q_reg; // Assign the output q to the internal register

// Step 3: Define the Galois LFSR structure
// Define the taps at bit positions 32, 22, 2, and 1
// Create a 32-bit shift register
// Fix: No need for a separate next_q register, directly update q_reg

// Step 4: Implement the LFSR logic
always @ (posedge clk) begin
    // Check the reset condition
    // Fix: Changed the reset condition to check for active low reset
    if (!reset) begin
        // Step 2: Reset the output q to 32'h1 when the reset signal is active low
        // This reset is synchronous with the positive edge of the clock
        q_reg <= 32'h1;
    end else begin
        // Step 4a: Shift the bits of the shift register to the right
        // Step 4b: XOR the bits at the tap positions with the LSB output bit (q[0])
        // Fix: Directly update q_reg instead of using a separate next_q register
        // Tap at bit position 32
        q_reg[31] <= q_reg[30] ^ q_reg[0];
        // No tap in this range
        q_reg[30:23] <= q_reg[29:22];
        // Tap at bit position 22
        q_reg[22] <= q_reg[21] ^ q_reg[0];
        // No tap in this range
        q_reg[21:3] <= q_reg[20:2];
        // Tap at bit position 2
        q_reg[2] <= q_reg[1] ^ q_reg[0];
        // Tap at bit position 1
        q_reg[1] <= q_reg[0];
        // Shift the MSB to the LSB
        q_reg[0] <= q_reg[31];
    end
end

endmodule