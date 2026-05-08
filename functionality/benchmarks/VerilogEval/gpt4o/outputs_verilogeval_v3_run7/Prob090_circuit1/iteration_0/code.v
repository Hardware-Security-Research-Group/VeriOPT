module TopModule (
    input a,   // Input port a
    input b,   // Input port b
    output q   // Output port q
);

// Step 2 & 3: Implement logic using an AND gate
// q is assigned the result of the AND operation between a and b
assign q = a & b; // q is 1 only when both a and b are 1

endmodule