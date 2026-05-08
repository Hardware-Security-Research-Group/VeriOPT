module TopModule (
    input  [31:0] in,   // 32-bit input vector
    output [31:0] out   // 32-bit output vector with reversed byte order
);

// Step 2: Internal Logic for Byte Reversal
// Sub-step 2a: Extract each byte from the input vector
wire [7:0] byte0, byte1, byte2, byte3;
assign byte0 = in[7:0];      // Extract Byte 0
assign byte1 = in[15:8];     // Extract Byte 1
assign byte2 = in[23:16];    // Extract Byte 2
assign byte3 = in[31:24];    // Extract Byte 3

// Sub-step 2b: Rearrange these bytes in reverse order and assign to the output vector
assign out[31:24] = byte0;   // Assign Byte 0 to Output Byte 3
assign out[23:16] = byte1;   // Assign Byte 1 to Output Byte 2
assign out[15:8]  = byte2;   // Assign Byte 2 to Output Byte 1
assign out[7:0]   = byte3;   // Assign Byte 3 to Output Byte 0

// Step 3: Assign Output
// The assignments above connect the rearranged bytes to the output port `out`

endmodule