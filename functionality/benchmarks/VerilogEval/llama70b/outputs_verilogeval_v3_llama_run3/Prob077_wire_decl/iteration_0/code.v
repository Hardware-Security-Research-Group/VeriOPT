// Step 1: Declare the module and ports
module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output out,
    output out_n
);

// Step 2: Declare intermediate wires
wire and_out1; // output of the first AND gate
wire and_out2; // output of the second AND gate

// Step 3: Implement the first layer (AND gates)
// Implement two AND gates:
// One AND gate with inputs a and b, and output and_out1
assign and_out1 = a & b; // Step 3a: AND gate with inputs a and b
// One AND gate with inputs c and d, and output and_out2
assign and_out2 = c & d; // Step 3b: AND gate with inputs c and d

// Step 4: Implement the second layer (OR gate)
// Implement an OR gate with inputs and_out1 and and_out2, and output out
assign out = and_out1 | and_out2; // Step 4: OR gate with inputs and_out1 and and_out2

// Step 5: Implement the inverted output
// Implement an inverted output out_n by using the logical NOT operator on the output out
assign out_n = ~out; // Step 5: Inverted output out_n

// Step 6: Assign the outputs (already done in previous steps)

endmodule