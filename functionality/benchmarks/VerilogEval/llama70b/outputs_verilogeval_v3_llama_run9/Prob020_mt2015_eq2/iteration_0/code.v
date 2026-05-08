// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input [1:0] A,  // 2-bit input A
    input [1:0] B,  // 2-bit input B
    output z       // 1-bit output z
);

// Step 2: Implement the equality comparison logic
// Compare the input values A and B using a logical equality operator
// Step 3: Write the Verilog code for the equality comparison
// Use the == operator to compare the input values A and B
// Step 4: Ensure the output port z is assigned correctly
// Verify that the output port z is assigned a value of 1 when A equals B, and 0 otherwise
// Step 5: Write the final Verilog code for the TopModule
// Combine the implementation steps into a single Verilog module
assign z = (A == B);  // Assign the result of the comparison to the output port z

endmodule