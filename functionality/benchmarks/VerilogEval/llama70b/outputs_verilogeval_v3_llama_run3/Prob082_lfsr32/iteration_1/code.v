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
// Fix: Changed wire to reg to allow assignments in the always block
// This change allows us to assign values to next_q in the always block
reg [31:0] next_q; // Change wire to reg

// Step 4: Implement the LFSR logic
always @ (posedge clk) begin
    // Check the reset condition
    // Fix: Changed the reset condition to check for active high reset
    // This change ensures that the reset is active high
    if (reset) begin
        // Step 2: Reset the output q to 32'h1 when the reset signal is active high
        // This reset is synchronous with the positive edge of the clock
        q_reg <= 32'h1;
    end else begin
        // Step 4a: Shift the bits of the shift register to the right
        // Step 4b: XOR the bits at the tap positions with the LSB output bit (q[0])
        // Tap at bit position 32
        next_q[31] <= q_reg[30] ^ q_reg[0];
        // No tap in this range
        // Fix: Updated the range to avoid assigning to the bits that are already handled by the taps
        // This change ensures that we are not overwriting the tap values
        next_q[30:22] <= q_reg[29:21];
        // Tap at bit position 22
        next_q[22] <= q_reg[21] ^ q_reg[0];
        // No tap in this range
        // Fix: Updated the range to avoid assigning to the bits that are already handled by the taps
        // This change ensures that we are not overwriting the tap values
        next_q[21:2] <= q_reg[20:1];
        // Tap at bit position 2
        next_q[2] <= q_reg[1] ^ q_reg[0];
        // Tap at bit position 1
        next_q[1] <= q_reg[0] ^ q_reg[0];
        // Shift the MSB to the LSB
        next_q[0] <= q_reg[31];
        q_reg <= next_q;
    end
end

endmodule