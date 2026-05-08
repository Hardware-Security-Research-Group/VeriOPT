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
wire and_out1;  // Intermediate wire for the first AND gate
wire and_out2;  // Intermediate wire for the second AND gate

// Step 3: Implement the AND gates
// Implement the first AND gate with inputs 'a' and 'b', and output 'and_out1'
assign and_out1 = a & b;  // Implementation of the first AND gate
// Implement the second AND gate with inputs 'c' and 'd', and output 'and_out2'
assign and_out2 = c & d;  // Implementation of the second AND gate

// Step 4: Implement the OR gate
// Implement the OR gate with inputs 'and_out1' and 'and_out2', and output 'out'
assign out = and_out1 | and_out2;  // Implementation of the OR gate

// Step 5: Implement the NOT gate
// Implement the NOT gate with input 'out', and output 'out_n'
assign out_n = ~out;  // Implementation of the NOT gate

// Step 6: Assign the outputs
// The outputs 'out' and 'out_n' are already assigned in the previous steps

endmodule