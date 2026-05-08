module TopModule(
    input  [31:0] in,
    output [31:0] out
);

// Step 1: Define the module interface
// Module name is TopModule with input port in (32 bits) and output port out (32 bits)

// Step 2: Understand the byte reversal requirement
// The task is to reverse the byte order of a 32-bit vector

// Step 3: Determine the byte extraction and reordering logic
// Extract each byte from the input 32-bit vector in using bit-slicing
// Reorder the extracted bytes in the reversed order (byte 3, byte 2, byte 1, byte 0)

// Step 4: Implement the byte reversal logic
// Use Verilog's bit-slicing operators to extract each byte from the input vector in
// Use concatenation to reorder the extracted bytes in the reversed order
assign out = {in[23:16], in[15:8], in[7:0], in[31:24]}; 
// Step 5: Assign the output
// Assign the reordered bytes to the output port out

endmodule