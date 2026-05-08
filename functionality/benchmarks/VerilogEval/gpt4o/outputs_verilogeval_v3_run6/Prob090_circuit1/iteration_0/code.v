module TopModule (
    input a,  // Input a
    input b,  // Input b
    output q  // Output q
);

// Step 2: Implement the AND logic
// The output q should be 1 only when both inputs a and b are 1
assign q = a & b;

endmodule