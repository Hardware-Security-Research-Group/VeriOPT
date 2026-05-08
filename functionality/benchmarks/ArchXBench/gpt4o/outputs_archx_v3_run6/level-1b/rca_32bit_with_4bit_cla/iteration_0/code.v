// 4-bit Carry Lookahead Adder (CLA) module
module cla_4bit (
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    // Internal wires for Propagate (P) and Generate (G)
    wire [3:0] P; // Propagate
    wire [3:0] G; // Generate
    wire [3:0] C; // Carry

    // Step 4: CLA Block Design
    // Compute Propagate and Generate signals
    assign P = A ^ B; // Propagate
    assign G = A & B; // Generate

    // Generate carry for each bit
    assign C[0] = cin;
    assign C[1] = G[0] | (P[0] & C[0]);
    assign C[2] = G[1] | (P[1] & C[1]);
    assign C[3] = G[2] | (P[2] & C[2]);
    assign cout = G[3] | (P[3] & C[3]);

    // Calculate sum
    assign sum = P ^ C;
endmodule

// 32-bit Ripple Carry Adder with 4-bit CLA
module rca_32bit_4bit_cla (
    input [31:0] A,
    input [31:0] B,
    input cin,
    output [31:0] sum,
    output cout
);
    // Step 2: Internal Wire Declarations
    wire [6:0] carry; // Intermediate carry wires between each 4-bit CLA block

    // Step 3: CLA Block Instantiation
    // Instantiate the first 4-bit CLA block
    cla_4bit cla0 (
        .A(A[3:0]),
        .B(B[3:0]),
        .cin(cin),
        .sum(sum[3:0]),
        .cout(carry[0])
    );

    // Instantiate subsequent 4-bit CLA blocks
    cla_4bit cla1 (
        .A(A[7:4]),
        .B(B[7:4]),
        .cin(carry[0]),
        .sum(sum[7:4]),
        .cout(carry[1])
    );

    cla_4bit cla2 (
        .A(A[11:8]),
        .B(B[11:8]),
        .cin(carry[1]),
        .sum(sum[11:8]),
        .cout(carry[2])
    );

    cla_4bit cla3 (
        .A(A[15:12]),
        .B(B[15:12]),
        .cin(carry[2]),
        .sum(sum[15:12]),
        .cout(carry[3])
    );

    cla_4bit cla4 (
        .A(A[19:16]),
        .B(B[19:16]),
        .cin(carry[3]),
        .sum(sum[19:16]),
        .cout(carry[4])
    );

    cla_4bit cla5 (
        .A(A[23:20]),
        .B(B[23:20]),
        .cin(carry[4]),
        .sum(sum[23:20]),
        .cout(carry[5])
    );

    cla_4bit cla6 (
        .A(A[27:24]),
        .B(B[27:24]),
        .cin(carry[5]),
        .sum(sum[27:24]),
        .cout(carry[6])
    );

    cla_4bit cla7 (
        .A(A[31:28]),
        .B(B[31:28]),
        .cin(carry[6]),
        .sum(sum[31:28]),
        .cout(cout)
    );
endmodule