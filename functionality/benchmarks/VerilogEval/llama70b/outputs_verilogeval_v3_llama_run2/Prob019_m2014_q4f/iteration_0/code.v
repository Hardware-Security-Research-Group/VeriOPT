module TopModule(
    input in1,
    input in2,
    output out
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration)

// Step 2: Implement the AND gate with a bubble on the in2 input
// Create a bubble on the in2 input using the bitwise NOT operator (~)
// Implement the AND gate using the bitwise AND operator (&)
// Step 2a: Create a bubble on the in2 input
wire inverted_in2;
assign inverted_in2 = ~in2; // Create a bubble on the in2 input

// Step 2b: Implement the AND gate
// Use the bitwise AND operator (&) to implement the AND gate
wire and_output;
assign and_output = in1 & inverted_in2; // Implement the AND gate

// Step 3: Assign the output of the AND gate to the out port
// Use a continuous assignment statement to assign the output of the AND gate to the out port
assign out = and_output; // Assign the output of the AND gate to the out port

endmodule