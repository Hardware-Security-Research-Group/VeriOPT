module TopModule (
    input  [1023:0] in,   // 1024-bit input vector containing 256 4-bit segments
    input  [7:0]    sel,  // 8-bit input selector
    output [3:0]    out   // 4-bit output representing the selected segment
);

// Implementation Step 2: Index Calculation
// Calculate the starting index for the selected 4-bit segment
wire [9:0] index;  // 10-bit wide to accommodate up to 1023
assign index = sel * 4;

// Implementation Step 3 and 4: Segment Selection and Assign Statement
// Use the calculated index to extract the 4-bit segment from the input vector
assign out = in[index +: 4];  // Extract 4 bits starting from the calculated index

endmodule