// Step 1: Declare the module and its ports
module TopModule(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);

// Step 2: Declare intermediate wires
// Declare two intermediate wires to connect the AND and OR gates together
wire and_out1;
wire and_out2;

// Step 3: Implement the first layer (AND gates)
// Implement the first AND gate with inputs a and b, and output and_out1
// Implement the second AND gate with inputs c and d, and output and_out2
assign and_out1 = a & b; // AND gate with inputs a and b
assign and_out2 = c & d; // AND gate with inputs c and d

// Step 4: Implement the second layer (OR gate)
// Implement the OR gate with inputs and_out1 and and_out2, and output out
assign out = and_out1 | and_out2; // OR gate with inputs and_out1 and and_out2

// Step 5: Implement the inverted output
// Implement the inverted output out_n by inverting the output out
assign out_n = ~out; // Invert the output out to get out_n

// Step 6: Assign the output values
// No explicit assignment needed, as the outputs are already assigned in the previous steps

endmodule