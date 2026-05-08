module TopModule (
    input  in1,   // Step 1: Declare input port in1
    input  in2,   // Step 1: Declare input port in2
    output out    // Step 1: Declare output port out
);

// Step 2: Implement the Logic for the AND Gate with a Bubble
// Create an inverted version of in2
wire in2_inverted;
assign in2_inverted = ~in2; // Invert in2 to apply bubble

// Step 2: Use an AND gate to combine in1 and the inverted in2
assign out = in1 & in2_inverted; // AND gate operation

// Step 3: Assign the Output
// The result of the AND gate is directly assigned to out

endmodule // Step 4: End the Module