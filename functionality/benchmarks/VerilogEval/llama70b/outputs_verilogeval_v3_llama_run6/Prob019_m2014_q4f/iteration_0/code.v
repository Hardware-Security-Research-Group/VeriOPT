module TopModule(
    input  in1,
    input  in2,
    output out
);

// Step 1: Define the module interface
// a. Declare the module name as TopModule (already done)
// b. Declare the input ports in1 and in2 (already done)
// c. Declare the output port out (already done)

// Step 2: Implement the AND gate with inverted input
// a. Invert the in2 signal using the NOT operator (~)
wire inverted_in2 = ~in2; // Invert the in2 signal
// b. Implement the AND gate using the AND operator (&) with the in1 signal and the inverted in2 signal
wire and_output = in1 & inverted_in2; // Implement the AND gate

// Step 3: Assign the output
// a. Assign the output of the AND gate to the out port
assign out = and_output; // Assign the output of the AND gate to the out port

endmodule