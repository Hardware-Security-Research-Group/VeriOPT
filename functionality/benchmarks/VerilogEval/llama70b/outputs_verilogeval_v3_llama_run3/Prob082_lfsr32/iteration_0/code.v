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
wire [31:0] next_q; // Wire to hold the next state of the shift register

// Step 4: Implement the LFSR logic
always @ (posedge clk) begin
    // Step 4a: Shift the bits of the shift register to the right
    // Step 4b: XOR the bits at the tap positions with the LSB output bit (q[0])
    if (reset) begin
        // Step 2: Reset the output q to 32'h1 when the reset signal is active high
        q_reg <= 32'h1;
    end else begin
        // Step 4c: Implement the XOR gates to produce the next state
        next_q[31] <= q_reg[30] ^ q_reg[0]; // Tap at bit position 32
        next_q[30:23] <= q_reg[29:22]; // No tap in this range
        next_q[22] <= q_reg[21] ^ q_reg[0]; // Tap at bit position 22
        next_q[21:3] <= q_reg[20:2]; // No tap in this range
        next_q[2] <= q_reg[1] ^ q_reg[0]; // Tap at bit position 2
        next_q[1] <= q_reg[0] ^ q_reg[0]; // Tap at bit position 1
        next_q[0] <= q_reg[31]; // Shift the MSB to the LSB
        q_reg <= next_q;
    end
end

endmodule