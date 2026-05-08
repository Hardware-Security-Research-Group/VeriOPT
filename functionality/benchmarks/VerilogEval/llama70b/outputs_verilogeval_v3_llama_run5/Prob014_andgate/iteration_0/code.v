// Step 1: Module Declaration
// Declare the module named 'TopModule' with the specified input and output ports.
module TopModule(
    input a,  // input port 'a'
    input b,  // input port 'b'
    output out  // output port 'out'
);

// Step 2: AND Gate Logic
// Implement the logic for a 2-input AND gate.
// The output 'out' should be 1 only when both inputs 'a' and 'b' are 1.
// This can be achieved using a simple logical AND operation.

// Step 3: Output Assignment
// Assign the result of the AND operation to the output port 'out'.
// This can be done using a continuous assignment statement.
assign out = a & b;  // Assign the result of the AND operation to the output port 'out'

endmodule