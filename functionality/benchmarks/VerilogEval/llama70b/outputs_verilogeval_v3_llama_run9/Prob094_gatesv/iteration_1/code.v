module TopModule(
    input  [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

// Step 1: Define the Module and Ports
// Already done in the module declaration

// Step 2: Determine the Logic for out_both
// Step 2a: For out_both[0], check if in[0] and in[1] are both '1'
assign out_both[0] = in[0] & in[1];
// Step 2b: For out_both[1], check if in[1] and in[2] are both '1'
assign out_both[1] = in[1] & in[2];
// Step 2c: For out_both[2], check if in[2] and in[3] are both '1'
assign out_both[2] = in[2] & in[3];
// Since in[3] has no neighbor to the left, out_both[3] is always 0
assign out_both[3] = 1'b0;

// Step 3: Determine the Logic for out_any
// Step 3a: For out_any[1], check if in[1] or in[0] is '1'
assign out_any[1] = in[1] | in[0];
// Step 3b: For out_any[2], check if in[2] or in[1] is '1'
assign out_any[2] = in[2] | in[1];
// Step 3c: For out_any[3], check if in[3] or in[2] is '1'
assign out_any[3] = in[3] | in[2];
// Since in[0] has no neighbor to the right, out_any[0] is always in[0]
assign out_any[0] = in[0];

// Step 4: Determine the Logic for out_different
// Step 4a: For out_different[0], check if in[0] is different from in[3]
assign out_different[0] = in[0] ^ in[3];
// Step 4b: For out_different[1], check if in[1] is different from in[0]
assign out_different[1] = in[1] ^ in[0];
// Step 4c: For out_different[2], check if in[2] is different from in[1]
assign out_different[2] = in[2] ^ in[1];
// Step 4d: For out_different[3], check if in[3] is different from in[0] (Fix: changed from in[2] to in[0])
// This fix is to implement the wrap-around logic correctly
assign out_different[3] = in[3] ^ in[0]; // Fix: Changed from in[2] to in[0]

// Step 5: Implement the Logic in Verilog
// Already done in the above steps

// Step 6: Assign Outputs
// Already done in the above steps

endmodule