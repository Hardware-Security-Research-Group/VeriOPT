module TopModule(
    input [7:0] in,  // Step 1: Declare the input port in as an 8-bit signal
    output [7:0] out  // Step 1: Declare the output port out as an 8-bit signal
);

// Step 2: Implement the bit reversal logic
// Use a concatenation operator to reverse the bits of the input port in
// Step 3: Write the Verilog code for the bit reversal logic
// Step 4: Assign the reversed bits to the output port
assign out = {in[7], in[6], in[5], in[4], in[3], in[2], in[1], in[0]};  // Step 2, 3, and 4: Implement, write, and assign the bit reversal logic

endmodule