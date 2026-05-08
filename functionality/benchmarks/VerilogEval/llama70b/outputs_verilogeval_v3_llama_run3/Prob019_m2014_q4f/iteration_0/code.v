// Step 1: Declare the module TopModule with the specified input and output ports.
module TopModule(
    input in1, // input port in1
    input in2, // input port in2
    output out  // output port out
);

    // Step 2: Implement the AND gate with the in2 input having a bubble.
    // The bubble on the in2 input implies that the input to the AND gate should be the inverse of in2.
    // This can be achieved by using a NOT operator (~) on the in2 input before it goes into the AND gate.
    // The AND operation can be implemented using the bitwise AND operator (&) in Verilog.
    // First, invert the in2 input to implement the bubble.
    wire in2_bubbled; // wire to hold the inverted in2 input
    assign in2_bubbled = ~in2; // invert in2 to implement the bubble
    
    // Next, perform the AND operation between in1 and the inverted in2.
    wire and_result; // wire to hold the result of the AND operation
    assign and_result = in1 & in2_bubbled; // perform the AND operation
    
    // Step 3: Assign the output of the AND gate to the out port.
    // This step assigns the result of the AND operation to the out port.
    assign out = and_result; // assign the AND result to the out port

endmodule