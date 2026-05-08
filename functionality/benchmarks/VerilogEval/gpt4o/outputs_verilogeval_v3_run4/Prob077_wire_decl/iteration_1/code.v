module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n
);

    // Step 2: Declare two intermediate wires
    wire and1_out; // Output of the first AND gate
    wire and2_out; // Output of the second AND gate

    // Step 3: First Layer (AND Gates)
    // Fix: Correct the AND gate instantiation to use ordered connections
    and and_gate1 (and1_out, a, b); // Ordered connection: output first, then inputs

    // Fix: Correct the AND gate instantiation to use ordered connections
    and and_gate2 (and2_out, c, d); // Ordered connection: output first, then inputs

    // Step 4: Second Layer (OR Gate)
    // Fix: Correct the OR gate instantiation to use ordered connections
    or or_gate (out, and1_out, and2_out); // Ordered connection: output first, then inputs

    // Step 5: Inverted Output
    // Fix: Correct the NOT gate instantiation to use ordered connections
    not not_gate (out_n, out); // Ordered connection: output first, then input

endmodule