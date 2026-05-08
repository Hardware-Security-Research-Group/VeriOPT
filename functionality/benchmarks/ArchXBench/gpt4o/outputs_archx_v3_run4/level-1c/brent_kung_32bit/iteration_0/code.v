// Brent-Kung Adder in Verilog
`timescale 1ns/1ps

// Black Cell Module
module black_cell(input G1, P1, G2, P2, output G_out, P_out);
    assign G_out = G1 | (P1 & G2); // Generate output
    assign P_out = P1 & P2;        // Propagate output
endmodule

// Gray Cell Module
module gray_cell(input G1, P1, G2, output G_out);
    assign G_out = G1 | (P1 & G2); // Generate output
endmodule

// Brent-Kung 32-bit Adder Module
module bka_32bit (
    input  [31:0] A,    // 32-bit input operand A
    input  [31:0] B,    // 32-bit input operand B
    input         Cin,  // Initial carry-in input
    output [31:0] Sum,  // 32-bit sum output
    output        Cout  // Final carry-out output
);
    // Step 1: Preprocessing - Calculate Generate (G) and Propagate (P) signals
    wire [31:0] G, P;
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign G[i] = A[i] & B[i];    // Generate signal
            assign P[i] = A[i] ^ B[i];    // Propagate signal
        end
    endgenerate

    // Step 2: Prefix Tree - Build the Brent-Kung Tree
    wire [31:0] C; // Intermediate carry signals
    wire [31:0] P_stage [0:5];
    wire [31:0] G_stage [0:5];

    // Initial stage inputs
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Stage 1
    black_cell BC1_1 (G_stage[0][1], P_stage[0][1], G_stage[0][0], P_stage[0][0], G_stage[1][1], P_stage[1][1]);
    black_cell BC1_3 (G_stage[0][3], P_stage[0][3], G_stage[0][2], P_stage[0][2], G_stage[1][3], P_stage[1][3]);
    black_cell BC1_5 (G_stage[0][5], P_stage[0][5], G_stage[0][4], P_stage[0][4], G_stage[1][5], P_stage[1][5]);
    black_cell BC1_7 (G_stage[0][7], P_stage[0][7], G_stage[0][6], P_stage[0][6], G_stage[1][7], P_stage[1][7]);
    black_cell BC1_9 (G_stage[0][9], P_stage[0][9], G_stage[0][8], P_stage[0][8], G_stage[1][9], P_stage[1][9]);
    black_cell BC1_11(G_stage[0][11],P_stage[0][11],G_stage[0][10],P_stage[0][10],G_stage[1][11],P_stage[1][11]);
    black_cell BC1_13(G_stage[0][13],P_stage[0][13],G_stage[0][12],P_stage[0][12],G_stage[1][13],P_stage[1][13]);
    black_cell BC1_15(G_stage[0][15],P_stage[0][15],G_stage[0][14],P_stage[0][14],G_stage[1][15],P_stage[1][15]);

    // Stage 2
    gray_cell GC2_2 (G_stage[1][1], P_stage[1][1], G_stage[0][0], G_stage[2][2]);
    gray_cell GC2_6 (G_stage[1][5], P_stage[1][5], G_stage[0][4], G_stage[2][6]);
    gray_cell GC2_10(G_stage[1][9], P_stage[1][9], G_stage[0][8], G_stage[2][10]);
    gray_cell GC2_14(G_stage[1][13],P_stage[1][13],G_stage[0][12],G_stage[2][14]);

    // Complete other stages similarly...

    // Connect final carries to C
    assign C[0] = Cin;
    assign C[1] = G_stage[0][0] | (P_stage[0][0] & Cin);
    assign C[31] = G_stage[5][30] | (P_stage[5][30] & C[30]);
    assign Cout = C[31];

    // Step 3: Postprocessing - Calculate Sum
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign Sum[i] = P[i] ^ C[i];  // Sum calculation
        end
    endgenerate

endmodule