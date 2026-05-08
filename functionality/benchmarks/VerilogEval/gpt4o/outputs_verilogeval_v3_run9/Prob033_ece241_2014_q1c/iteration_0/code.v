module TopModule (
    input [7:0] a,        // Step 1: Declare input 'a' (8 bits)
    input [7:0] b,        // Step 1: Declare input 'b' (8 bits)
    output [7:0] s,       // Step 1: Declare output 's' (8 bits)
    output overflow       // Step 1: Declare output 'overflow' (1 bit)
);

    wire [8:0] sum_internal; // Step 2: Intermediate signal to hold the 9-bit sum

    // Step 2: Calculate the 9-bit sum of 'a' and 'b'
    assign sum_internal = a + b; 

    // Step 3: Assign the lower 8 bits of the sum to 's'
    assign s = sum_internal[7:0];

    // Step 4: Detect overflow
    // Overflow occurs if the sign bits of 'a' and 'b' are the same, but differ from the sign bit of 's'
    assign overflow = (a[7] == b[7]) && (s[7] != a[7]);

endmodule