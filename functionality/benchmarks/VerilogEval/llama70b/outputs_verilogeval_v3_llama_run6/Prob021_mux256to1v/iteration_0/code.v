module TopModule(
    input [1023:0] in,  // 1024-bit input vector
    input [7:0] sel,    // 8-bit select signal
    output [3:0] out     // 4-bit output
);

// Step 1: Define the module interface (already done in the module declaration)

// Step 2-3: Determine the multiplexer logic and calculate the segment selection
// We use the sel signal directly to index into the segments
// Each segment starts at a multiple of 4 bits from the beginning of the input vector in

// Step 4: Implement the multiplexer
// Calculate the starting index of the selected segment within the input vector in
// Since each segment is 4 bits wide, the starting index is (sel * 4)
// We use this calculated index to extract the corresponding 4-bit segment from the input vector in

// Step 5-6: Implement the extraction logic
// Use Verilog's bit slicing to extract the 4-bit segment from the input vector in
// The extraction is done using the calculated starting index
assign out = in[(sel * 4) + 3 : (sel * 4)];  // Extract 4 bits starting from the calculated index

endmodule