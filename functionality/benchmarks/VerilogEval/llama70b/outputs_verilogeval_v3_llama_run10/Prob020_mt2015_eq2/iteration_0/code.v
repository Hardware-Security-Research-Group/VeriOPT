// Step 1: Declare the module and its ports
module TopModule(
    // Declare the input ports A (2 bits) and B (2 bits)
    input [1:0] A, 
    input [1:0] B, 
    // Declare the output port z (1 bit)
    output z
);

// Step 2: Compare the input values A and B
// Use a comparison operator to check if A is equal to B
// This can be done using a simple equality check (A == B)
wire compare_result;
assign compare_result = (A == B);

// Step 3: Assign the output value z
// If A is equal to B, assign z to 1
// Otherwise, assign z to 0
assign z = compare_result;

// No need for step 4 as it is already taken care of in step 2

endmodule