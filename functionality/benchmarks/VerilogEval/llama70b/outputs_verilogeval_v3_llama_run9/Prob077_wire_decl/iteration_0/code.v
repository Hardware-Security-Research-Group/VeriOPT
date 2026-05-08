// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input  a,  // input a
    input  b,  // input b
    input  c,  // input c
    input  d,  // input d
    output out,  // output out
    output out_n  // output out_n
);

// Step 2: Declare two intermediate wires to connect the AND and OR gates
wire and_out1;  // wire to connect the first AND gate to the OR gate
wire and_out2;  // wire to connect the second AND gate to the OR gate

// Step 3: Implement the first layer of the circuit (two AND gates)
// The first AND gate should have inputs a and b, and output and_out1
assign and_out1 = a & b;  // implementation of the first AND gate
// The second AND gate should have inputs c and d, and output and_out2
assign and_out2 = c & d;  // implementation of the second AND gate

// Step 4: Implement the second layer of the circuit (OR gate and NOT gate)
// The OR gate should have inputs and_out1 and and_out2, and output out
assign out = and_out1 | and_out2;  // implementation of the OR gate
// The NOT gate should have input out, and output out_n
assign out_n = ~out;  // implementation of the NOT gate

// Step 5: Assign the outputs of the gates to the corresponding wires
// (already done in the above steps)

endmodule