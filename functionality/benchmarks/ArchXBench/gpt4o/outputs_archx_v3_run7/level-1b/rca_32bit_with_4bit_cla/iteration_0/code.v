// 4-bit Carry Lookahead Adder (CLA) Module
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Step 1: Generate Propagate and Generate Signals
    wire [3:0] P, G;
    assign P = A ^ B;  // Propagate
    assign G = A & B;  // Generate

    // Step 3: Calculate Carry Signals Inside CLA
    wire c1, c2, c3;
    assign c1 = G[0] | (P[0] & cin);
    assign c2 = G[1] | (P[1] & G[0]) | (P[1] & P[0] & cin);
    assign c3 = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & cin);

    // Step 4: Compute Sum and Final Carry
    assign sum[0] = P[0] ^ cin;
    assign sum[1] = P[1] ^ c1;
    assign sum[2] = P[2] ^ c2;
    assign sum[3] = P[3] ^ c3;
    assign cout = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & cin);
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA Blocks
module rca_32bit_4bit_cla(
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Internal Carry Signals
    wire [7:0] carry;

    // Instantiate 8 CLA Blocks for 32-bit Addition
    cla_4bit cla0(
        .A(A[3:0]),
        .B(B[3:0]),
        .cin(cin),
        .sum(sum[3:0]),
        .cout(carry[0])
    );

    cla_4bit cla1(
        .A(A[7:4]),
        .B(B[7:4]),
        .cin(carry[0]),
        .sum(sum[7:4]),
        .cout(carry[1])
    );

    cla_4bit cla2(
        .A(A[11:8]),
        .B(B[11:8]),
        .cin(carry[1]),
        .sum(sum[11:8]),
        .cout(carry[2])
    );

    cla_4bit cla3(
        .A(A[15:12]),
        .B(B[15:12]),
        .cin(carry[2]),
        .sum(sum[15:12]),
        .cout(carry[3])
    );

    cla_4bit cla4(
        .A(A[19:16]),
        .B(B[19:16]),
        .cin(carry[3]),
        .sum(sum[19:16]),
        .cout(carry[4])
    );

    cla_4bit cla5(
        .A(A[23:20]),
        .B(B[23:20]),
        .cin(carry[4]),
        .sum(sum[23:20]),
        .cout(carry[5])
    );

    cla_4bit cla6(
        .A(A[27:24]),
        .B(B[27:24]),
        .cin(carry[5]),
        .sum(sum[27:24]),
        .cout(carry[6])
    );

    cla_4bit cla7(
        .A(A[31:28]),
        .B(B[31:28]),
        .cin(carry[6]),
        .sum(sum[31:28]),
        .cout(cout)  // Final Carry Out
    );
endmodule