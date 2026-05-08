// Step 1: Declare the module TopModule with the specified input and output ports
module TopModule(
    input in1,  // input port in1
    input in2,  // input port in2
    output out   // output port out
);

// Step 2: Implement the AND gate with the bubble on the in2 input
// The bubble on the in2 input means that the in2 signal should be inverted before being connected to the AND gate
// Step 3: Write the Verilog code to implement the above steps
// Use the assign statement to implement the AND gate with the inverted in2 input
// Use the ~ operator to invert the in2 signal
// Implement the AND gate using the logical AND operator (&) with the inverted in2 signal and the in1 signal
// Assign the output of the AND gate to the out port
assign out = in1 & (~in2); // Implement the AND gate with the inverted in2 signal

endmodule