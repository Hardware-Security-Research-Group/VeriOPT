module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    output out,
    output out_n
);

// Step 1: Module Declaration
// The module TopModule is declared with the specified input and output ports.

// Step 2: Wire Declaration
// Declare two intermediate wires to connect the AND gates to the OR gate.
wire and_out1;
wire and_out2;

// Step 3: AND Gate Implementation
// Implement the two AND gates:
// One AND gate with inputs a and b, and output and_out1.
assign and_out1 = a & b; // AND operation between a and b

// Another AND gate with inputs c and d, and output and_out2.
assign and_out2 = c & d; // AND operation between c and d

// Step 4: OR Gate Implementation
// Implement the OR gate with inputs and_out1 and and_out2, and output out.
assign out = and_out1 | and_out2; // OR operation between and_out1 and and_out2

// Step 5: NOT Gate Implementation
// Implement the NOT gate with input out, and output out_n.
assign out_n = ~out; // NOT operation on out

// Step 6: Output Assignments
// The output of the OR gate is already assigned to the output port out,
// and the output of the NOT gate is already assigned to the output port out_n.

endmodule