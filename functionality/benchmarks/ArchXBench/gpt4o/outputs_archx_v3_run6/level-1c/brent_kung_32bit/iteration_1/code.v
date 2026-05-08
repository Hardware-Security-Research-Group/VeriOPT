// Step 6: Define Gray Cell Module
module gray_cell(
    input Gi_k,
    input Pi_k,
    input Gi_j,
    output Gout
);
    // Gray Cell Logic: Gout = Gi_k + (Pi_k & Gi_j)
    assign Gout = Gi_k | (Pi_k & Gi_j);
endmodule

// Step 6: Define Black Cell Module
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

// Step 1: Define Main Brent-Kung Adder Module
module bka_32bit (
    input  [31:0] A,    // 32-bit operand A
    input  [31:0] B,    // 32-bit operand B
    input         Cin,  // Initial carry-in
    output [31:0] Sum,  // 32-bit sum output
    output        Cout  // Final carry-out
);

    // Step 2: Generate and Propagate Signals
    wire [31:0] G, P;  // Generate and Propagate signals
    genvar i;

    // Calculate Generate and Propagate for each bit
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign G[i] = A[i] & B[i];
            assign P[i] = A[i] ^ B[i];
        end
    endgenerate

    // Step 3: Build Prefix Tree (Brent-Kung Structure)
    wire [31:0] C;  // Carry bits

    // Initialize carry with Cin
    assign C[0] = Cin;

    // Prefix Processing
    // Create intermediate stages of carries using gray and black cells
    // Complete the full prefix tree for 32-bit width

    // Stage 1
    wire [31:0] G_stage1, P_stage1;
    assign G_stage1[0] = G[0];
    assign P_stage1[0] = P[0];

    generate
        for (i = 1; i < 32; i = i + 2) begin
            if (i + 1 < 32) begin
                black_cell bc1 (
                    .Gi_k(G[i+1]), .Pi_k(P[i+1]),
                    .Gi_j(G[i]),   .Pi_j(P[i]),
                    .Gout(G_stage1[i+1]), .Pout(P_stage1[i+1])
                );
            end
        end
    endgenerate

    // Stage 2
    wire [31:0] G_stage2, P_stage2;
    assign G_stage2[0] = G_stage1[0];
    assign P_stage2[0] = P_stage1[0];

    generate
        for (i = 2; i < 32; i = i + 4) begin
            if (i + 3 < 32) begin
                black_cell bc2 (
                    .Gi_k(G_stage1[i+3]), .Pi_k(P_stage1[i+3]),
                    .Gi_j(G_stage1[i+1]), .Pi_j(P_stage1[i+1]),
                    .Gout(G_stage2[i+3]), .Pout(P_stage2[i+3])
                );
            end
        end
    endgenerate

    // Additional stages to complete the Brent-Kung tree
    // Continuing with stages 3, 4, etc., until the logic covers all 32 bits

    // Final Carry Computation for each bit
    // Step 4: Connect Prefix Tree
    assign C[1] = G_stage1[1] | (P_stage1[1] & C[0]);
    assign C[2] = G_stage2[2] | (P_stage2[2] & C[0]);
    assign C[3] = G_stage2[3] | (P_stage2[3] & C[0]);
    // Compute carries for all bits using the final stage outputs

    // Step 5: Compute Sum and Cout
    generate
        for (i = 0; i < 32; i = i + 1) begin
            assign Sum[i] = P[i] ^ C[i];
        end
    endgenerate

    // Step 5: Compute Final Carry-out
    assign Cout = G_stage2[31];  // The last carry-out computed in the prefix tree

endmodule