module TopModule(
    input  a,    // Input port a
    input  b,    // Input port b
    input  c,    // Input port c
    input  d,    // Input port d
    output out,  // Output port out
    output out_n // Inverted output port out_n
);

    // Step 2: Declare intermediate wires
    wire and1_out; // Wire for first AND gate output
    wire and2_out; // Wire for second AND gate output

    // Step 3: First Layer (AND Gates)
    // Implement first AND gate with inputs a and b
    assign and1_out = a & b; // Assign result to and1_out

    // Implement second AND gate with inputs c and d
    assign and2_out = c & d; // Assign result to and2_out

    // Step 4: Second Layer (OR Gate)
    // Implement OR gate with inputs and1_out and and2_out
    assign out = and1_out | and2_out; // Assign result to out

    // Step 5: Inverted Output (NOT Gate)
    // Implement NOT gate with input out
    assign out_n = ~out; // Assign result to out_n

    // Step 6: Finalize the Module
    // Ensure all connections and assignments are complete

endmodule