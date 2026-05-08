// Step 1: Declare the module name as TopModule with the specified input and output ports.
module TopModule(
    input  clk,
    input  reset,
    output [4:0] q
);

// Step 2: Declare the parameters for the Galois LFSR, including the number of bits (n) and the tap positions (tap1 and tap2).
parameter n = 5;
parameter tap1 = 4; // Note: Verilog uses 0-based indexing, so tap1 is at index 4
parameter tap2 = 2; // Note: Verilog uses 0-based indexing, so tap2 is at index 2

// Step 3: Initialize the n parameter to 5, tap1 to 4, and tap2 to 2.
// No code needed for this step, as the parameters are already declared.

// Step 4: Declare an internal signal q_reg to store the current state of the LFSR.
reg [n-1:0] q_reg;

// Step 5: Declare an internal signal q_next to store the next state of the LFSR.
reg [n-1:0] q_next;

// Step 6: Implement the reset logic to reset the LFSR output to 1 when the reset signal is high.
// Step 7: Use an always block to detect the positive edge of the reset signal and reset the q_reg signal to 1.
always @(posedge reset or posedge clk) begin
    if (!reset) begin
        // Step 6 and 7: Reset q_reg to 1 when reset is high
        q_reg <= 5'b10000; // 1 followed by four zeros
    end else begin
        // Step 8: Implement the Galois LFSR logic using the q_reg signal and the tap positions
        // Step 9: Use an XOR gate to combine the bits at the tap positions with the LSB output bit (q_reg[0]) to produce the next value for each bit position
        q_next[4] <= q_reg[3]; // Shift right
        q_next[3] <= q_reg[2] ^ q_reg[0]; // Tap at position 3
        q_next[2] <= q_reg[1]; // Shift right
        q_next[1] <= q_reg[0]; // Shift right
        q_next[0] <= q_reg[4] ^ q_reg[2]; // Tap at position 5 (note: q_reg[4] is the MSB)

        // Step 10: Shift the bits to the right to produce the next state of the LFSR
        q_reg <= q_next;
    end
end

// Step 11: Assign the q_next signal to the q output port
// No code needed for this step, as q_reg is already being assigned to q_next

// Step 12: Use an always block to detect the positive edge of the clk signal and update the q_reg signal with the q_next signal
// Already implemented in the always block above

// Step 13: Implement the tap logic to XOR the bits at the tap positions with the LSB output bit (q_reg[0])
// Already implemented in the always block above

// Step 14: Use the tap logic to produce the next value for each bit position
// Already implemented in the always block above

// Assign the q_reg signal to the q output port
assign q = q_reg;

endmodule