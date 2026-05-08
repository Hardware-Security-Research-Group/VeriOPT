// Implementation Step 1: Declare the module TopModule with the specified input and output ports.
module TopModule(
    input in1,  // 1-bit input port
    input in2,  // 1-bit input port
    output out   // 1-bit output port
);

// Implementation Step 2: Implement the AND gate with the in2 input having a bubble.
// This means that the in2 input should be inverted before being connected to the AND gate.
wire in2_bubbled;  // wire to hold the inverted in2 value
assign in2_bubbled = ~in2;  // invert the in2 input

// Implementation Step 3: Assign the output of the AND gate to the out port.
// The AND gate can be implemented using the logical AND operator (&) in Verilog.
assign out = in1 & in2_bubbled;  // AND gate with in2 input bubbled

endmodule