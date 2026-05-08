module TopModule(
    input in1,    // Step 1: Declare input port in1
    input in2,    // Step 1: Declare input port in2
    output out    // Step 1: Declare output port out
);

    // Step 2: Declare a wire to hold the inverted value of in2
    wire in2_inverted;

    // Step 2: Use a NOT gate to invert in2
    assign in2_inverted = ~in2;

    // Step 3: Use an AND gate to compute the AND of in1 and inverted in2
    assign out = in1 & in2_inverted;

endmodule