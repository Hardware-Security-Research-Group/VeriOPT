module carry_select_adder_32bit(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);

    // Wires for sum and carry of each block
    wire [3:0] sum_0, sum_1, sum_2, sum_3, sum_4, sum_5, sum_6, sum_7;
    wire carry_0, carry_1, carry_2, carry_3, carry_4, carry_5, carry_6, carry_7;

    // Initial carry-in
    wire carry_in_1 = cin;

    // Step 1: Implement Each 4-bit Block
    // Block 0
    carry_select_4bit u0 (
        .a(A[3:0]),
        .b(B[3:0]),
        .c_in(carry_in_1),
        .sum(sum_0),
        .c_out(carry_0)
    );

    // Block 1
    carry_select_4bit u1 (
        .a(A[7:4]),
        .b(B[7:4]),
        .c_in(carry_0),
        .sum(sum_1),
        .c_out(carry_1)
    );

    // Block 2
    carry_select_4bit u2 (
        .a(A[11:8]),
        .b(B[11:8]),
        .c_in(carry_1),
        .sum(sum_2),
        .c_out(carry_2)
    );

    // Block 3
    carry_select_4bit u3 (
        .a(A[15:12]),
        .b(B[15:12]),
        .c_in(carry_2),
        .sum(sum_3),
        .c_out(carry_3)
    );

    // Block 4
    carry_select_4bit u4 (
        .a(A[19:16]),
        .b(B[19:16]),
        .c_in(carry_3),
        .sum(sum_4),
        .c_out(carry_4)
    );

    // Block 5
    carry_select_4bit u5 (
        .a(A[23:20]),
        .b(B[23:20]),
        .c_in(carry_4),
        .sum(sum_5),
        .c_out(carry_5)
    );

    // Block 6
    carry_select_4bit u6 (
        .a(A[27:24]),
        .b(B[27:24]),
        .c_in(carry_5),
        .sum(sum_6),
        .c_out(carry_6)
    );

    // Block 7
    carry_select_4bit u7 (
        .a(A[31:28]),
        .b(B[31:28]),
        .c_in(carry_6),
        .sum(sum_7),
        .c_out(carry_7)
    );

    // Step 6: Handle Final Carry-Out
    assign cout = carry_7;

    // Step 7: Assemble the Final Sum
    assign sum = {sum_7, sum_6, sum_5, sum_4, sum_3, sum_2, sum_1, sum_0};

endmodule

// Helper Module: 4-bit Carry Select Adder Block
module carry_select_4bit(
    input [3:0] a,
    input [3:0] b,
    input c_in,
    output [3:0] sum,
    output c_out
);

    wire [3:0] sum0, sum1;
    wire c_out0, c_out1;

    // Full adders assuming carry-in of 0
    assign {c_out0, sum0} = a + b;

    // Full adders assuming carry-in of 1
    assign {c_out1, sum1} = a + b + 1;

    // Multiplexer to select the correct sum and carry-out
    assign sum = c_in ? sum1 : sum0;
    assign c_out = c_in ? c_out1 : c_out0;

endmodule