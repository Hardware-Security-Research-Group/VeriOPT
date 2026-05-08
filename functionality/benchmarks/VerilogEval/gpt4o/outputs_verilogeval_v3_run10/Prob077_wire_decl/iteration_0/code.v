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
    and and_gate1 (
        .a(a), 
        .b(b), 
        .y(and1_out)
    );

    // Step 3b: AND gate with inputs c and d
    and and_gate2 (
        .a(c), 
        .b(d), 
        .y(and2_out)
    );

    // Step 4: Implement Second Layer of Logic
    // Step 4a: OR gate with inputs from both AND gate outputs
    or or_gate (
        .a(and1_out), 
        .b(and2_out), 
        .y(out)
    );

    // Step 5: Implement the NOT gate for Inverted Output
    // Step 5a: NOT gate to invert the output of the OR gate
    not not_gate (
        .a(out), 
        .y(out_n)
    );

endmodule