module TopModule (
    input in1,   // Step 1: Declare input port in1
    input in2,   // Step 1: Declare input port in2
    output out   // Step 1: Declare output port out
);

    // Step 2: Declare internal signal to hold the inverted value of in2
    wire in2_not;

    // Step 3: Implement NOT gate to invert in2
    not(in2_not, in2);

    // Step 3: Implement AND gate with in1 and inverted in2
    and(out, in1, in2_not);

endmodule