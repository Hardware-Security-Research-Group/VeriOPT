// Step 1: Declare the module
module TopModule(
    input in, // Input port
    output out // Output port
);

// Step 2: Assign output
// Assign output port to the same value as the input port combinationally
assign out = in;

endmodule