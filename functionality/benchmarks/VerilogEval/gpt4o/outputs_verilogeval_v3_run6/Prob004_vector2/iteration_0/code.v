module TopModule (
    input  [31:0] in,  // 32-bit input vector
    output [31:0] out  // 32-bit output vector
);

// Step 1: Declare the module with input and output ports
// The input 'in' is a 32-bit vector
// The output 'out' is a 32-bit vector

// Step 2: Use an assign statement to reorder the bytes
// Reversing the byte order of the input to produce the output
assign out[31:24] = in[7:0];    // Reverse byte order: Assign lowest byte of input to highest byte of output
assign out[23:16] = in[15:8];   // Assign second lowest byte of input to second highest byte of output
assign out[15:8]  = in[23:16];  // Assign second highest byte of input to second lowest byte of output
assign out[7:0]   = in[31:24];  // Assign highest byte of input to lowest byte of output

// This completes the byte reordering as specified in the planner's steps
endmodule