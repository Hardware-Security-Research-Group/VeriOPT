// Step 1: Define the module and ports
module mux_2to1 (
    input  in0,      // 1-bit input
    input  in1,      // 1-bit input
    input  sel,      // 1-bit select signal
    output out       // 1-bit output (selected value)
);

// Step 2: Understand the logic equation
// y = (in0 & ~sel) | (in1 & sel)

// Step 3: Implement the logic equation using basic gates
// Use the NOT gate to invert the sel signal (~sel)
wire not_sel;  // Step 3a: Invert the sel signal
assign not_sel = ~sel;  // Step 3a: Implement the NOT gate

// Step 3b: Implement the AND gates to implement the terms (in0 & ~sel) and (in1 & sel)
wire and_out0;  // Step 3b: Implement the AND gate for (in0 & ~sel)
wire and_out1;  // Step 3b: Implement the AND gate for (in1 & sel)
assign and_out0 = in0 & not_sel;  // Step 3b: Implement the AND gate for (in0 & ~sel)
assign and_out1 = in1 & sel;  // Step 3b: Implement the AND gate for (in1 & sel)

// Step 3c: Implement the OR gate to combine the two terms
assign out = and_out0 | and_out1;  // Step 3c: Implement the OR gate

// Step 4: Write the Verilog code
// The above assignments implement the logic equation using basic gates

// Step 5: Verify the implementation
// The implementation uses only basic gates (AND, OR, NOT) and is combinational (no clocking or memory elements)

endmodule