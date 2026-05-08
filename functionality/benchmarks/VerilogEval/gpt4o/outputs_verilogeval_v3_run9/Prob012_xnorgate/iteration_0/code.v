module TopModule (
    input a,       // Step 1: Declare input port a (1-bit)
    input b,       // Step 1: Declare input port b (1-bit)
    output out     // Step 1: Declare output port out (1-bit)
);

// Step 2: Implement XNOR Logic
// The XNOR operation is performed using the negation of the XOR operation
assign out = ~(a ^ b);

endmodule // Step 3: End Module