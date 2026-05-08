module TopModule(
    input [7:0] a,     // 8-bit input a
    input [7:0] b,     // 8-bit input b
    output [7:0] s,    // 8-bit output sum
    output overflow    // Overflow detection output
);

    // Step 2: Extend Input Bits for Overflow Detection
    wire [8:0] a_extended = {a[7], a};  // Extend a to 9 bits for carry handling
    wire [8:0] b_extended = {b[7], b};  // Extend b to 9 bits for carry handling

    // Step 3: Perform Addition
    wire [8:0] sum_extended = a_extended + b_extended;

    // Step 4: Assign Output Sum
    assign s = sum_extended[7:0];  // Assign the lower 8 bits of sum_extended to s

    // Step 5: Detect Overflow
    // Overflow occurs when the sign bits of a and b are the same,
    // but different from the sign bit of the result.
    assign overflow = (a[7] == b[7]) && (a[7] != sum_extended[7]);

    // Note: No need for an always block as we are using continuous assignments.
endmodule