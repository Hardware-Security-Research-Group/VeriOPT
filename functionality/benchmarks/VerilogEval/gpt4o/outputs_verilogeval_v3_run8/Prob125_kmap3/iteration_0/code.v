module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Implementation Steps:

// Step 1: Declare the module with specified inputs and outputs
// Inputs: a, b, c, d (all 1-bit)
// Output: out (1-bit)

// Step 2: Analyze and simplify the Karnaugh Map
// Logical expression derived: out = (~a & b & c) | (b & c)

// Step 3: Implement the logic using the simplified expression
assign out = (~a & b & c) | (b & c);

// The logic uses bitwise and logical operations to match the derived expression
// The final logic ensures that the output 'out' is correctly driven by the input conditions

endmodule