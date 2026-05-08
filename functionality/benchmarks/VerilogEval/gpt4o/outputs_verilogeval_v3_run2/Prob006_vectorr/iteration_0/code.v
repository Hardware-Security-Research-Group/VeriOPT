module TopModule(
    input  [7:0] in,   // Step 1: Declare the input port 'in' with 8 bits.
    output [7:0] out   // Step 1: Declare the output port 'out' with 8 bits.
);

// Step 2: Bit Reversal Logic
// Implement the bit reversal by assigning the reversed indices of 'in' to 'out'.
// Step 3: Continuous Assignment
assign out = {in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]};

endmodule