// Step 1: Module Declaration
module TopModule (
    input [1:0] A,  // Step 2: Declare input A as a 2-bit vector
    input [1:0] B,  // Step 2: Declare input B as a 2-bit vector
    output z        // Step 2: Declare output z as a single-bit signal
);

// Step 3: Compare Inputs
// Step 5: Use of Equality Operator
// Step 4 & 6: Determine Output Logic and Continuous Assignment
assign z = (A == B) ? 1'b1 : 1'b0;  // Set z to 1 if A equals B, else set z to 0

endmodule