// Implementation Step 1: Module Declaration
// Declare the module 'TopModule' with the specified input and output ports.
module TopModule(
    input  a,    // Input port 'a'
    input  b,    // Input port 'b'
    output out    // Output port 'out'
);

// Implementation Step 2: AND Gate Implementation
// Implement a 2-input AND gate using a logical AND operation.
// The output 'out' should be 1 only when both inputs 'a' and 'b' are 1.
// Implementation Step 3: Output Assignment
// Assign the result of the AND operation to the output port 'out'.
assign out = a & b; // Using the bitwise AND operator '&' to implement the AND gate

endmodule