module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);

// Step 1: Declare the module and its ports (already done above)

// Step 2: Declare intermediate wires
wire and_out1; // output of the first AND gate
wire and_out2; // output of the second AND gate

// Step 3: Implement the first layer (AND gates)
// Implement the first AND gate with inputs a and b, and output and_out1
assign and_out1 = a & b; // Step 3: First AND gate implementation

// Implement the second AND gate with inputs c and d, and output and_out2
assign and_out2 = c & d; // Step 3: Second AND gate implementation

// Step 4: Implement the second layer (OR gate)
// Implement the OR gate with inputs and_out1 and and_out2, and output out
assign out = and_out1 | and_out2; // Step 4: OR gate implementation

// Step 5: Implement the inverted output
// Implement the NOT gate to invert the output out and assign it to out_n
assign out_n = ~out; // Step 5: NOT gate implementation

// Step 6: Assign the output ports (already done in the above steps)

endmodule