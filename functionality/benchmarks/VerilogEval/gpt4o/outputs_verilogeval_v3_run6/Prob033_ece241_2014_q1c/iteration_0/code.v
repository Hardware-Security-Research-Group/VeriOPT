module TopModule (
    input [7:0] a,       // 8-bit input a
    input [7:0] b,       // 8-bit input b
    output [7:0] s,      // 8-bit output sum
    output overflow      // Overflow flag
);

// Step 3: Addition Logic
assign s = a + b; // Perform the addition of a and b

// Step 4: Overflow Detection Logic
assign overflow = ((a[7] == b[7]) && (s[7] != a[7])); 
// Detect overflow: If the sign of a and b is the same, but the sign of s is different, overflow occurs

endmodule