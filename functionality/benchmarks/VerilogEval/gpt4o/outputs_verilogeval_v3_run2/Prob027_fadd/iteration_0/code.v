module TopModule (
    input a,
    input b,
    input cin,
    output cout,
    output sum
);

    // Step 3: Calculate Sum
    // Using XOR gates to calculate the sum: sum = a XOR b XOR cin
    assign sum = a ^ b ^ cin;

    // Step 4: Calculate Carry-Out
    // Using AND and OR gates to calculate the carry-out:
    // cout = (a AND b) OR (b AND cin) OR (cin AND a)
    assign cout = (a & b) | (b & cin) | (cin & a);

endmodule