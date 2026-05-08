// Step 1: Declare the module TopModule with input ports a, b, cin, and output ports cout, sum.
module TopModule(
    input  a, 
    input  b, 
    input  cin, 
    output cout, 
    output sum
);

// Step 2: Implement the full adder logic using bitwise operations.
// Step 2a: Calculate the sum as the XOR of a, b, and cin.
assign sum = a ^ b ^ cin; // XOR operation to calculate the sum

// Step 2b: Calculate the carry-out as the OR of (a AND b), (a AND cin), and (b AND cin).
assign cout = (a & b) | (a & cin) | (b & cin); // OR operation to calculate the carry-out

// No additional steps are required as this is a combinational circuit.

endmodule