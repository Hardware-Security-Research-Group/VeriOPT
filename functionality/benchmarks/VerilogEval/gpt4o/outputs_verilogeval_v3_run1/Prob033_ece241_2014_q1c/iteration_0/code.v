module TopModule (
    input [7:0] a,       // 8-bit input a
    input [7:0] b,       // 8-bit input b
    output [7:0] s,      // 8-bit output sum
    output overflow      // 1-bit output overflow flag
);

    // Step 2: Perform Addition
    // Use a 9-bit wire to store the result of a + b for overflow detection
    wire [8:0] sum_temp;
    assign sum_temp = a + b;

    // Step 3: Assign the Sum
    // Assign the lower 8 bits of sum_temp to output s
    assign s = sum_temp[7:0];

    // Step 4: Detect Overflow
    // Overflow occurs when the sign bit of a and b are the same but differ from the sign bit of the sum
    assign overflow = (a[7] == b[7]) && (a[7] != sum_temp[7]);

endmodule