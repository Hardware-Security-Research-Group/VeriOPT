module TopModule (
    input  a,      // Step 1: Declare input port a
    input  b,      // Step 1: Declare input port b
    input  c,      // Step 1: Declare input port c
    input  d,      // Step 1: Declare input port d
    output out,    // Step 1: Declare output port out
    output out_n   // Step 1: Declare output port out_n
);

    // Step 2: Declare internal wires for the AND gate outputs
    wire and1_out; // Step 2a: Intermediate wire for first AND gate output
    wire and2_out; // Step 2a: Intermediate wire for second AND gate output

    // Step 3: Implement the first layer (AND Gates)
    assign and1_out = a & b; // Step 3a: AND gate with inputs a and b
    assign and2_out = c & d; // Step 3b: AND gate with inputs c and d

    // Step 4: Implement the second layer (OR Gate)
    assign out = and1_out | and2_out; // Step 4a: OR gate with inputs from the two AND gates

    // Step 5: Implement the inverted output
    assign out_n = ~out; // Step 5a: NOT gate to produce inverted output

endmodule