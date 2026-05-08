// Step 2: Declare the module TopModule
module TopModule(
    input  a, // input port a
    input  b, // input port b
    output q  // output port q
);

// Step 3: Implement the AND gate
// The AND gate operation can be implemented using the bitwise AND operator (&)
// Step 4: Assign the output q
// Assign the output q to the result of the AND gate operation
assign q = a & b; // Implement the AND gate and assign the output

endmodule