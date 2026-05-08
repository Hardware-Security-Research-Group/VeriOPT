module TopModule (
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

// Step 1: Define the module and I/O ports
// - Module name: TopModule
// - Input: x as a 4-bit vector
// - Output: f as a single bit

// Step 2: Karnaugh Map Analysis
// - Analyze the Karnaugh map to identify the minterms

// Step 3: Logic Expression Derivation
// - Based on the Karnaugh map, derive the logic expression for f
// - f = (x[3] & ~x[4]) | (x[1] & x[2])

// Step 4: Implement the Logic in Verilog
// - Use combinational logic to implement the derived expression
assign f = (x[3] & ~x[2]) | (x[1] & x[0]);

// Step 5: Verify the Implementation
// - Review the logic to ensure it matches the Karnaugh map
// - Test the module with a testbench to verify functionality (not included here)

endmodule