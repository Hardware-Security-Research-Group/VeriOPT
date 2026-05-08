// Step 1: Declare the module TopModule with specified input and output ports
module TopModule(
    input x3,   // Input bit x3
    input x2,   // Input bit x2
    input x1,   // Input bit x1
    output f    // Output bit f
);

// Step 3: Derive the Boolean expression for f based on the truth table
// f = (~x3 & x2 & ~x1) + (~x3 & x2 & x1) + (x3 & ~x2 & x1) + (x3 & x2 & x1)

// Step 4: Implement the logic in Verilog using logic gates
assign f = (~x3 & x2 & ~x1) |  // Minterm for 010
           (~x3 & x2 & x1)  |  // Minterm for 011
           (x3 & ~x2 & x1)  |  // Minterm for 101
           (x3 & x2 & x1);     // Minterm for 111

endmodule