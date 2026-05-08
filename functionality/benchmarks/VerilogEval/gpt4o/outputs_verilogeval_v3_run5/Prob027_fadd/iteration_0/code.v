module TopModule (
    input a,      // First input bit
    input b,      // Second input bit
    input cin,    // Carry-in bit
    output sum,   // Sum of inputs and carry-in
    output cout   // Carry-out bit
);

    // Step 2: Compute the Sum
    // Using XOR operation to calculate the sum of a, b, and cin
    assign sum = a ^ b ^ cin; // XOR operation for sum

    // Step 3: Compute the Carry-Out
    // Using AND and OR operations to calculate the carry-out
    // Carry-out is high if at least two of the inputs are high
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out logic

// Step 4: Module End
endmodule