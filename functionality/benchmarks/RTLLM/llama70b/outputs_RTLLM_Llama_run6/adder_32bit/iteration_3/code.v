// Module for a 1-bit full adder
module full_adder(
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);
    // Implementation of a 1-bit full adder
    assign S = A ^ B ^ Cin; // Sum is the XOR of A, B, and Cin
    assign Cout = (A & B) | (A & Cin) | (B & Cin); // Carry-out is the OR of (A and B), (A and Cin), and (B and Cin)
endmodule

// Module for a 4-bit CLA
module cla_4bit(
    input [3:0] A,
    input [3:0] B,
    output [3:0] S,
    output Cout
);
    // Implementation of a 4-bit CLA using four 1-bit full adders and carry-lookahead logic
    wire C1, C2, C3;
    // Calculate carry-out for each bit position
    assign C1 = A[0] & B[0]; // Carry-out for bit 0 is the AND of A[0] and B[0]
    assign C2 = (A[1] & B[1]) | (A[1] & C1) | (B[1] & C1); // Carry-out for bit 1 is the OR of (A[1] and B[1]), (A[1] and C1), and (B[1] and C1)
    assign C3 = (A[2] & B[2]) | (A[2] & C2) | (B[2] & C2); // Carry-out for bit 2 is the OR of (A[2] and B[2]), (A[2] and C2), and (B[2] and C2)
    assign Cout = (A[3] & B[3]) | (A[3] & C3) | (B[3] & C3); // Carry-out for bit 3 is the OR of (A[3] and B[3]), (A[3] and C3), and (B[3] and C3)
    // Calculate sum for each bit position
    assign S[0] = A[0] ^ B[0]; // Sum for bit 0 is the XOR of A[0] and B[0]
    assign S[1] = A[1] ^ B[1] ^ C1; // Sum for bit 1 is the XOR of A[1], B[1], and C1
    assign S[2] = A[2] ^ B[2] ^ C2; // Sum for bit 2 is the XOR of A[2], B[2], and C2
    assign S[3] = A[3] ^ B[3] ^ C3; // Sum for bit 3 is the XOR of A[3], B[3], and C3
endmodule

// Module for a 16-bit CLA
module cla_16bit(
    input [15:0] A,
    input [15:0] B,
    output [15:0] S,
    output Cout
);
    // Implementation of a 16-bit CLA using four 4-bit CLAs and carry-lookahead logic
    wire [3:0] S1, S2, S3, S4;
    wire C4_1, C4_2, C4_3, C4_4;
    // Instantiate four 4-bit CLAs
    cla_4bit cla_4bit_1(
        .A(A[3:0]),
        .B(B[3:0]),
        .S(S1),
        .Cout(C4_1)
    );
    cla_4bit cla_4bit_2(
        .A(A[7:4]),
        .B(B[7:4]),
        .S(S2),
        .Cout(C4_2)
    );
    cla_4bit cla_4bit_3(
        .A(A[11:8]),
        .B(B[11:8]),
        .S(S3),
        .Cout(C4_3)
    );
    cla_4bit cla_4bit_4(
        .A(A[15:12]),
        .B(B[15:12]),
        .S(S4),
        .Cout(C4_4)
    );
    // Calculate carry-out for the 16-bit CLA
    assign Cout = C4_4; // Carry-out is C4_4
    // Assign sum for the 16-bit CLA
    assign S[3:0] = S1; // Sum for bits 3:0 is S1
    assign S[7:4] = S2; // Sum for bits 7:4 is S2
    assign S[11:8] = S3; // Sum for bits 11:8 is S3
    assign S[15:12] = S4; // Sum for bits 15:12 is S4
endmodule

// Module for a 32-bit CLA
module adder_32bit(
    input [31:0] A,
    input [31:0] B,
    output [31:0] S,
    output C32
);
    // Implementation of a 32-bit CLA using two 16-bit CLAs and carry-lookahead logic
    wire [15:0] S1, S2;
    wire C16_1, C16_2;
    // Instantiate two 16-bit CLAs
    cla_16bit cla_16bit_1(
        .A(A[15:0]),
        .B(B[15:0]),
        .S(S1),
        .Cout(C16_1)
    );
    // Fix: Add the carry from the first 16-bit CLA to the input of the second 16-bit CLA
    // cla_16bit cla_16bit_2(
    //     .A({1'b0, A[31:16]} + {C16_1, 16'b0}), // Add the carry to the most significant bit of the input
    //     .B(B[31:16]),
    //     .S(S2),
    //     .Cout(C16_2)
    // );
    cla_16bit cla_16bit_2(
        .A(A[31:16]),
        .B(B[31:16]),
        .S(S2),
        .Cout(C16_2)
    );
    // Fix: Assign the carry-out of the second 16-bit CLA to the final carry-out
    assign S[15:0] = S1; // Sum for bits 15:0 is S1
    assign S[31:16] = S2; // Sum for bits 31:16 is S2
    // Fix: Calculate the final carry-out
    assign C32 = C16_1 | C16_2; // Final carry-out is the OR of C16_1 and C16_2
endmodule