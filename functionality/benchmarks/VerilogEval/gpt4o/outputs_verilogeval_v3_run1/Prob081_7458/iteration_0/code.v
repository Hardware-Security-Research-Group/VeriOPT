module TopModule(
    input p1a,
    input p1b,
    input p1c,
    input p1d,
    input p1e,
    input p1f,
    input p2a,
    input p2b,
    input p2c,
    input p2d,
    output p1y,
    output p2y
);

    // Step 2: Declare Internal Wires (Optional)
    wire and1_out; // Output of the first 3-input AND gate
    wire and2_out; // Output of the second 3-input AND gate
    wire and3_out; // Output of the first 2-input AND gate
    wire and4_out; // Output of the second 2-input AND gate

    // Step 3: Implement the AND Gates
    // 3a: Implement first 3-input AND gate for p1y
    assign and1_out = p1a & p1b & p1c;

    // 3b: Implement second 3-input AND gate for p1y
    assign and2_out = p1d & p1e & p1f;

    // 3c: Implement first 2-input AND gate for p2y
    assign and3_out = p2a & p2b;

    // 3d: Implement second 2-input AND gate for p2y
    assign and4_out = p2c & p2d;

    // Step 4: Implement the OR Gates
    // 4a: OR the outputs of the two 3-input AND gates for p1y
    assign p1y = and1_out | and2_out;

    // 4b: OR the outputs of the two 2-input AND gates for p2y
    assign p2y = and3_out | and4_out;

endmodule