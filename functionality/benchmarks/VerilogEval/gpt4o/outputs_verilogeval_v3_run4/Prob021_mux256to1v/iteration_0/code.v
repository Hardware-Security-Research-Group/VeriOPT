module TopModule(
    input [1023:0] in,  // 1024-bit wide input vector
    input [7:0] sel,    // 8-bit wide selection signal
    output [3:0] out    // 4-bit wide output vector
);

// Step 2: Index Calculation
// Calculate the starting index for the 4-bit selection based on the `sel` input
wire [9:0] index = sel * 4;

// Step 3: Multiplexer Logic
// Use the calculated starting index to extract the corresponding 4-bit segment from the `in` vector
assign out = in[index +: 4];

endmodule