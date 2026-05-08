module TopModule (
    input [3:0] in,          // 4-bit input vector
    output [3:0] out_both,   // 4-bit output vector for both logic
    output [3:0] out_any,    // 4-bit output vector for any logic
    output [3:0] out_different // 4-bit output vector for different logic
);

// Step 3: Implement `out_both` Logic
// Determine if both the current bit and its neighbor to the left are '1'.
assign out_both[3] = 0; // Not needed for out_both[3]
assign out_both[2] = in[2] & in[3]; // Both in[2] and in[3] are '1'
assign out_both[1] = in[1] & in[2]; // Both in[1] and in[2] are '1'
assign out_both[0] = in[0] & in[1]; // Both in[0] and in[1] are '1'

// Step 4: Implement `out_any` Logic
// Determine if either the current bit or its neighbor to the right is '1'.
assign out_any[0] = 0; // Not needed for out_any[0]
assign out_any[3] = in[3] | in[2]; // Either in[3] or in[2] is '1'
assign out_any[2] = in[2] | in[1]; // Either in[2] or in[1] is '1'
assign out_any[1] = in[1] | in[0]; // Either in[1] or in[0] is '1'

// Step 5: Implement `out_different` Logic
// Determine if the current bit is different from its neighbor to the left, wrapping around for in[3].
assign out_different[3] = in[3] ^ in[0]; // Different from in[0] (wrap-around)
assign out_different[2] = in[2] ^ in[3]; // Different from in[3]
assign out_different[1] = in[1] ^ in[2]; // Different from in[2]
assign out_different[0] = in[0] ^ in[1]; // Different from in[1]

endmodule