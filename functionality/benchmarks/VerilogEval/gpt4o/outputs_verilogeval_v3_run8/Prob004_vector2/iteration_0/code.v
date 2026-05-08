module TopModule(
    input [31:0] in,   // Step 1: Declare the module with a 32-bit input
    output [31:0] out  // Step 1: Declare the module with a 32-bit output
);

// Step 3: Assign reversed bytes to output
assign out[31:24] = in[7:0];    // Reverse byte 0 to byte 3
assign out[23:16] = in[15:8];   // Reverse byte 1 to byte 2
assign out[15:8] = in[23:16];   // Reverse byte 2 to byte 1
assign out[7:0] = in[31:24];    // Reverse byte 3 to byte 0

endmodule