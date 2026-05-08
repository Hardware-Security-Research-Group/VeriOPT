// 4-bit Comparator Module
// Module Name: comparator_4bit
// This module compares two 4-bit inputs and determines whether the first input is greater than, equal to, or less than the second input.

module comparator_4bit(
    input [3:0] a, // First 4-bit input
    input [3:0] b, // Second 4-bit input
    output gt,     // Output is '1' if a > b
    output eq,     // Output is '1' if a == b
    output lt      // Output is '1' if a < b
);

    // Step 2: Compare Each Bit of the Inputs
    // The comparison starts from the most significant bit (MSB) to the least significant bit (LSB).

    // Step 3: Determine Conditions for Outputs

    // Calculate if 'a' is greater than 'b'
    assign gt = (a > b);

    // Calculate if 'a' is equal to 'b'
    assign eq = (a == b);

    // Calculate if 'a' is less than 'b'
    assign lt = (a < b);

    // Step 4: Ensure Mutually Exclusive Outputs
    // The above logic inherently ensures that the outputs are mutually exclusive
    // because only one of the conditions a > b, a == b, or a < b can be true.

endmodule