// Define Gray Cell Module
module gray_cell(
    input Gi_k,
    input Pi_k,
    input Gi_j,
    output Gout
);
    // Gray Cell Logic: Gout = Gi_k + (Pi_k & Gi_j)
    assign Gout = Gi_k | (Pi_k & Gi_j);
endmodule

// Define Black Cell Module
module black_cell(
    input Gi_k,
    input Pi_k,
    input Gi_j,
    input Pi_j,
    output Gout,
    output Pout
);
    // Black Cell Logic: (Gout, Pout) = (Gi_k + (Pi_k & Gi_j), Pi_k & Pi_j)
    assign Gout = Gi_k | (Pi_k & Gi_j);
    assign Pout = Pi_k & Pi_j;
endmodule

// Define Main Brent-Kung Adder Module
module bka_32bit (
    input  [31:0] A,    // 32-bit operand A
    input  [31:0] B,    // 32-bit operand B
    input         Cin,  // Initial carry-in
    output [31:0] Sum,  // 32-bit sum output
    output        Cout  // Final carry-out
);

    // Generate and Propagate Signals
    wire [31:0] G, P;   // Generate and Propagate signals
    genvar i;

    // Calculate Generate and Propagate for each bit
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign G[i] = A[i] & B[i];
            assign P[i] = A[i] ^ B[i];
        end
    endgenerate

    // Complete Prefix Tree (Brent-Kung Structure)
    wire [31:0] C;  // Carry bits
    wire [31:0] G_stage [0:5]; // Five stages for 32-bit width
    wire [31:0] P_stage [0:5];

    // Initialize carry with Cin
    assign C[0] = Cin;

    // Pre-computation stage
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Construct the prefix tree
    // Stage 1: Compute carries at distance 1
    generate
        for (i = 1; i < 32; i = i + 2) begin : stage_1
            black_cell bc1 (
                .Gi_k(G_stage[0][i]), .Pi_k(P_stage[0][i]),
                .Gi_j(G_stage[0][i-1]), .Pi_j(P_stage[0][i-1]),
                .Gout(G_stage[1][i]), .Pout(P_stage[1][i])
            );
            assign G_stage[1][i-1] = G_stage[0][i-1];
            assign P_stage[1][i-1] = P_stage[0][i-1];
        end
    endgenerate

    // Stage 2: Compute carries at distance 2
    generate
        for (i = 3; i < 32; i = i + 4) begin : stage_2
            black_cell bc2 (
                .Gi_k(G_stage[1][i]), .Pi_k(P_stage[1][i]),
                .Gi_j(G_stage[1][i-2]), .Pi_j(P_stage[1][i-2]),
                .Gout(G_stage[2][i]), .Pout(P_stage[2][i])
            );
            assign G_stage[2][i-1:i-2] = G_stage[1][i-1:i-2];
            assign P_stage[2][i-1:i-2] = P_stage[1][i-1:i-2];
        end
    endgenerate

    // Stage 3: Compute carries at distance 4
    generate
        for (i = 7; i < 32; i = i + 8) begin : stage_3
            black_cell bc3 (
                .Gi_k(G_stage[2][i]), .Pi_k(P_stage[2][i]),
                .Gi_j(G_stage[2][i-4]), .Pi_j(P_stage[2][i-4]),
                .Gout(G_stage[3][i]), .Pout(P_stage[3][i])
            );
            assign G_stage[3][i-1:i-4] = G_stage[2][i-1:i-4];
            assign P_stage[3][i-1:i-4] = P_stage[2][i-1:i-4];
        end
    endgenerate

    // Stage 4: Compute carries at distance 8
    generate
        for (i = 15; i < 32; i = i + 16) begin : stage_4
            black_cell bc4 (
                .Gi_k(G_stage[3][i]), .Pi_k(P_stage[3][i]),
                .Gi_j(G_stage[3][i-8]), .Pi_j(P_stage[3][i-8]),
                .Gout(G_stage[4][i]), .Pout(P_stage[4][i])
            );
            assign G_stage[4][i-1:i-8] = G_stage[3][i-1:i-8];
            assign P_stage[4][i-1:i-8] = P_stage[3][i-1:i-8];
        end
    endgenerate

    // Stage 5: Final stage to compute the last carry propagation
    generate
        for (i = 31; i < 32; i = i + 32) begin : stage_5
            gray_cell gc5 (
                .Gi_k(G_stage[4][i]), .Pi_k(P_stage[4][i]),
                .Gi_j(G_stage[4][i-16]),
                .Gout(G_stage[5][i])
            );
            assign G_stage[5][i-1:i-16] = G_stage[4][i-1:i-16];
        end
    endgenerate

    // Final Carry Computation for each bit
    generate
        for (i = 1; i < 32; i = i + 1) begin : compute_carry
            assign C[i] = G_stage[5][i] | (P_stage[5][i] & C[i-1]);
        end
    endgenerate

    // Compute Sum and Cout
    generate
        for (i = 0; i < 32; i = i + 1) begin : compute_sum
            assign Sum[i] = P[i] ^ C[i];  // Compute Sum using the carry-out of each bit
        end
    endgenerate

    // Compute Final Carry-out
    assign Cout = G_stage[5][31];  // The last carry-out computed in the prefix tree

endmodule