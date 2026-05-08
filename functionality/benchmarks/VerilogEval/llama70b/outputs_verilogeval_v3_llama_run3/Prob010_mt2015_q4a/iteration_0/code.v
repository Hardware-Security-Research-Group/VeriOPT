// Step 1: Module Declaration
module TopModule(
    // Input ports
    input x,
    input y,
    // Output port
    output z
);

// Step 2: Boolean Function Implementation
// This involves two main operations: XOR and AND
// The XOR operation between x and y
// The AND operation between the result of the XOR operation and x
// Step 3: Output Assignment
// Assign the result of the boolean function to the output port z
// Using a continuous assignment
assign z = (x ^ y) & x; // Step 4: Combination Logic - no clock sensitivity needed

// No need for an always block or reg in this case since it's purely combinational logic
// The assign statement is sufficient for implementing the desired functionality

endmodule