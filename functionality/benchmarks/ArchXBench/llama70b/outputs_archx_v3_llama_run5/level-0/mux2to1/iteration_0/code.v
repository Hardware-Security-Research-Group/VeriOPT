// Define the 2-to-1 multiplexer module
module mux_2to1 (
    input  in0,  // 1-bit input
    input  in1,  // 1-bit input
    input  sel,  // 1-bit select signal
    output out   // 1-bit output (selected value)
);

// Step 1: Define the module and ports (already done above)

// Step 2: Determine the logic equation
// The 2-to-1 MUX should be implemented using the logic equation: y = (in0 & ~sel) | (in1 & sel)

// Step 3: Implement the logic equation using basic gates
// Use NOT gates to invert the sel signal
wire not_sel;  // Inverted sel signal
assign not_sel = ~sel;  // Step 3: Invert the sel signal

// Use AND gates to implement the in0 & ~sel and in1 & sel operations
wire and_in0_not_sel;  // AND operation between in0 and the inverted sel signal
wire and_in1_sel;      // AND operation between in1 and the sel signal
assign and_in0_not_sel = in0 & not_sel;  // Step 3: AND operation between in0 and the inverted sel signal
assign and_in1_sel = in1 & sel;          // Step 3: AND operation between in1 and the sel signal

// Use an OR gate to implement the (in0 & ~sel) | (in1 & sel) operation
assign out = and_in0_not_sel | and_in1_sel;  // Step 3: OR operation between the two AND operations

// Step 4: Assign the output (already done above)

// Step 5: Write the Verilog code (already done above)

endmodule