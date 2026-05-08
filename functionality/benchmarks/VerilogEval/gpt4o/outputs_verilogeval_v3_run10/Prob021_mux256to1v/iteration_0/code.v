module TopModule (
    input [1023:0] in,    // 1024-bit input vector containing 256 4-bit segments
    input [7:0] sel,      // 8-bit selector input to choose one of the 256 segments
    output [3:0] out      // 4-bit output representing the selected segment
);

// Internal signal to hold the selected 4-bit segment
wire [3:0] selected_bits;

// Implementation step 3: Multiplexer Logic
// Calculate the starting index for the selected 4-bit segment
// Each segment is 4 bits wide, so sel * 4 gives the starting bit index
assign selected_bits = in[sel * 4 +: 4];

// Implementation step 4: Assign the Output
// Assign the selected 4-bit segment to the output port 'out'
assign out = selected_bits;

endmodule