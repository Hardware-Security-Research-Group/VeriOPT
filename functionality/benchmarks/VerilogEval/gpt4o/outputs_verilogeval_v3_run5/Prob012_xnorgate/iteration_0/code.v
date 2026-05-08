module TopModule (
    input a,    // Step 1: Declare input port 'a'
    input b,    // Step 1: Declare input port 'b'
    output out  // Step 1: Declare output port 'out'
);

// Step 2: Implement XNOR logic
// The XNOR operation is performed using the ~^ operator or by negating the XOR operation
assign out = a ~^ b; // Step 3: Assign the result of XNOR to the output 'out'

endmodule