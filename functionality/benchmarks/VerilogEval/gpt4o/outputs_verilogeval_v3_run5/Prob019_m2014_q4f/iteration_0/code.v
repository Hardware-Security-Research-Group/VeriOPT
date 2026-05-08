module TopModule (
    input in1,      // Step 1: Declare input in1
    input in2,      // Step 1: Declare input in2
    output out      // Step 1: Declare output out
);

    // Step 2: Inversion of in2
    wire n_in2;     // Declare a wire to hold the inverted value of in2
    not (n_in2, in2); // Invert in2 and store the result in n_in2

    // Step 3: AND gate implementation
    wire and_result; // Declare a wire to hold the result of the AND operation
    and (and_result, in1, n_in2); // Perform AND operation on in1 and n_in2

    // Step 4: Output assignment
    assign out = and_result; // Assign the result of the AND gate to the output out

endmodule