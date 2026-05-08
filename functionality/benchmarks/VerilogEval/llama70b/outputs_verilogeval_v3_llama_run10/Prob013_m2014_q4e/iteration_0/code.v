// Step 1: Declare the module TopModule with the given interface.
module TopModule(
    // Declare the input ports in1 and in2.
    input in1, 
    input in2, 
    // Declare the output port out.
    output out
);

// Step 2: Implement the NOR gate logic.
// Use the logical NOR operator (~) to implement the NOR gate functionality.
// The expression should evaluate to 1 only if both in1 and in2 are 0.
// Step 3: Assign the output.
// Assign the result of the NOR gate logic to the output port out.
assign out = ~(in1 | in2); // Implementing the NOR gate logic and assigning the output

endmodule