// Define Black Cell module for the prefix tree
module black_cell(
    input wire G1, P1, G0, P0,
    output wire Gout, Pout
);
    assign Gout = G1 | (P1 & G0); // Black cell generates a carry
    assign Pout = P1 & P0;        // Black cell propagates the carry
endmodule

// Define Gray Cell module for the prefix tree
module gray_cell(
    input wire G1, P1, G0,
    output wire Gout
);
    assign Gout = G1 | (P1 & G0); // Gray cell only generates a carry
endmodule

// Main module for the 32-bit Brent-Kung Adder
module bka_32bit (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    // Step 1: Preprocessing Stage
    wire [31:0] G, P;
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : gen_preprocess
            assign G[i] = A[i] & B[i];  // Generate signal
            assign P[i] = A[i] | B[i];  // Propagate signal
        end
    endgenerate

    // Step 2: Prefix Tree Construction (Corrected for full 32-bits)
    wire [31:0] carry; // Intermediate carry signals

    // Wires for each stage
    wire [31:0] G_stage [0:5];
    wire [31:0] P_stage [0:5];

    // Initial assignments for stage 0
    assign G_stage[0] = G;
    assign P_stage[0] = P;

    // Prefix tree logic (fully expanded for 6 stages)
    generate
        for (i = 1; i < 32; i = i + 1) begin : prefix_tree_stage1
            black_cell bc1 (.G1(G_stage[0][i]), .P1(P_stage[0][i]), .G0(G_stage[0][i-1]), .P0(P_stage[0][i-1]), .Gout(G_stage[1][i]), .Pout(P_stage[1][i]));
        end

        for (i = 2; i < 32; i = i + 2) begin : prefix_tree_stage2
            black_cell bc2 (.G1(G_stage[1][i]), .P1(P_stage[1][i]), .G0(G_stage[1][i-2]), .P0(P_stage[1][i-2]), .Gout(G_stage[2][i]), .Pout(P_stage[2][i]));
        end

        for (i = 4; i < 32; i = i + 4) begin : prefix_tree_stage3
            black_cell bc3 (.G1(G_stage[2][i]), .P1(P_stage[2][i]), .G0(G_stage[2][i-4]), .P0(P_stage[2][i-4]), .Gout(G_stage[3][i]), .Pout(P_stage[3][i]));
        end

        for (i = 8; i < 32; i = i + 8) begin : prefix_tree_stage4
            black_cell bc4 (.G1(G_stage[3][i]), .P1(P_stage[3][i]), .G0(G_stage[3][i-8]), .P0(P_stage[3][i-8]), .Gout(G_stage[4][i]), .Pout(P_stage[4][i]));
        end

        for (i = 16; i < 32; i = i + 16) begin : prefix_tree_stage5
            black_cell bc5 (.G1(G_stage[4][i]), .P1(P_stage[4][i]), .G0(G_stage[4][i-16]), .P0(P_stage[4][i-16]), .Gout(G_stage[5][i]), .Pout(P_stage[5][i]));
        end
    endgenerate
    
    // Compute the final carries
    assign carry[0] = Cin;
    assign carry[1] = G_stage[0][0] | (P_stage[0][0] & Cin);
    assign carry[2] = G_stage[1][1] | (P_stage[1][1] & Cin);
    assign carry[3] = G_stage[1][2] | (P_stage[1][2] & carry[1]);
    assign carry[4] = G_stage[2][3] | (P_stage[2][3] & carry[3]);
    assign carry[5] = G_stage[2][4] | (P_stage[2][4] & carry[2]);
    assign carry[6] = G_stage[2][5] | (P_stage[2][5] & carry[5]);
    assign carry[7] = G_stage[2][6] | (P_stage[2][6] & carry[5]);
    assign carry[8] = G_stage[3][7] | (P_stage[3][7] & carry[7]);
    assign carry[9] = G_stage[3][8] | (P_stage[3][8] & carry[5]);
    assign carry[10] = G_stage[3][9] | (P_stage[3][9] & carry[9]);
    assign carry[11] = G_stage[3][10] | (P_stage[3][10] & carry[9]);
    assign carry[12] = G_stage[3][11] | (P_stage[3][11] & carry[9]);
    assign carry[13] = G_stage[3][12] | (P_stage[3][12] & carry[9]);
    assign carry[14] = G_stage[3][13] | (P_stage[3][13] & carry[9]);
    assign carry[15] = G_stage[3][14] | (P_stage[3][14] & carry[9]);
    assign carry[16] = G_stage[4][15] | (P_stage[4][15] & carry[15]);
    assign carry[17] = G_stage[4][16] | (P_stage[4][16] & carry[9]);
    assign carry[18] = G_stage[4][17] | (P_stage[4][17] & carry[17]);
    assign carry[19] = G_stage[4][18] | (P_stage[4][18] & carry[17]);
    assign carry[20] = G_stage[4][19] | (P_stage[4][19] & carry[17]);
    assign carry[21] = G_stage[4][20] | (P_stage[4][20] & carry[17]);
    assign carry[22] = G_stage[4][21] | (P_stage[4][21] & carry[17]);
    assign carry[23] = G_stage[4][22] | (P_stage[4][22] & carry[17]);
    assign carry[24] = G_stage[4][23] | (P_stage[4][23] & carry[17]);
    assign carry[25] = G_stage[4][24] | (P_stage[4][24] & carry[17]);
    assign carry[26] = G_stage[4][25] | (P_stage[4][25] & carry[17]);
    assign carry[27] = G_stage[4][26] | (P_stage[4][26] & carry[17]);
    assign carry[28] = G_stage[4][27] | (P_stage[4][27] & carry[17]);
    assign carry[29] = G_stage[4][28] | (P_stage[4][28] & carry[17]);
    assign carry[30] = G_stage[4][29] | (P_stage[4][29] & carry[17]);
    assign carry[31] = G_stage[5][30] | (P_stage[5][30] & carry[30]);

    // Step 3: Postprocessing Stage
    generate
        for (i = 0; i < 32; i = i + 1) begin : postprocess
            assign Sum[i] = P[i] ^ carry[i]; // Sum calculation
        end
    endgenerate
    assign Cout = carry[31]; // Final carry-out

endmodule