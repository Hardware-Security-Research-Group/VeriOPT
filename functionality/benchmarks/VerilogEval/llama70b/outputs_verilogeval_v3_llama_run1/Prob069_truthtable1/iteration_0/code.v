// Step 1: Understand the Truth Table and Derive the Boolean Expression
// The output f is 1 when x2 is 1 or when x1 is 1, x2 is 0, and x3 is 1

// Step 2-5: Implement the Boolean Expression in Verilog
module TopModule(
    input x3,  // Input x3
    input x2,  // Input x2
    input x1,  // Input x1
    output f   // Output f
);

// Step 3: Implement the Boolean Expression
// f = x2 || (x1 && !x2 && x3)
assign f = (x2) || (x1 && !x2 && x3);

endmodule