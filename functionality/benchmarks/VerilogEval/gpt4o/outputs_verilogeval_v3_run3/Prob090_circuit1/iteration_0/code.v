module TopModule (
    input a,   // Input port a
    input b,   // Input port b
    output q   // Output port q
);

// Step 2: Implement the AND gate logic
// The output q is assigned the result of the AND operation between inputs a and b
assign q = a & b;

endmodule