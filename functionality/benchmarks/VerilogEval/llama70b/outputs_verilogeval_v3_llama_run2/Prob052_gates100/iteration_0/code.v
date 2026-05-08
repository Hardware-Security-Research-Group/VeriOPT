module TopModule(
    input [99:0] in,  // Step 1: Declare the input port in as a 100-bit vector
    output out_and,    // Step 1: Declare the output port out_and as a 1-bit signal
    output out_or,     // Step 1: Declare the output port out_or as a 1-bit signal
    output out_xor     // Step 1: Declare the output port out_xor as a 1-bit signal
);

// Step 2: Implement the 100-input AND gate
// Using a reduction operator to perform a bitwise AND operation on all 100 bits of the input vector in
assign out_and = &in;  // Assign the result to the output port out_and

// Step 3: Implement the 100-input OR gate
// Using a reduction operator to perform a bitwise OR operation on all 100 bits of the input vector in
assign out_or = |in;   // Assign the result to the output port out_or

// Step 4: Implement the 100-input XOR gate
// Using a reduction operator to perform a bitwise XOR operation on all 100 bits of the input vector in
assign out_xor = ^in;  // Assign the result to the output port out_xor

// Step 5: Combine the implementations of the AND, OR, and XOR gates into a single module
// Using continuous assignment statements to implement the combinational logic
// No internal state and only depends on the input vector in

endmodule