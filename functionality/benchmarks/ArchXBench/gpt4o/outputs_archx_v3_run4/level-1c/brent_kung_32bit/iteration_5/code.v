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

    // Step 2: Prefix Tree - Complete Brent-Kung Tree
    wire [32:0] C; // Carry signals, with C[0] for Cin
    wire [31:0] P_stage [0:5];
    wire [31:0] G_stage [0:5];

    // Initialize stages with original G and P
    assign G_stage[0] = G;
    assign P_stage[0] = P;
    assign C[0] = Cin; // Initialize carry-in

    // Construct the complete prefix tree
    generate
        // Stage 1: Generate pairs using black cells
        for (i = 1; i < 32; i = i + 2) begin : stage1
            black_cell BC (
                .G1(G_stage[0][i]), .P1(P_stage[0][i]),
                .G2(G_stage[0][i-1]), .P2(P_stage[0][i-1]),
                .G_out(G_stage[1][i]), .P_out(P_stage[1][i])
            );
        end

        // Stage 2: Propagate carries further using gray cells
        for (i = 2; i < 32; i = i + 2) begin : stage2
            gray_cell GC (
                .G1(G_stage[1][i-1]), .P1(P_stage[1][i-1]),
                .G2(G_stage[0][i-2]),
                .G_out(G_stage[2][i])
            );
        end

        // Additional stages to ensure complete carry propagation
        for (i = 4; i < 32; i = i + 4) begin : stage3
            gray_cell GC (
                .G1(G_stage[2][i-1]), .P1(P_stage[2][i-1]),
                .G2(G_stage[1][i-4]),
                .G_out(G_stage[3][i])
            );
        end

        for (i = 8; i < 32; i = i + 8) begin : stage4
            gray_cell GC (
                .G1(G_stage[3][i-1]), .P1(P_stage[3][i-1]),
                .G2(G_stage[2][i-8]),
                .G_out(G_stage[4][i])
            );
        end

        for (i = 16; i < 32; i = i + 16) begin : stage5
            gray_cell GC (
                .G1(G_stage[4][i-1]), .P1(P_stage[4][i-1]),
                .G2(G_stage[3][i-16]),
                .G_out(G_stage[5][i])
            );
        end
    endgenerate

    // Connect the final carries to the C array
    generate
        for (i = 1; i < 32; i = i + 1) begin
            assign C[i] = G_stage[5][i] | (P_stage[5][i] & C[i-1]);
        end
    endgenerate
    assign Cout = G_stage[5][31] | (P_stage[5][31] & C[31]); // Final carry-out

    // Step 3: Postprocessing - Calculate Sum
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign Sum[i] = P[i] ^ C[i];  // Sum calculation
        end
    endgenerate

endmodule