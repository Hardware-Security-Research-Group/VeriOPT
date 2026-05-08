// Step 1: Define the module and ports
module mux_2to1 (
    input  in0,      // 1-bit input
    input  in1,      // 1-bit input
    input  sel,      // 1-bit select signal
    output out       // 1-bit output (selected value)
);

// Step 2: Implement the 2-to-1 multiplexer logic
// Compute the negation of sel using a NOT gate
wire not_sel;      // NOT gate output
assign not_sel = ~sel;  // Step 2a: Implement NOT gate

// Compute the AND of in0 and not_sel
wire and_in0_not_sel;  // AND gate output
assign and_in0_not_sel = in0 & not_sel;  // Step 2b: Implement AND gate for in0 and not_sel

// Compute the AND of in1 and sel
wire and_in1_sel;  // AND gate output
assign and_in1_sel = in1 & sel;  // Step 2c: Implement AND gate for in1 and sel

// Compute the OR of and_in0_not_sel and and_in1_sel
assign out = and_in0_not_sel | and_in1_sel;  // Step 2d: Implement OR gate for final output

// Alternatively, use a single continuous assignment to implement the entire logic
// assign out = (in0 & ~sel) | (in1 & sel);  // Step 3: Single continuous assignment (optional)

endmodule