// Step 1: Module Declaration
module TopModule (
    // Step 2: Input and Output Ports
    input a,    // Input port 'a'
    input b,    // Input port 'b'
    output out  // Output port 'out'
);

// Step 3: XNOR Logic Implementation
// Implement the XNOR operation using bitwise XOR and NOT operators
assign out = ~(a ^ b); // XNOR operation: not(a xor b)

// Step 4: Assign Output
// The result of the XNOR operation is directly assigned to 'out'

endmodule