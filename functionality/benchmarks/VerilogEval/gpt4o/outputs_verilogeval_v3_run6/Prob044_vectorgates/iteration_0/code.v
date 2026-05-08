module TopModule(
    input [2:0] a,             // 3-bit input a
    input [2:0] b,             // 3-bit input b
    output [2:0] out_or_bitwise, // 3-bit output for bitwise OR
    output out_or_logical,     // 1-bit output for logical OR
    output [5:0] out_not       // 6-bit output for NOT operation
);

    // Step 2: Implement Bitwise OR Operation
    // Compute the bitwise OR of inputs a and b
    assign out_or_bitwise = a | b;

    // Step 3: Implement Logical OR Operation
    // Compute the logical OR of inputs a and b
    assign out_or_logical = |(a | b);

    // Step 4: Implement NOT Operation
    // Compute the NOT of input a and input b
    wire [2:0] not_a = ~a;
    wire [2:0] not_b = ~b;

    // Concatenate the NOT results: NOT of b in the upper half, NOT of a in the lower half
    assign out_not = {not_b, not_a};

endmodule