module TopModule (
    input a,     // Input bit a
    input b,     // Input bit b
    input cin,   // Carry-in bit
    output cout, // Carry-out bit
    output sum   // Sum bit
);

    // Step 2: Logic for Sum
    // Calculate the sum using XOR operation
    // sum = a XOR b XOR cin
    assign sum = a ^ b ^ cin;

    // Step 3: Logic for Carry-Out
    // Calculate the carry-out using the formula:
    // cout = (a AND b) OR (b AND cin) OR (a AND cin)
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule