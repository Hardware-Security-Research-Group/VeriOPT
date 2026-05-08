// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,
    input  in1,
    input  sel,
    output out
);

// Step 1: Define the module with the specified inputs and outputs
// The module is defined above with the specified inputs and outputs

// Step 2: Implement the logic for the 2-to-1 multiplexer
// The logic can be represented by the equation: out = (in0 & ~sel) | (in1 & sel)
// This equation is implemented using basic gates (AND, OR, NOT)

// Step 3: Use continuous assignment to assign the result of the logic to the output out
// This is done using the assign statement
assign out = (in0 & ~sel) | (in1 & sel); // Step 4: Assign the result to the output out

// Step 5: Verify the implementation
// The implementation only uses basic gates (AND, OR, NOT) and does not include any behavioral constructs

endmodule