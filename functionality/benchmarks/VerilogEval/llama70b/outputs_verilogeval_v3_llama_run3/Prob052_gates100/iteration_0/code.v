module TopModule(
    input [99:0] in,
    output out_and,
    output out_or,
    output out_xor
);

// Step 1: Declare the module TopModule with the given interface
// (already done in the module declaration above)

// Step 2: Implement the 100-input AND gate
// Use a reduction operator to perform a bitwise AND operation on all 100 bits of the input vector in
assign out_and = &in; // & operator performs a bitwise AND reduction on the input vector

// Step 3: Implement the 100-input OR gate
// Use a reduction operator to perform a bitwise OR operation on all 100 bits of the input vector in
assign out_or = |in; // | operator performs a bitwise OR reduction on the input vector

// Step 4: Implement the 100-input XOR gate
// Use a reduction operator to perform a bitwise XOR operation on all 100 bits of the input vector in
assign out_xor = ^in; // ^ operator performs a bitwise XOR reduction on the input vector

// Step 5: Combine the implementation of all three gates
// (already done in the previous steps using continuous assignments)

endmodule