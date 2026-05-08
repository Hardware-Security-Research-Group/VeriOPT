// Step 1: Declare the module TopModule with input and output ports as specified
module TopModule(
    // Input ports
    input [1:0] A,  // 2-bit input A
    input [1:0] B,  // 2-bit input B
    // Output ports
    output z       // 1-bit output z
);

// Step 2: Compare the 2-bit inputs A and B to determine if they are equal
// We can use a simple equality check using a logical operation
// Step 3: Assign the output z to 1 if A is equal to B, otherwise assign z to 0
// We will use the ternary operator to assign the value of z based on the comparison result
assign z = (A == B) ? 1'b1 : 1'b0;  // Step 3: Assign z based on the comparison result

endmodule