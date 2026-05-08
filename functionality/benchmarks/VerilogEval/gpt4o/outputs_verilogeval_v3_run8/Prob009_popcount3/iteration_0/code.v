module TopModule (
    input [2:0] in,  // Step 1: Declare the module 'TopModule' with a 3-bit input 'in'
    output [1:0] out // Step 1: Declare the 2-bit output 'out' to hold the population count
);

    // Step 2: Implement the population count logic
    // Calculate the number of '1's in the 3-bit input 'in'
    assign out = in[0] + in[1] + in[2]; // Add the bits of 'in' to get the count of '1's

    // Step 3: Assign the result to the output 'out'
    // The result of the addition directly provides the number of '1's in 'in'
    // which is assigned to 'out'. Since 'out' is 2 bits, it can represent counts from 0 to 3.

endmodule