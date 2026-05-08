module TopModule (
    input a,        // Step 1: Define input port 'a'
    input b,        // Step 1: Define input port 'b'
    output sum,     // Step 1: Define output port 'sum'
    output cout     // Step 1: Define output port 'cout'
);

    // Step 2: Implement logic for sum using XOR gate
    assign sum = a ^ b;  // XOR operation for sum of 'a' and 'b'

    // Step 2: Implement logic for carry-out using AND gate
    assign cout = a & b; // AND operation for carry-out of 'a' and 'b'

endmodule // Step 3: End of module 'TopModule'