// Module Declaration
module TopModule (
    input a,    // Input port 'a'
    input b,    // Input port 'b'
    output out  // Output port 'out'
);

// Step 2: Internal Logic
// Implement the logical AND operation on the inputs 'a' and 'b'.
// Assign the result to the output port 'out'.
assign out = a & b;

endmodule // End of module TopModule