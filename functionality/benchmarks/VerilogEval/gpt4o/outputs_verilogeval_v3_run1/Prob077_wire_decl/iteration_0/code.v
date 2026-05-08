module TopModule(
    input a, 
    input b, 
    input c, 
    input d, 
    output out, 
    output out_n
);

// Step 2: Declare Internal Wires
wire and1_out; // Intermediate wire for first AND gate output
wire and2_out; // Intermediate wire for second AND gate output

// Step 3a: Implement the first AND gate
and and_gate1 (
    .a(a), 
    .b(b), 
    .y(and1_out) // Connect output to first intermediate wire
);

// Step 3b: Implement the second AND gate
and and_gate2 (
    .a(c), 
    .b(d), 
    .y(and2_out) // Connect output to second intermediate wire
);

// Step 3c: Implement the OR gate
or or_gate (
    .a(and1_out), 
    .b(and2_out), 
    .y(out) // Connect output to 'out'
);

// Step 3d: Implement the NOT gate
not not_gate (
    .a(out), 
    .y(out_n) // Connect output to 'out_n'
);

endmodule