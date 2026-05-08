module TopModule (
    input a,    // Input port a
    input b,    // Input port b
    input c,    // Input port c
    input d,    // Input port d
    output out, // Output port out
    output out_n // Output port out_n
);

    // Step 2: Declare Intermediate Wires
    wire and1_out; // Intermediate wire for first AND gate output
    wire and2_out; // Intermediate wire for second AND gate output

    // Step 3: Implement the First Layer of Gates
    // 3a: AND gate for inputs a and b
    assign and1_out = a & b;

    // 3b: AND gate for inputs c and d
    assign and2_out = c & d;

    // Step 4: Implement the Second Layer of Gates
    // 4a: OR gate to combine and1_out and and2_out
    assign out = and1_out | and2_out;

    // Step 5: Implement the Inverted Output
    // 5a: NOT gate to invert out
    assign out_n = ~out;

endmodule