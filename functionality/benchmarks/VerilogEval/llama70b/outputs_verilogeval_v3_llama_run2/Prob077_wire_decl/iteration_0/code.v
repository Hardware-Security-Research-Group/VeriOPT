// Step 1: Declare the module and its ports
module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output out,
    output out_n
);

// Step 2: Declare intermediate wires
wire and_out1; // intermediate wire for AND gate output
wire and_out2; // intermediate wire for AND gate output

// Step 3: Implement the first layer (AND gates)
// Implement two AND gates:
// One AND gate with inputs a and b, and output and_out1
assign and_out1 = a & b; // Step 3a: AND gate with inputs a and b
// One AND gate with inputs c and d, and output and_out2
assign and_out2 = c & d; // Step 3b: AND gate with inputs c and d

// Step 4: Implement the second layer (OR gate and NOT gate)
// Implement an OR gate with inputs and_out1 and and_out2, and output out
assign out = and_out1 | and_out2; // Step 4a: OR gate with inputs and_out1 and and_out2
// Implement a NOT gate with input out, and output out_n
assign out_n = ~out; // Step 4b: NOT gate with input out

// No explicit code is needed for Step 5, as the connections are implicit in the assignments

endmodule