module TopModule (
    input  a,      // Input bit a
    input  b,      // Input bit b
    input  cin,    // Input carry-in bit
    output cout,   // Output carry-out bit
    output sum     // Output sum bit
);

// Step 2: Implement the Sum Logic
// Calculate the sum using XOR operations
assign sum = a ^ b ^ cin; // XOR operation to calculate sum

// Step 3: Implement the Carry-out Logic
// Calculate the carry-out using AND and OR operations
assign cout = (a & b) | (b & cin) | (cin & a); // Logic for carry-out

endmodule