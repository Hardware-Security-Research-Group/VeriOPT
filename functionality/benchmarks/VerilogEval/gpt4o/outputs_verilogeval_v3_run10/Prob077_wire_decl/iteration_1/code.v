module TopModule (
    input a,    // Step 1: Declare input port a
    input b,    // Step 1: Declare input port b
    input c,    // Step 1: Declare input port c
    input d,    // Step 1: Declare input port d
    output out, // Step 1: Declare output port out
    output out_n // Step 1: Declare output port out_n
);

    // Step 2: Declare intermediate wires
    wire and1_out; // Intermediate wire for the output of the first AND gate
    wire and2_out; // Intermediate wire for the output of the second AND gate

    // Step 3: Implement First Layer of Logic
    // Step 3a: AND gate with inputs a and b
    // Fix: Use positional connections for the AND gate
    and and_gate1 (and1_out, a, b);

    // Step 3b: AND gate with inputs c and d
    // Fix: Use positional connections for the AND gate
    and and_gate2 (and2_out, c, d);

    // Step 4: Implement Second Layer of Logic
    // Step 4a: OR gate with inputs from both AND gate outputs
    // Fix: Use positional connections for the OR gate
    or or_gate (out, and1_out, and2_out);

    // Step 5: Implement the NOT gate for Inverted Output
    // Step 5a: NOT gate to invert the output of the OR gate
    // Fix: Use positional connections for the NOT gate
    not not_gate (out_n, out);

endmodule