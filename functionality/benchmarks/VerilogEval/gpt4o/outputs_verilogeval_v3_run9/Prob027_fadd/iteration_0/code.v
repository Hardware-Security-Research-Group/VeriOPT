module TopModule(
    input a,    // Step 1: Declare input 'a'
    input b,    // Step 1: Declare input 'b'
    input cin,  // Step 1: Declare input 'cin'
    output cout, // Step 1: Declare output 'cout'
    output sum   // Step 1: Declare output 'sum'
);

    // Step 3: Implement logic for Sum
    // Sum is calculated using XOR operation on all three inputs
    assign sum = a ^ b ^ cin; // Formula: sum = a ^ b ^ cin

    // Step 3: Implement logic for Carry-out
    // Carry-out is calculated using the majority function
    assign cout = (a & b) | (b & cin) | (a & cin); // Formula: cout = (a & b) | (b & cin) | (a & cin)

    // Step 4: Assign the calculated values to outputs
    // This is already done within the assign statements above

endmodule