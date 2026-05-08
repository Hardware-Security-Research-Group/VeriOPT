// Step 1: Module Declaration
module TopModule(
    // Input ports
    input a,
    input b,
    // Output ports
    output out
);

// Step 2: XNOR Gate Logic
// Implement the XNOR gate logic using a simple logical expression
// The XNOR gate produces an output of 1 only when both inputs are the same (i.e., both 0 or both 1)
// This can be implemented using the equality operator (==) or by using a combination of logical operators (~(a ^ b))

// Step 3: Output Assignment
// Assign the result of the XNOR gate logic to the output port "out"
// Using the equality operator (==) to implement the XNOR gate logic
assign out = (a == b);

endmodule