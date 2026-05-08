module TopModule(
    input [31:0] in,  // 32-bit input port
    output [31:0] out // 32-bit output port
);

// Step 1: Declare the module with the specified input and output ports
// The module is named 'TopModule' as required

// Step 2: Implement the byte reversal logic using continuous assignment
// Reverse the order of bytes in the input 'in' and assign to 'out'
assign out[31:24] = in[7:0];   // Assign the least significant byte of 'in' to the most significant byte of 'out'
assign out[23:16] = in[15:8];  // Assign the second least significant byte of 'in' to the second most significant byte of 'out'
assign out[15:8]  = in[23:16]; // Assign the second most significant byte of 'in' to the second least significant byte of 'out'
assign out[7:0]   = in[31:24]; // Assign the most significant byte of 'in' to the least significant byte of 'out'

// Step 3: Ensure the module is properly ended

endmodule