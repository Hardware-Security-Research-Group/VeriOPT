module TopModule (
    input [7:0] a,     // Step 1: Declare 8-bit input a
    input [7:0] b,     // Step 1: Declare 8-bit input b
    output [7:0] s,    // Step 1: Declare 8-bit output s
    output overflow    // Step 1: Declare 1-bit output overflow
);

    // Step 2: Declare an internal wire to hold the sum of a and b
    wire [7:0] sum;

    // Step 3: Add the inputs a and b and assign the result to sum
    assign sum = a + b;

    // Step 4: Implement overflow detection logic
    // Overflow occurs if the sign bit of a and b are the same,
    // and the sign bit of sum is different from the sign bit of a
    assign overflow = (a[7] == b[7]) && (sum[7] != a[7]);

    // Step 5: Assign sum to s
    assign s = sum;

endmodule