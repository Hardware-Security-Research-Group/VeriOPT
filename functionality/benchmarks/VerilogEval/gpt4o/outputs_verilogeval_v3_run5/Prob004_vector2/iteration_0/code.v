module TopModule (
    input  [31:0] in,   // 32-bit input
    output [31:0] out   // 32-bit output
);

// Step 3: Byte Extraction
wire [7:0] byte0, byte1, byte2, byte3;
assign byte0 = in[31:24]; // Extract Byte 0 (bits 31-24)
assign byte1 = in[23:16]; // Extract Byte 1 (bits 23-16)
assign byte2 = in[15:8];  // Extract Byte 2 (bits 15-8)
assign byte3 = in[7:0];   // Extract Byte 3 (bits 7-0)

// Step 4 and 5: Byte Reordering and Assign Reordered Bytes to Output
assign out = {byte3, byte2, byte1, byte0}; // Reverse the byte order

endmodule