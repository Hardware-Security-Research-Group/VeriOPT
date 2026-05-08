module TopModule(
    input  [1023:0] in,  // 1024-bit input
    input  [7:0]    sel, // 8-bit select signal
    output [3:0]    out  // 4-bit output
);

// Implementation Step 1: Declare the module
// Module 'TopModule' with inputs and outputs as specified

// Implementation Step 2: Calculate the Index
// Calculate the starting index of the 4-bit segment based on the 8-bit 'sel' input
wire [9:0] start_index;
assign start_index = sel * 4;

// Implementation Step 3: Extract the 4-bit Segment
// Use the calculated starting index to extract the appropriate 4-bit segment from the 1024-bit 'in' input
assign out = in[start_index +: 4]; // Bit slicing to extract 4 bits

// Implementation Step 4: Assign the Extracted Bits to the Output
// The extracted 4-bit segment is directly assigned to the 'out' output

endmodule