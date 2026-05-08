// Step 1: Understand the Problem Statement
// The 2-to-1 multiplexer selects one of two 1-bit input signals based on a 1-bit select signal.

// Step 2: Determine the Logic Equation
// The logic equation for the 2-to-1 multiplexer is y = (in0 & ~sel) | (in1 & sel).

// Step 3: Implement the Logic Equation using Basic Gates
// This can be directly implemented in Verilog using continuous assignments.

// Step 4: Write the Verilog Module
module mux_2to1 (
    input  in0,      // 1-bit input
    input  in1,      // 1-bit input
    input  sel,     // 1-bit select signal
    output out       // 1-bit output (selected value)
);

// Step 5: Ensure Compliance with the Testbench
// The module has exactly the same ports as specified in the testbench, with the same names and widths.
// Implement the logic equation directly using continuous assignments.
assign out = (in0 & ~sel) | (in1 & sel); // Direct implementation of the logic equation

endmodule