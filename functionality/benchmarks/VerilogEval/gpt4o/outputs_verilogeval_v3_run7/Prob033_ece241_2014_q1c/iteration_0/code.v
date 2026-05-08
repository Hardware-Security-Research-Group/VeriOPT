module TopModule(
    input  [7:0] a,       // 8-bit input a
    input  [7:0] b,       // 8-bit input b
    output [7:0] s,       // 8-bit output sum
    output overflow       // 1-bit output indicating overflow
);

    // Step 2: Perform Addition
    wire [8:0] sum;        // 9-bit wire to hold the result of addition to capture carry
    assign sum = a + b;    // 2a. Perform the addition and store in a wider wire

    // Step 3: Detect Overflow
    // 3a & 3b: Check if the MSB of operands are the same and different from the result's MSB
    assign overflow = (a[7] == b[7]) && (s[7] != a[7]);

    // Step 4: Assign Outputs
    assign s = sum[7:0];   // 4a. Assign lower 8 bits of the result to output s

endmodule