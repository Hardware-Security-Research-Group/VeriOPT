// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input a,  // Input port a
    input b,  // Input port b
    output out  // Output port out
);

// Step 2: Implement the XNOR logic
// An XNOR gate produces an output of 1 if both inputs are the same (either both 0 or both 1), and 0 if the inputs are different
// This can be achieved using a simple logical expression in Verilog
// Using the equality operator (==) to simplify the XNOR operation
assign out = (a == b);  // Continuous assignment to implement the XNOR logic

// No need for an always block in this case since we're using a continuous assignment

endmodule