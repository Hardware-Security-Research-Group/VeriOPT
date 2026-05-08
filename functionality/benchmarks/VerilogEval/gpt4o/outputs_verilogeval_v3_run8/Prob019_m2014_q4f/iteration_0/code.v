module TopModule (
    input in1,    // Step 1: Declare input port in1
    input in2,    // Step 1: Declare input port in2
    output out    // Step 1: Declare output port out
);

    // Step 3: Internal signal declaration
    wire in2_inverted;  // Intermediate wire to hold the inverted value of in2

    // Step 4: Logic Implementation
    // Substep 4a: Invert the in2 input signal
    assign in2_inverted = ~in2;

    // Substep 4b: Perform the AND operation between in1 and the inverted in2
    assign out = in1 & in2_inverted;

    // Step 5: The result of the AND operation is directly assigned to the output 'out'

endmodule