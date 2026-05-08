// Step 1 - Declare the Module
module TopModule (
    input a,      // Input port 'a'
    input b,      // Input port 'b'
    output out    // Output port 'out'
);

// Step 2 - Implement the XNOR Operation
// Perform XNOR operation using the assign statement
// The XNOR operation is done using the ~^ operator in Verilog
assign out = ~(a ^ b);

// Step 3 - End the Module
endmodule