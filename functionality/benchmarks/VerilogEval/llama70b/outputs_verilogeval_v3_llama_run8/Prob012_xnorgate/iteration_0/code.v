// Step 1: Define the module interface
module TopModule(
    input  a,  // input port a
    input  b,  // input port b
    output out  // output port out
);

// Step 2: Determine the XNOR gate logic
// An XNOR gate produces an output of 1 when both inputs are the same (both 0 or both 1)
// This can be implemented using the equality operator (==) or the XOR operator (^) with an inverter (!)

// Step 3: Implement the XNOR gate logic in Verilog
// Using the equality operator (==) to check if inputs are the same
// assign out = (a == b);  // Alternative implementation

// Using the XOR operator (^) with an inverter (!) to implement XNOR
// Step 4: Assign the output
assign out = !(a ^ b);  // Implementing XNOR using XOR and inverter

endmodule