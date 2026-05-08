module TopModule (
    input [7:0] a,    // 8-bit input a
    input [7:0] b,    // 8-bit input b
    output [7:0] s,   // 8-bit output sum
    output overflow   // 1-bit output overflow flag
);

    // Step 2: Addition Logic
    // Use a 9-bit wire to store the result of the addition to detect overflow correctly
    wire [8:0] sum_temp;

    // Perform the addition
    assign sum_temp = a + b;

    // Step 3: Output Assignment
    // Assign the lower 8 bits of the sum to the output port 's'
    assign s = sum_temp[7:0];

    // Step 4: Overflow Detection Logic
    // Detect overflow based on the sign bits of the inputs and the sum
    // An overflow occurs if:
    // - Both a and b are positive and sum is negative, or
    // - Both a and b are negative and sum is positive

    assign overflow = (a[7] == b[7]) && (a[7] != sum_temp[7]);

    // Step 5: Assign Overflow
    // The overflow signal is directly assigned based on the detection logic

endmodule