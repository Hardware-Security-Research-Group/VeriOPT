// Step 1: Declare the module
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Step 2: Implement the logic
// Calculate ~sel
wire not_sel; // Implementation of NOT gate for sel
assign not_sel = ~sel; // Implementation step: Calculate ~sel

// Calculate in0 & ~sel
wire in0_and_not_sel; // Implementation of AND gate for in0 and ~sel
assign in0_and_not_sel = in0 & not_sel; // Implementation step: Calculate in0 & ~sel

// Calculate in1 & sel
wire in1_and_sel; // Implementation of AND gate for in1 and sel
assign in1_and_sel = in1 & sel; // Implementation step: Calculate in1 & sel

// Calculate the output value
assign out = in0_and_not_sel | in1_and_sel; // Implementation step: Calculate the output value using OR gate

// Step 3: Use continuous assignment
// No additional code needed, as the output value is already assigned using continuous assignment

// Step 4: No behavioral constructs
// No additional code needed, as the implementation uses gate-level and continuous assignments only

// Step 5: Module instantiation
// No additional code needed, as the module is designed to be instantiated with the specified ports

endmodule