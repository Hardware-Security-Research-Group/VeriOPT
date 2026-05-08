// Step 1: Define the module interface
module TopModule(
    input  a,  // input port a
    input  b,  // input port b
    output q   // output port q
);

// Step 2: Implement the combinational logic
// Assign q the result of the logical AND operation between a and b
assign q = a & b;  // Implementation of the AND gate logic

endmodule