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
    // Instantiate the first AND gate
    and and_gate1 (
        .a(and1_out), // Output connected to and1_out
        .b(a),        // Input connected to a
        .c(b)         // Input connected to b
    );

    // Instantiate the second AND gate
    and and_gate2 (
        .a(and2_out), // Output connected to and2_out
        .b(c),        // Input connected to c
        .c(d)         // Input connected to d
    );

    // Step 4: Second Layer (OR Gate)
    // Instantiate the OR gate
    or or_gate (
        .out(out),        // Output connected to out
        .a(and1_out),     // Input connected to and1_out
        .b(and2_out)      // Input connected to and2_out
    );

    // Step 5: Inverted Output
    // Instantiate the NOT gate
    not not_gate (
        .out(out_n),      // Output connected to out_n
        .a(out)           // Input connected to out
    );

endmodule