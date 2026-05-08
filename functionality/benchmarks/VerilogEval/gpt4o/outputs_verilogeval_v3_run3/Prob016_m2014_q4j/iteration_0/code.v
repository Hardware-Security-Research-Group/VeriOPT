module FullAdder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Sum bit calculation
    assign sum = a ^ b ^ cin;
    // Carry-out calculation
    assign cout = (a & b) | (cin & (a ^ b));
endmodule

module TopModule(
    input [3:0] x,    // 4-bit input x
    input [3:0] y,    // 4-bit input y
    output [4:0] sum  // 5-bit output sum to include overflow
);
    // Step 2: Create wires to hold carry bits between full adders
    wire [3:0] carry;

    // Step 3: Instantiate full adders for each bit
    FullAdder fa0 (
        .a(x[0]),
        .b(y[0]),
        .cin(1'b0),          // Initial carry-in is 0
        .sum(sum[0]),
        .cout(carry[0])
    );

    FullAdder fa1 (
        .a(x[1]),
        .b(y[1]),
        .cin(carry[0]),      // Carry from previous stage
        .sum(sum[1]),
        .cout(carry[1])
    );

    FullAdder fa2 (
        .a(x[2]),
        .b(y[2]),
        .cin(carry[1]),      // Carry from previous stage
        .sum(sum[2]),
        .cout(carry[2])
    );

    FullAdder fa3 (
        .a(x[3]),
        .b(y[3]),
        .cin(carry[2]),      // Carry from previous stage
        .sum(sum[3]),
        .cout(sum[4])        // Final carry-out is the overflow bit
    );

    // Step 5: The sum is already assigned through the full adders
    // sum[4] serves as the overflow bit
endmodule