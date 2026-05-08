module TopModule (
    input a,     // Step 1: Declare input port a
    input b,     // Step 1: Declare input port b
    input c,     // Step 1: Declare input port c
    input d,     // Step 1: Declare input port d
    output out,  // Step 1: Declare output port out
    output out_n // Step 1: Declare output port out_n
);

    // Step 2: Declare intermediate wires
    wire and1_out; // Output of the first AND gate
    wire and2_out; // Output of the second AND gate

    // Step 3: AND Gate Logic
    and and_gate1 (and1_out, a, b); // AND gate with inputs a, b
    and and_gate2 (and2_out, c, d); // AND gate with inputs c, d

    // Step 4: OR Gate Logic
    or or_gate (out, and1_out, and2_out); // OR gate with inputs from AND gates

    // Step 5: NOT Gate Logic
    not not_gate (out_n, out); // NOT gate inverting the output 'out'

endmodule