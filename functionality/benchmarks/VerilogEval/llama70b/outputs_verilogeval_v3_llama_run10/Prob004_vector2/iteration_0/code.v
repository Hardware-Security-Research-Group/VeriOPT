// Step 1: Define the module interface
module TopModule(
    input [31:0] in,  // input port in as a 32-bit vector
    output [31:0] out // output port out as a 32-bit vector
);

// Step 2: Understand the byte reversal requirement
// No code required for this step, just a note that we need to reverse the byte order

// Step 3: Determine the byte reversal logic
// No code required for this step, just a note that we need to break down the input vector into bytes

// Step 4: Implement the byte reversal logic
// Use Verilog's bit-slicing and concatenation operators to assign the reversed bytes to the output vector out
assign out = {in[7:0], in[15:8], in[23:16], in[31:24]};  // Step 4: Assign the reversed bytes to the output vector out

endmodule