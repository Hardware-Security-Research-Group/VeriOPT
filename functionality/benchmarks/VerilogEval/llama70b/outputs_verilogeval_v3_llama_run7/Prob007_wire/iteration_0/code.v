// Step 1: Declare the module
module TopModule(
    // Step 1a: Declare input port in
    input in,
    // Step 1b: Declare output port out
    output out
);

// Step 2: Implement the wire-like behavior
// Step 2a: Assign the input to the output
assign out = in; // This implements the wire-like behavior

endmodule