// Step 1: Define the module interface
module TopModule(
    input in1,  // input 1
    input in2,  // input 2
    output out  // output
);

// Step 2: Implement the AND gate with a bubble on the in2 input
// Invert the in2 input to account for the bubble
wire in2_bubbled;  // wire to hold the inverted in2 value
// Implementation step 2a: Invert the in2 input
assign in2_bubbled = ~in2;  // invert the in2 input

// Step 2b: Implement the AND gate
wire and_output;  // wire to hold the output of the AND gate
// Implementation step 2b: Perform the AND operation
assign and_output = in1 & in2_bubbled;  // AND gate with in2 inverted

// Step 3: Assign the output of the AND gate to the out port
// Implementation step 3: Assign the AND output to the out port
assign out = and_output;  // assign the AND output to the out port

endmodule