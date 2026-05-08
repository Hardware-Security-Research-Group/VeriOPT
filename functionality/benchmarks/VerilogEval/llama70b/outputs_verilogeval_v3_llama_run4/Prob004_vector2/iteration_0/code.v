// Step 1: Define the module interface
module TopModule(
    input  [31:0] in,  // 32-bit input vector
    output [31:0] out  // 32-bit output vector
);

// Step 2: Identify the byte order reversal requirement
// No specific code is needed for this step, just a comment to acknowledge the requirement

// Step 3: Determine the implementation approach
// We will use bit-slicing and concatenation to rearrange the bytes in the desired order
// No specific code is needed for this step, just a comment to acknowledge the approach

// Step 4: Implement the byte order reversal logic
// Use Verilog's bit-slicing and concatenation operators to extract the individual bytes from the input vector
// and assign them to the output vector in reverse order
assign out = {in[7:0], in[15:8], in[23:16], in[31:24]};  // Byte order reversal logic

// Step 5: Write the Verilog code
// The above assign statement implements the required byte order reversal logic

endmodule