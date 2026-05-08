module TopModule (
    input  [31:0] in,  // 32-bit input vector
    output [31:0] out  // 32-bit output vector
);

// Step 2: Byte Extraction
wire [7:0] byte0, byte1, byte2, byte3;

// Extract individual bytes from the input vector
assign byte0 = in[7:0];      // Extract byte0 from bits [7:0]
assign byte1 = in[15:8];     // Extract byte1 from bits [15:8]
assign byte2 = in[23:16];    // Extract byte2 from bits [23:16]
assign byte3 = in[31:24];    // Extract byte3 from bits [31:24]

// Step 3: Reorder Bytes
// Reorder the bytes in reverse order and assign to output
assign out = {byte0, byte1, byte2, byte3};

// The output will be:
// out[7:0]   = byte3 (in[31:24])
// out[15:8]  = byte2 (in[23:16])
// out[23:16] = byte1 (in[15:8])
// out[31:24] = byte0 (in[7:0])

endmodule