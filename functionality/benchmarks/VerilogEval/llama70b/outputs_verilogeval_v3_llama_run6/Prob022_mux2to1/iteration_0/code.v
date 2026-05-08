module TopModule(
    input  a,
    input  b,
    input  sel,
    output out
);

// step1- Declare the module TopModule with input and output ports as specified in the ports statement.
// a. The module should have four ports: a, b, sel, and out.
// b. The ports a, b, and sel are input ports, and out is an output port.

// step2- Inside the module, implement the logic for the 2-to-1 multiplexer.
// a. Use the sel signal to determine which input to select.
// b. When sel is 0, the output out should be equal to the input a.
// c. When sel is 1, the output out should be equal to the input b.

// step3- Implement the logic using Verilog's conditional statements or operators.
// a. Use the if-else statement or the ternary operator to implement the multiplexer logic.
// b. Assign the selected input to the output out.
assign out = (sel == 1'b0) ? a : b; // Using ternary operator to implement the multiplexer logic

// step4- Ensure the module is named 'TopModule' and the ports are correctly connected.
// The module is already named 'TopModule' and the ports are correctly connected.

endmodule