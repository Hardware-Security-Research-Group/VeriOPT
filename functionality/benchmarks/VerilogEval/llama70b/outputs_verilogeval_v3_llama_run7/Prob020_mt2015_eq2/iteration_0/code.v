// Step 1: Define the Module Interface
module TopModule(
    // Define the input ports A (2 bits) and B (2 bits)
    input [1:0] A, 
    input [1:0] B, 
    // Define the output port z (1 bit)
    output z
);

// Step 2: Compare the Input Values
// Compare the values of A and B using a comparison operator
wire compare_result = (A == B);

// Step 3: Assign the Output Value
// Assign the value of z based on the comparison result
// Use a conditional statement or a logical operator to set z to 1 when A equals B, and 0 otherwise
assign z = compare_result;

// No need for Step 4 and Step 5 as they are already covered in the above steps

endmodule