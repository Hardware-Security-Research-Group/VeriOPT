// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    // Declare the input port in as a 32-bit vector
    input [31:0] in,
    // Declare the output port out as a 32-bit vector
    output [31:0] out
);

// Step 2: Understand the byte order reversal
// No code is required for this step, just a conceptual understanding

// Step 3: Implement the byte order reversal logic
// Use bit manipulation techniques to extract each byte from the input vector in
// Use concatenation to rearrange the bytes in the reversed order
// Assign the reversed byte order to the output port out
assign out = {in[23:16], in[15:8], in[7:0], in[31:24]};
// This line of code explicitly reverses the byte order of the input vector in

endmodule