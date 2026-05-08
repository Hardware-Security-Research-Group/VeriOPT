module TopModule(
    input [1:0] A,  // input port A (2 bits)
    input [1:0] B,  // input port B (2 bits)
    output z        // output port z (1 bit)
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration above)

// Step 2: Compare the input values A and B
// Using a simple equality comparison
wire compare_result;  // wire to hold the result of the comparison
assign compare_result = (A == B);  // compare A and B using equality operator

// Step 3: Assign the output value z based on the comparison result
// If A is equal to B, assign z to 1, otherwise assign z to 0
// Using a conditional assignment
assign z = compare_result;  // assign z to 1 if A == B, otherwise assign z to 0

// Step 4: Implement the comparison logic using Verilog syntax
// (already done in the assign statement above)

endmodule