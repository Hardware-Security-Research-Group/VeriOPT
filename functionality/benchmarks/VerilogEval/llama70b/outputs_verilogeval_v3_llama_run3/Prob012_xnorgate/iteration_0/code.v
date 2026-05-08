// step1: Declare the module TopModule with the specified input and output ports.
module TopModule(
    // a. The module should have two input ports, a and b, which are both one-bit wide.
    input a,
    input b,
    // b. The module should have one output port, out, which is also one-bit wide.
    output out
);

// step2: Implement the XNOR logic inside the module.
// a. The XNOR gate can be implemented using the logical equality operator (==) or by using the bitwise XOR operator (^) and then inverting the result.
// b. The output out should be assigned the result of the XNOR operation between inputs a and b.
// step3: Write the Verilog code to implement the XNOR logic.
// a. Use the assign statement or an always block to assign the output out based on the XNOR operation.
// b. Ensure that the module is named TopModule and that the input and output ports match the specified interface.
assign out = ~(a ^ b); // Using the XOR operator and inverting the result

endmodule