module TopModule (
    input [3:0] in,                 // 4-bit input vector
    output [3:0] out_both,          // 4-bit output for both condition
    output [3:0] out_any,           // 4-bit output for any condition
    output [3:0] out_different      // 4-bit output for different condition
);

// Step 2: Logic for `out_both`
// Determine if both the current bit and its left neighbor are '1'
assign out_both[2] = in[2] & in[3];
assign out_both[1] = in[1] & in[2];
assign out_both[0] = in[0] & in[1];
assign out_both[3] = 1'b0; // No neighbor to the left for in[3], set to 0

// Step 3: Logic for `out_any`
// Determine if either the current bit or its right neighbor is '1'
assign out_any[3] = in[3] | in[2];
assign out_any[2] = in[2] | in[1];
assign out_any[1] = in[1] | in[0];
assign out_any[0] = 1'b0; // No neighbor to the right for in[0], set to 0

// Step 4: Logic for `out_different`
// Determine if the current bit is different from its left neighbor, wrap-around
assign out_different[3] = in[3] ^ in[0]; // Wrap-around case
assign out_different[2] = in[2] ^ in[3];
assign out_different[1] = in[1] ^ in[2];
assign out_different[0] = in[0] ^ in[1];

endmodule