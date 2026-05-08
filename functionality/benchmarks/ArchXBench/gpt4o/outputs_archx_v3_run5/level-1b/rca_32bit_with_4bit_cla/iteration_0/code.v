// 4-bit Carry Lookahead Adder (CLA) Module
module cla_4bit (
    input [3:0] A_segment,        // 4-bit segment from operand A
    input [3:0] B_segment,        // 4-bit segment from operand B
    input cin_segment,            // Carry input for the 4-bit segment
    output [3:0] sum_segment,     // 4-bit sum output for the segment
    output cout_segment           // Carry output for the segment
);
    wire [3:0] P;                 // Propagate signals
    wire [3:0] G;                 // Generate signals
    wire [3:0] C;                 // Carry signals

    // Step 2: Generate and Propagate calculations
    assign P = A_segment ^ B_segment;
    assign G = A_segment & B_segment;

    // Step 2: Carry calculations using CLA logic
    assign C[0] = cin_segment;
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & C[1]);
    assign C[3] = G[2] | (P[2] & C[2]);
    assign cout_segment = G[3] | (P[3] & C[3]);

    // Step 2: Sum calculations
    assign sum_segment = P ^ C;
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA
module rca_32bit_4bit_cla (
    input [31:0] A,    // First 32-bit operand
    input [31:0] B,    // Second 32-bit operand
    input cin,         // Initial carry input
    output [31:0] sum, // 32-bit sum output
    output cout        // Final carry output
);
    wire [7:0] carry_intern; // Internal carry wires to connect CLA blocks

    // Step 3: Instantiate 4-bit CLA Blocks
    cla_4bit cla0 (
        .A_segment(A[3:0]),
        .B_segment(B[3:0]),
        .cin_segment(cin),
        .sum_segment(sum[3:0]),
        .cout_segment(carry_intern[0])
    );

    cla_4bit cla1 (
        .A_segment(A[7:4]),
        .B_segment(B[7:4]),
        .cin_segment(carry_intern[0]),
        .sum_segment(sum[7:4]),
        .cout_segment(carry_intern[1])
    );

    cla_4bit cla2 (
        .A_segment(A[11:8]),
        .B_segment(B[11:8]),
        .cin_segment(carry_intern[1]),
        .sum_segment(sum[11:8]),
        .cout_segment(carry_intern[2])
    );

    cla_4bit cla3 (
        .A_segment(A[15:12]),
        .B_segment(B[15:12]),
        .cin_segment(carry_intern[2]),
        .sum_segment(sum[15:12]),
        .cout_segment(carry_intern[3])
    );

    cla_4bit cla4 (
        .A_segment(A[19:16]),
        .B_segment(B[19:16]),
        .cin_segment(carry_intern[3]),
        .sum_segment(sum[19:16]),
        .cout_segment(carry_intern[4])
    );

    cla_4bit cla5 (
        .A_segment(A[23:20]),
        .B_segment(B[23:20]),
        .cin_segment(carry_intern[4]),
        .sum_segment(sum[23:20]),
        .cout_segment(carry_intern[5])
    );

    cla_4bit cla6 (
        .A_segment(A[27:24]),
        .B_segment(B[27:24]),
        .cin_segment(carry_intern[5]),
        .sum_segment(sum[27:24]),
        .cout_segment(carry_intern[6])
    );

    cla_4bit cla7 (
        .A_segment(A[31:28]),
        .B_segment(B[31:28]),
        .cin_segment(carry_intern[6]),
        .sum_segment(sum[31:28]),
        .cout_segment(cout)
    );

endmodule