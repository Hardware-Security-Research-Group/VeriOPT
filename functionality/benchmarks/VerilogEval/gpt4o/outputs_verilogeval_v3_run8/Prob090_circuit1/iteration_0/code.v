module TopModule (
    input a,     // Input port a
    input b,     // Input port b
    output q     // Output port q
);

// Step 1: Declare the module and ports
// Module name: TopModule
// Input ports: a, b
// Output port: q

// Step 2: Implement the combinational logic
// Implement the AND operation for inputs a and b
// Assign the result to the output q
assign q = a & b;  // AND operation between a and b

endmodule