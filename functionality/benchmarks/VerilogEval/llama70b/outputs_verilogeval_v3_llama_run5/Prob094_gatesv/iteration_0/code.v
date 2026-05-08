module TopModule(
    input [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

// Step 1: Define the Module Interface
// Already defined above

// Step 2: Implement the out_both Logic
// For each bit in the out_both vector (except the most significant bit), 
// check if the corresponding input bit and its neighbor to the left are both '1'.
assign out_both[0] = in[0] & in[1];
assign out_both[1] = in[1] & in[2];
assign out_both[2] = in[2] & in[3];
assign out_both[3] = 1'b0; // Don't care for this bit

// Step 3: Implement the out_any Logic
// For each bit in the out_any vector (except the least significant bit), 
// check if the corresponding input bit or its neighbor to the right is '1'.
assign out_any[0] = 1'b0; // Don't care for this bit
assign out_any[1] = in[1] | in[0];
assign out_any[2] = in[2] | in[1];
assign out_any[3] = in[3] | in[2];

// Step 4: Implement the out_different Logic
// For each bit in the out_different vector, check if the corresponding input bit 
// is different from its neighbor to the left.
assign out_different[0] = in[0] ^ in[3]; // Wrap around for the least significant bit
assign out_different[1] = in[1] ^ in[0];
assign out_different[2] = in[2] ^ in[1];
assign out_different[3] = in[3] ^ in[2];

// Step 5: Combine the Logic
// Already combined above

// Step 6: Test the Module
// Will be done separately in a testbench

endmodule