// Step 1: Module Declaration
module TopModule(
    input [1:0] A,  // 2-bit input A
    input [1:0] B,  // 2-bit input B
    output z        // 1-bit output z
);

// Step 2: Comparison Logic
// We can use a simple equality check using the == operator
// If A == B, then z should be 1, otherwise z should be 0
assign z = (A == B) ? 1'b1 : 1'b0;

// No need for explicit if-else statement or bitwise comparison
// The ternary operator ?: is sufficient for this simple comparison

endmodule