module FullAdder (
    input a,     // Input bit from x
    input b,     // Input bit from y
    input cin,   // Carry-in bit
    output sum,  // Sum output
    output cout  // Carry-out output
);
    // Full adder logic
    assign sum = a ^ b ^ cin;                  // Sum calculation
    assign cout = (a & b) | (cin & (a ^ b));  // Carry-out calculation
endmodule

module TopModule (
    input [3:0] x,   // 4-bit input x
    input [3:0] y,   // 4-bit input y
    output [4:0] sum // 5-bit output sum (including overflow)
);
    // Internal wire declarations for carry bits
    wire [3:0] carry;

    // Step 2: Implement Full Adders for each bit position
    // Connect carry-out of one stage to carry-in of the next stage

    // Full adder for bit 0
    FullAdder fa0 (
        .a(x[0]),
        .b(y[0]),
        .cin(1'b0),  // No carry-in for the first adder
        .sum(sum[0]),
        .cout(carry[0])
    );

    // Full adder for bit 1
    FullAdder fa1 (
        .a(x[1]),
        .b(y[1]),
        .cin(carry[0]), // Carry from previous stage
        .sum(sum[1]),
        .cout(carry[1])
    );

    // Full adder for bit 2
    FullAdder fa2 (
        .a(x[2]),
        .b(y[2]),
        .cin(carry[1]), // Carry from previous stage
        .sum(sum[2]),
        .cout(carry[2])
    );

    // Full adder for bit 3
    FullAdder fa3 (
        .a(x[3]),
        .b(y[3]),
        .cin(carry[2]), // Carry from previous stage
        .sum(sum[3]),
        .cout(carry[3]) // This will be the overflow bit
    );

    // Step 4: Include Overflow Bit
    // Assign overflow bit to sum[4]
    assign sum[4] = carry[3];
endmodule