module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);

// Step 1: Declare the module and its ports
// (Already done above)

// Step 2: Declare the intermediate wires
wire and_out1; // Intermediate wire for the first AND gate
wire and_out2; // Intermediate wire for the second AND gate

// Step 3: Implement the first layer (AND gates)
// Implement the first AND gate with inputs a and b, and output and_out1
assign and_out1 = a & b; // Step 3: First AND gate implementation
// Implement the second AND gate with inputs c and d, and output and_out2
assign and_out2 = c & d; // Step 3: Second AND gate implementation

// Step 4: Implement the second layer (OR gate)
// Implement the OR gate with inputs and_out1 and and_out2, and output out
assign out = and_out1 | and_out2; // Step 4: OR gate implementation

// Step 5: Implement the inverted output
// Implement the inverted output out_n by inverting the output out
assign out_n = ~out; // Step 5: Inverted output implementation

// Step 6: Assign the outputs
// (Already done in steps 4 and 5)

endmodule