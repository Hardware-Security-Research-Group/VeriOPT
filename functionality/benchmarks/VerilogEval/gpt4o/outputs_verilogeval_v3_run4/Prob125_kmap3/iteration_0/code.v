module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Step 1: Declare the module and its input/output ports
// Inputs: a, b, c, d
// Output: out

// Step 2: Implement the logic for 'out' using the simplified Boolean expression
// The simplified Boolean expression derived from the K-map is:
// out = (c & ~b) | (a & b)

// Implement the logic using Verilog operators
assign out = (c & ~b) | (a & b);

endmodule