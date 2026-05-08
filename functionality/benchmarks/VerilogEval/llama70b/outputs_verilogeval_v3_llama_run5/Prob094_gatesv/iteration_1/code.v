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
// Fix: Use a more concise way to implement the out_different logic
// using a single line of code with conditional statements
// to handle the wrap-around case separately
assign out_different = { 
    // Check if in[0] is different from in[3] (wrap-around)
    (in[0] != in[3]), 
    // Check if in[1] is different from in[0]
    (in[1] != in[0]), 
    // Check if in[2] is different from in[1]
    (in[2] != in[1]), 
    // Check if in[3] is different from in[2]
    (in[3] != in[2]) 
};

// Step 5: Combine the Logic
// Already combined above

// Step 6: Test the Module
// Will be done separately in a testbench

endmodule