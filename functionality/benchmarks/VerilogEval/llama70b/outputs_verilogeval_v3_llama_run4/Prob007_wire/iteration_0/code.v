// step1: Declare the module TopModule with input and output ports as specified in the ports statement.
module TopModule(
    // input port
    input in,
    // output port
    output out
);

// step2: Inside the module, assign the input signal "in" to the output signal "out" to implement the wire-like behavior.
// This is a simple assignment statement that connects the input to the output.
assign out = in; // Implementing the wire-like behavior by assigning input to output

endmodule