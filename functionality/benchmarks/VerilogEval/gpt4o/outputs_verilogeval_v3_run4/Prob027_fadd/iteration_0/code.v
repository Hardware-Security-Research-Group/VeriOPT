// Full Adder Module: TopModule
// Implements a full adder with inputs a, b, cin and outputs cout, sum

module TopModule (
    input  a,    // First input bit
    input  b,    // Second input bit
    input  cin,  // Carry-in bit
    output cout, // Carry-out bit
    output sum   // Sum bit
);

    // Step 3: Logic Implementation
    // Calculate the sum using XOR operation
    assign sum = a ^ b ^ cin; // sum = a XOR b XOR cin

    // Calculate the carry-out using OR of three AND conditions
    assign cout = (a & b) | (b & cin) | (a & cin); // cout = (a AND b) OR (b AND cin) OR (a AND cin)

endmodule