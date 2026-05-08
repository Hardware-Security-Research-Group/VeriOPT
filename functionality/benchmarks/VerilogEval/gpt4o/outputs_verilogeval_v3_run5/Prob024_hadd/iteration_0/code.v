// Step 1: Declare the Module
module TopModule (
    input a,    // Input bit a
    input b,    // Input bit b
    output sum, // Output bit sum
    output cout // Output bit carry-out (cout)
);

// Step 2: Implement the Logic

// Define 'sum' as the XOR of inputs 'a' and 'b'
// This gives the sum of the half adder
assign sum = a ^ b;

// Define 'cout' as the AND of inputs 'a' and 'b'
// This gives the carry-out of the half adder
assign cout = a & b;

// Step 3: Finalize the Module
endmodule