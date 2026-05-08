module TopModule (
    input [7:0] a,     // 8-bit input a
    input [7:0] b,     // 8-bit input b
    output [7:0] s,    // 8-bit output sum
    output overflow    // 1-bit output overflow flag
);

    // Step 2: Addition Operation
    // Perform addition of a and b
    wire [7:0] sum;
    assign sum = a + b;

    // Step 3: Overflow Detection
    // Detect overflow: 
    // Overflow occurs if the sign of a and b are the same, and the sign of sum is different
    assign overflow = (a[7] == b[7]) && (sum[7] != a[7]);

    // Step 4: Output Assignment
    // Assign results to output ports
    assign s = sum;

endmodule